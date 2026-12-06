-- =====================================================================
-- 02_user_grants.sql
-- Pembuatan akun database dan hak akses (prinsip least privilege)
-- Jalankan sebagai root di MySQL Workbench setelah 01_schema.sql
-- PENTING: Ganti placeholder GANTI_PASSWORD_ANDA sebelum menjalankan!
-- =====================================================================

-- 1) finova_app : akun yang dipakai aplikasi Desktop Finova
--    Hak akses  : SELECT, INSERT, UPDATE, DELETE pada db_finova.*
CREATE USER IF NOT EXISTS 'finova_app'@'localhost'
  IDENTIFIED BY 'GANTI_PASSWORD_ANDA';

GRANT SELECT, INSERT, UPDATE, DELETE ON db_finova.* TO 'finova_app'@'localhost';

-- 2) finova_reader : akun hanya-baca (laporan / verifikasi)
--    Hak akses     : SELECT saja pada db_finova.*
CREATE USER IF NOT EXISTS 'finova_reader'@'localhost'
  IDENTIFIED BY 'GANTI_PASSWORD_ANDA';

GRANT SELECT ON db_finova.* TO 'finova_reader'@'localhost';

FLUSH PRIVILEGES;

-- Verifikasi hak akses
SHOW GRANTS FOR 'finova_app'@'localhost';
SHOW GRANTS FOR 'finova_reader'@'localhost';
