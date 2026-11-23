import 'package:mysql_client/mysql_client.dart';

/// Parameter filter laporan dashboard.
class FilterLaporan {
  int? userId; // null = semua pengguna
  DateTime dari, sampai;
  String tipe; // 'Semua' | 'Pemasukan' | 'Pengeluaran' (dipakai grafik kategori)
  bool perBulan; // false = grouping per hari, true = per bulan
  FilterLaporan({
    required this.dari,
    required this.sampai,
    this.userId,
    this.tipe = 'Pengeluaran',
    this.perBulan = false,
  });
}

/// Koneksi MySQL langsung ke db_finova (akun finova_app, hak SELECT/INSERT/UPDATE/DELETE).
class Db {
  static const host = '127.0.0.1';
  static const port = 3306;
  static const user = 'finova_app';
  static const pass = '123'; // samakan dengan db_finova.sql
  static const dbName = 'db_finova';

  static MySQLConnection? _c;
  static Future<void> _antri = Future.value();

  static Future<MySQLConnection> _conn() async {
    final lama = _c;
    if (lama != null && lama.connected) return lama;
    final c = await MySQLConnection.createConnection(
      host: host,
      port: port,
      userName: user,
      password: pass,
      databaseName: dbName,
    );
    await c.connect();
    return _c = c;
  }

  /// Query dijalankan satu per satu karena satu koneksi tidak boleh dipakai paralel.
  static Future<List<Map<String, String?>>> _q(String sql, [Map<String, dynamic>? p]) {
    final job = _antri.then((_) async {
      final r = await (await _conn()).execute(sql, p);
      return r.rows.map((e) => e.assoc()).toList();
    });
    _antri = job.then((_) {}, onError: (_) {});
    return job;
  }

  static String _ymd(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static (String, Map<String, dynamic>) _where(FilterLaporan f, {bool pakaiTipe = false}) {
    final w = <String>['t.tanggal BETWEEN :dari AND :sampai'];
    final p = <String, dynamic>{'dari': _ymd(f.dari), 'sampai': _ymd(f.sampai)};
    if (f.userId != null) {
      w.add('t.user_id = :uid');
      p['uid'] = f.userId;
    }
    if (pakaiTipe && f.tipe != 'Semua') {
      w.add('t.tipe = :tipe');
      p['tipe'] = f.tipe;
    }
    return ('WHERE ${w.join(' AND ')}', p);
  }

  /// Daftar pengguna untuk dropdown filter.
  static Future<List<Map<String, String?>>> pengguna() =>
      _q('SELECT user_id, nama_lengkap FROM users ORDER BY nama_lengkap');

  /// Total pemasukan dan pengeluaran (kartu ringkasan + pie chart).
  static Future<Map<String, String?>> ringkasan(FilterLaporan f) async {
    final (w, p) = _where(f);
    final r = await _q('''
      SELECT
        COALESCE(SUM(CASE WHEN t.tipe = 'Pemasukan'   THEN t.jumlah END), 0) AS masuk,
        COALESCE(SUM(CASE WHEN t.tipe = 'Pengeluaran' THEN t.jumlah END), 0) AS keluar
      FROM transaksi t $w''', p);
    return r.first;
  }

  /// Tren pemasukan vs pengeluaran, di-grouping per hari atau per bulan (line chart).
  static Future<List<Map<String, String?>>> tren(FilterLaporan f) {
    final (w, p) = _where(f);
    final fmt = f.perBulan ? '%Y-%m' : '%Y-%m-%d';
    return _q('''
      SELECT DATE_FORMAT(t.tanggal, '$fmt') AS periode,
        SUM(CASE WHEN t.tipe = 'Pemasukan'   THEN t.jumlah ELSE 0 END) AS masuk,
        SUM(CASE WHEN t.tipe = 'Pengeluaran' THEN t.jumlah ELSE 0 END) AS keluar
      FROM transaksi t $w
      GROUP BY periode
      ORDER BY periode''', p);
  }

  /// Total nominal per kategori (bar chart), ikut filter tipe.
  static Future<List<Map<String, String?>>> perKategori(FilterLaporan f) {
    final (w, p) = _where(f, pakaiTipe: true);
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
  static Future<List<Map<String, String?>>> terbaru(FilterLaporan f) {
    final (w, p) = _where(f);
    return _q('''
      SELECT t.tanggal, t.keterangan, k.nama_kategori AS kategori, t.tipe, t.jumlah
      FROM transaksi t
      JOIN kategori_transaksi k ON t.kategori_id = k.kategori_id
      $w
      ORDER BY t.tanggal DESC, t.transaksi_id DESC
      LIMIT 5''', p);
  }
}