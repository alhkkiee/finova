import '../data.dart';
import 'database.dart';

class TransaksiException implements Exception {
  final String message;
  TransaksiException(this.message);

  @override
  String toString() => message;
}

/// Layanan CRUD transaksi & kategori transaksi untuk user yang sedang login.
class TransaksiService {
  TransaksiService._();

  /// Memuat seluruh kategori dan transaksi milik `userId` ke `AppState.I`.
  static Future<void> loadAll(int userId) async {
    final katRes = await DatabaseService.query(
      'SELECT kategori_id, nama_kategori '
      'FROM kategori_transaksi '
      'WHERE user_id = :uid '
      'ORDER BY kategori_id',
      {'uid': userId},
    );

    final katItems = <KategoriTrx>[];
    for (final row in katRes.rows) {
      final m = row.assoc();
      final id = int.tryParse(m['kategori_id']?.toString() ?? '');
      final nama = m['nama_kategori']?.toString() ?? '';
      if (id != null && nama.isNotEmpty) {
        katItems.add(KategoriTrx(id, nama));
      }
    }

    final trxRes = await DatabaseService.query(
      'SELECT t.transaksi_id, t.kategori_id, t.jumlah, t.tanggal, '
      '       t.keterangan, t.tipe, k.nama_kategori '
      'FROM transaksi AS t '
      'JOIN kategori_transaksi AS k ON t.kategori_id = k.kategori_id '
      'WHERE t.user_id = :uid '
      'ORDER BY t.tanggal DESC, t.transaksi_id DESC',
      {'uid': userId},
    );

    final trxItems = <Trx>[];
    for (final row in trxRes.rows) {
      final m = row.assoc();
      final trxId = int.tryParse(m['transaksi_id']?.toString() ?? '');
      final katId = int.tryParse(m['kategori_id']?.toString() ?? '');
      final katNama = m['nama_kategori']?.toString() ?? '-';
      final deskripsi = (m['keterangan']?.toString() ?? '').trim();
      final tipe = m['tipe']?.toString() ?? 'Pengeluaran';
      final nominal = parseNominal(m['jumlah']);
      final tanggal = parseDateOnly(m['tanggal']);

      trxItems.add(
        Trx(
          tanggal,
          deskripsi.isEmpty ? katNama : deskripsi,
          katNama,
          tipe == 'Pemasukan',
          nominal,
          transaksiId: trxId,
          kategoriId: katId,
        ),
      );
    }

    AppState.I.setKategori(katItems);
    AppState.I.setTransaksi(trxItems);
  }

  /// Menambahkan transaksi baru milik `userId` ke tabel `transaksi`.
  static Future<void> tambahTransaksi({
    required int userId,
    required int kategoriId,
    required int jumlah,
    required DateTime tanggal,
    required String keterangan,
    required bool masuk,
  }) async {
    if (jumlah <= 0) {
      throw TransaksiException('Nominal harus berupa angka lebih dari 0');
    }

    final katCheck = await DatabaseService.query(
      'SELECT kategori_id, nama_kategori '
      'FROM kategori_transaksi '
      'WHERE kategori_id = :kid AND user_id = :uid '
      'LIMIT 1',
      {'kid': kategoriId, 'uid': userId},
    );
    if (katCheck.rows.isEmpty) {
      throw TransaksiException('Kategori tidak valid untuk akun ini');
    }

    final katNama =
        katCheck.rows.first.assoc()['nama_kategori']?.toString() ?? '';
    final cleanKet = keterangan.trim().isEmpty ? katNama : keterangan.trim();

    await DatabaseService.query(
      'INSERT INTO transaksi '
      '  (user_id, kategori_id, jumlah, tanggal, keterangan, tipe) '
      'VALUES (:uid, :kid, :jumlah, :tanggal, :ket, :tipe)',
      {
        'uid': userId,
        'kid': kategoriId,
        'jumlah': jumlah,
        'tanggal': formatDateOnly(tanggal),
        'ket': cleanKet,
        'tipe': masuk ? 'Pemasukan' : 'Pengeluaran',
      },
    );

    await loadAll(userId);
  }

  /// Menambahkan kategori baru untuk `userId` (tolak kosong & duplikat case-insensitive).
  static Future<void> tambahKategori({
    required int userId,
    required String nama,
  }) async {
    final clean = nama.trim();
    if (clean.isEmpty) {
      throw TransaksiException('Nama kategori tidak boleh kosong');
    }
    if (clean.length > 50) {
      throw TransaksiException('Nama kategori maksimal 50 karakter');
    }

    final dupCheck = await DatabaseService.query(
      'SELECT kategori_id FROM kategori_transaksi '
      'WHERE user_id = :uid AND LOWER(nama_kategori) = LOWER(:nama) '
      'LIMIT 1',
      {'uid': userId, 'nama': clean},
    );
    if (dupCheck.rows.isNotEmpty) {
      throw TransaksiException('Kategori "$clean" sudah ada');
    }

    try {
      await DatabaseService.query(
        'INSERT INTO kategori_transaksi (user_id, nama_kategori) '
        'VALUES (:uid, :nama)',
        {'uid': userId, 'nama': clean},
      );
    } catch (e) {
      if (e.toString().contains('1062')) {
        throw TransaksiException('Kategori "$clean" sudah ada');
      }
      rethrow;
    }

    await loadAll(userId);
  }

  /// Menghapus kategori milik `userId` dalam satu transaksi DB.
  /// Menolak jika masih dipakai oleh transaksi (pesan khusus + tangkap error 1451).
  static Future<void> hapusKategori({
    required int userId,
    required int kategoriId,
  }) async {
    try {
      await DatabaseService.transaction((conn) async {
        final cntRes = await conn.execute(
          'SELECT COUNT(*) AS total FROM transaksi '
          'WHERE user_id = :uid AND kategori_id = :kid',
          {'uid': userId, 'kid': kategoriId},
        );
        final count = int.tryParse(
              cntRes.rows.first.colByName('total')?.toString() ?? '0',
            ) ??
            0;
        if (count > 0) {
          throw TransaksiException('Kategori masih dipakai $count transaksi');
        }

        await conn.execute(
          'DELETE FROM kategori_transaksi '
          'WHERE kategori_id = :kid AND user_id = :uid',
          {'kid': kategoriId, 'uid': userId},
        );
      });
    } on TransaksiException {
      rethrow;
    } catch (e) {
      if (e.toString().contains('1451')) {
        throw TransaksiException(
          'Kategori masih dipakai oleh transaksi dan tidak dapat dihapus',
        );
      }
      rethrow;
    }

    await loadAll(userId);
  }
}
