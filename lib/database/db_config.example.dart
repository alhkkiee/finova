/// Contoh konfigurasi koneksi MySQL lokal untuk Finova.
/// Salin file ini menjadi `lib/database/db_config.dart`, lalu isi password Anda.
/// JANGAN pernah commit `db_config.dart` ke Git.
class DbConfig {
  static const String host = '127.0.0.1';
  static const int port = 3306;
  static const String user = 'finova_app';
  static const String password = 'GANTI_PASSWORD_ANDA';
  static const String database = 'db_finova';

  /// Set `true` untuk koneksi TLS (disarankan pada MySQL 8.4+), atau `false` jika tanpa TLS.
  static const bool secure = true;
}
