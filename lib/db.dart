import 'data.dart';
import 'database/database.dart';

/// Parameter filter laporan dashboard.
class FilterLaporan {
  DateTime dari, sampai;
  String tipe; // 'Semua' | 'Pemasukan' | 'Pengeluaran' (dipakai grafik kategori)
  bool perBulan; // false = grouping per hari, true = per bulan
  FilterLaporan({
    required this.dari,
    required this.sampai,
    this.tipe = 'Pengeluaran',
    this.perBulan = false,
  });
}

/// Query agregasi dashboard ke `db_finova` untuk user yang sedang login.
class Db {
  Db._();

  static Future<List<Map<String, String?>>> _q(
    String sql,
    Map<String, dynamic> params,
  ) async {
    final r = await DatabaseService.query(sql, params);
    return r.rows
        .map((e) => e.assoc().map((k, v) => MapEntry(k, v?.toString())))
        .toList();
  }

  static (String, Map<String, dynamic>) _where(
    int uid,
    FilterLaporan f, {
    bool pakaiTipe = false,
  }) {
    final w = <String>[
      't.user_id = :uid',
      't.tanggal BETWEEN :dari AND :sampai',
    ];
    final p = <String, dynamic>{
      'uid': uid,
      'dari': formatDateOnly(f.dari),
      'sampai': formatDateOnly(f.sampai),
    };
    if (pakaiTipe && f.tipe != 'Semua') {
      w.add('t.tipe = :tipe');
      p['tipe'] = f.tipe;
    }
    return ('WHERE ${w.join(' AND ')}', p);
  }

  /// Total pemasukan dan pengeluaran (kartu ringkasan + pie chart).
  static Future<Map<String, String?>> ringkasan(FilterLaporan f) async {
    final uid = AppState.I.userId;
    if (uid == null) return {'masuk': '0', 'keluar': '0'};

    final (w, p) = _where(uid, f);
    final r = await _q('''
      SELECT
        COALESCE(SUM(CASE WHEN t.tipe = 'Pemasukan'   THEN t.jumlah END), 0) AS masuk,
        COALESCE(SUM(CASE WHEN t.tipe = 'Pengeluaran' THEN t.jumlah END), 0) AS keluar
      FROM transaksi t $w''', p);
    return r.isEmpty ? {'masuk': '0', 'keluar': '0'} : r.first;
  }

  /// Tren pemasukan vs pengeluaran, di-grouping per hari atau per bulan (line chart).
  static Future<List<Map<String, String?>>> tren(FilterLaporan f) async {
    final uid = AppState.I.userId;
    if (uid == null) return [];

    final (w, p) = _where(uid, f);
    p['fmt'] = f.perBulan ? '%Y-%m' : '%Y-%m-%d';
    return _q('''
      SELECT DATE_FORMAT(t.tanggal, :fmt) AS periode,
        SUM(CASE WHEN t.tipe = 'Pemasukan'   THEN t.jumlah ELSE 0 END) AS masuk,
        SUM(CASE WHEN t.tipe = 'Pengeluaran' THEN t.jumlah ELSE 0 END) AS keluar
      FROM transaksi t $w
      GROUP BY periode
      ORDER BY periode''', p);
  }

  /// Total nominal per kategori (bar chart), ikut filter tipe.
  static Future<List<Map<String, String?>>> perKategori(FilterLaporan f) async {
    final uid = AppState.I.userId;
    if (uid == null) return [];

    final (w, p) = _where(uid, f, pakaiTipe: true);
    return _q('''
      SELECT k.nama_kategori AS kategori, SUM(t.jumlah) AS total
      FROM transaksi t
      JOIN kategori_transaksi k ON t.kategori_id = k.kategori_id
      $w
      GROUP BY k.nama_kategori
      ORDER BY total DESC
      LIMIT 8''', p);
  }

  /// 5 transaksi terbaru sesuai filter (tabel laporan).
  static Future<List<Map<String, String?>>> terbaru(FilterLaporan f) async {
    final uid = AppState.I.userId;
    if (uid == null) return [];

    final (w, p) = _where(uid, f);
    return _q('''
      SELECT t.tanggal, t.keterangan, k.nama_kategori AS kategori, t.tipe, t.jumlah
      FROM transaksi t
      JOIN kategori_transaksi k ON t.kategori_id = k.kategori_id
      $w
      ORDER BY t.tanggal DESC, t.transaksi_id DESC
      LIMIT 5''', p);
  }
}
