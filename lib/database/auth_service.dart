import 'package:bcrypt/bcrypt.dart';
import '../data.dart';
import 'database.dart';

class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => message;
}

/// Layanan autentikasi pengguna (registrasi & login) ke tabel `users`
/// dan inisialisasi 6 kategori default di `kategori_transaksi`.
class AuthService {
  AuthService._();

  static const List<String> defaultKategori = [
    'Gaji',
    'Hiburan',
    'Makanan',
    'Investasi',
    'Transportasi',
    'Tagihan',
  ];

  /// Mendaftarkan user baru, menyimpan hash BCrypt, membuat 6 kategori default,
  /// lalu mengisi `AppState.I`.
  static Future<void> register({
    required String namaLengkap,
    required String email,
    required String password,
  }) async {
    final cleanNama = namaLengkap.trim();
    final cleanEmail = email.trim().toLowerCase();

    final existing = await DatabaseService.query(
      'SELECT user_id FROM users WHERE email = :email LIMIT 1',
      {'email': cleanEmail},
    );
    if (existing.rows.isNotEmpty) {
      throw AuthException(
        'Email sudah terdaftar. Silakan masuk atau gunakan email lain.',
      );
    }

    final hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

    final newUserId = await DatabaseService.transaction((conn) async {
      final insertUser = await conn.execute(
        'INSERT INTO users (nama_lengkap, email, password) VALUES (:nama, :email, :pass)',
        {
          'nama': cleanNama,
          'email': cleanEmail,
          'pass': hashedPassword,
        },
      );

      final uid = insertUser.lastInsertID.toInt();
      if (uid <= 0) {
        throw AuthException('Gagal membuat akun pengguna baru.');
      }

      final katItems = <KategoriTrx>[];
      for (final kategori in defaultKategori) {
        final insKat = await conn.execute(
          'INSERT INTO kategori_transaksi (user_id, nama_kategori) VALUES (:uid, :nama)',
          {'uid': uid, 'nama': kategori},
        );
        katItems.add(KategoriTrx(insKat.lastInsertID.toInt(), kategori));
      }
      return (uid, katItems);
    });

    AppState.I.setUser(
      id: newUserId.$1,
      namaLengkap: cleanNama,
      email: cleanEmail,
      kategoriItems: newUserId.$2,
    );
  }

  /// Memverifikasi email dan password (hash BCrypt) lalu memuat profil
  /// serta daftar kategori milik user ke `AppState.I`.
  static Future<void> login({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();

    final res = await DatabaseService.query(
      'SELECT user_id, nama_lengkap, email, password FROM users WHERE email = :email LIMIT 1',
      {'email': cleanEmail},
    );
    if (res.rows.isEmpty) {
      throw AuthException('Email atau kata sandi salah');
    }

    final row = res.rows.first.assoc();
    final storedHash = row['password']?.toString() ?? '';

    var passwordMatch = false;
    try {
      passwordMatch = BCrypt.checkpw(password, storedHash);
    } catch (_) {
      passwordMatch = false;
    }

    if (!passwordMatch) {
      throw AuthException('Email atau kata sandi salah');
    }

    final userId = int.parse(row['user_id'].toString());
    final namaLengkap = row['nama_lengkap']?.toString() ?? '';
    final userEmail = row['email']?.toString() ?? cleanEmail;

    final katRes = await DatabaseService.query(
      'SELECT kategori_id, nama_kategori FROM kategori_transaksi WHERE user_id = :uid ORDER BY kategori_id',
      {'uid': userId},
    );
    final katItems = katRes.rows
        .map((r) {
          final m = r.assoc();
          final kid = int.tryParse(m['kategori_id']?.toString() ?? '');
          final nama = m['nama_kategori']?.toString() ?? '';
          return (kid != null && nama.isNotEmpty)
              ? KategoriTrx(kid, nama)
              : null;
        })
        .whereType<KategoriTrx>()
        .toList();

    AppState.I.setUser(
      id: userId,
      namaLengkap: namaLengkap,
      email: userEmail,
      kategoriItems: katItems,
    );
  }
}
