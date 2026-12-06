import 'package:mysql_client_plus/mysql_client_plus.dart';
import 'db_config.dart';

/// Mengelola koneksi MySQL langsung ke database `db_finova`
/// menggunakan kredensial lokal dari `db_config.dart`.
class DatabaseService {
  DatabaseService._();

  static MySQLConnection? _conn;
  static Future<void> _queue = Future.value();

  /// Membuka atau mengembalikan koneksi aktif ke MySQL.
  static Future<MySQLConnection> getConnection() async {
    final existing = _conn;
    if (existing != null && existing.connected) {
      return existing;
    }

    final conn = await MySQLConnection.createConnection(
      host: DbConfig.host,
      port: DbConfig.port,
      userName: DbConfig.user,
      password: DbConfig.password,
      databaseName: DbConfig.database,
      secure: DbConfig.secure,
      allowPublicKeyRetrieval: !DbConfig.secure,
      collation: 'utf8mb4_unicode_ci',
      onBadCertificate: DbConfig.secure ? (_) => true : null,
    );
    await conn.connect();
    _conn = conn;
    return conn;
  }

  /// Menjalankan query secara berurutan agar satu koneksi tidak dipakai paralel.
  static Future<IResultSet> query(
    String sql, [
    Map<String, dynamic>? params,
  ]) {
    final job = _queue.then((_) async {
      final conn = await getConnection();
      return conn.execute(sql, params);
    });
    _queue = job.then((_) {}, onError: (_) {});
    return job;
  }

  /// Menjalankan beberapa query dalam satu transaksi database (atomik).
  static Future<T> transaction<T>(
    Future<T> Function(MySQLConnection conn) action,
  ) {
    final job = _queue.then((_) async {
      final conn = await getConnection();
      await conn.execute('START TRANSACTION');
      try {
        final result = await action(conn);
        await conn.execute('COMMIT');
        return result;
      } catch (e) {
        try {
          await conn.execute('ROLLBACK');
        } catch (_) {}
        rethrow;
      }
    });
    _queue = job.then((_) {}, onError: (_) {});
    return job;
  }

  /// Menutup koneksi aktif jika ada.
  static Future<void> close() async {
    final existing = _conn;
    _conn = null;
    if (existing != null && existing.connected) {
      await existing.close();
    }
  }
}
