-- =====================================================================
-- 01_schema.sql
-- Skema database db_finova (DDL + 4 View)
-- Kompatibel dengan MySQL 8.0+ dan MariaDB
-- Jalankan sebagai root di MySQL Workbench
-- =====================================================================

CREATE DATABASE IF NOT EXISTS db_finova
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE db_finova;

-- ---------------------------------------------------------------------
-- 1. Tabel users
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
  user_id        INT NOT NULL AUTO_INCREMENT,
  nama_lengkap   VARCHAR(100) NOT NULL,
  email          VARCHAR(100) NOT NULL,
  password       VARCHAR(255) NOT NULL,            -- hash BCrypt
  tanggal_daftar DATE NULL DEFAULT (CURRENT_DATE),
  PRIMARY KEY (user_id),
  UNIQUE KEY email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 2. Tabel kategori_transaksi
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS kategori_transaksi (
  kategori_id   INT NOT NULL AUTO_INCREMENT,
  user_id       INT NOT NULL,
  nama_kategori VARCHAR(50) NOT NULL,
  PRIMARY KEY (kategori_id),
  UNIQUE KEY uq_kategori_user_nama (user_id, nama_kategori),
  CONSTRAINT kategori_transaksi_ibfk_1 FOREIGN KEY (user_id)
    REFERENCES users (user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 3. Tabel transaksi
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS transaksi (
  transaksi_id INT NOT NULL AUTO_INCREMENT,
  user_id      INT NOT NULL,
  kategori_id  INT NOT NULL,
  jumlah       DECIMAL(15,2) NOT NULL,
  tanggal      DATE NOT NULL,
  keterangan   VARCHAR(255) NULL DEFAULT NULL,
  tipe         ENUM('Pemasukan','Pengeluaran') NOT NULL,
  PRIMARY KEY (transaksi_id),
  KEY user_id (user_id),
  KEY kategori_id (kategori_id),
  KEY idx_transaksi_user_tanggal (user_id, tanggal),
  CONSTRAINT transaksi_ibfk_1 FOREIGN KEY (user_id)
    REFERENCES users (user_id) ON DELETE CASCADE,
  CONSTRAINT transaksi_ibfk_2 FOREIGN KEY (kategori_id)
    REFERENCES kategori_transaksi (kategori_id) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 4. Tabel materi
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS materi (
  materi_id      INT NOT NULL AUTO_INCREMENT,
  judul          VARCHAR(150) NOT NULL,
  kategori       ENUM('Anggaran','Menabung','Investasi','Utang','Proteksi','Perencanaan') NOT NULL,
  ringkasan      VARCHAR(255) NULL DEFAULT NULL,
  konten         TEXT NULL,
  penulis        VARCHAR(100) NULL DEFAULT NULL,
  tanggal_terbit DATE NULL DEFAULT NULL,
  waktu_baca     INT NULL DEFAULT NULL,
  urutan         INT NULL DEFAULT NULL,
  is_unggulan    TINYINT NULL DEFAULT 0,
  PRIMARY KEY (materi_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 5. Tabel progress_materi
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS progress_materi (
  progress_id    INT NOT NULL AUTO_INCREMENT,
  user_id        INT NOT NULL,
  materi_id      INT NOT NULL,
  status_selesai TINYINT NULL DEFAULT 0,
  tanggal_akses  DATETIME NULL DEFAULT NULL,
  PRIMARY KEY (progress_id),
  UNIQUE KEY uq_progress_user_materi (user_id, materi_id),
  KEY user_id (user_id),
  KEY materi_id (materi_id),
  CONSTRAINT progress_materi_ibfk_1 FOREIGN KEY (user_id)
    REFERENCES users (user_id) ON DELETE CASCADE,
  CONSTRAINT progress_materi_ibfk_2 FOREIGN KEY (materi_id)
    REFERENCES materi (materi_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 6. Tabel kuis
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS kuis (
  kuis_id    INT NOT NULL AUTO_INCREMENT,
  judul_kuis VARCHAR(150) NOT NULL,
  deskripsi  VARCHAR(255) NULL DEFAULT NULL,
  kategori   ENUM('Anggaran','Menabung','Investasi','Utang','Proteksi','Perencanaan') NULL DEFAULT NULL,
  urutan     INT NULL DEFAULT NULL,
  is_aktif   TINYINT NOT NULL DEFAULT 1,
  PRIMARY KEY (kuis_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 7. Tabel soal
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS soal (
  soal_id       INT NOT NULL AUTO_INCREMENT,
  kuis_id       INT NOT NULL,
  materi_id     INT NOT NULL,
  topik         VARCHAR(50) NULL DEFAULT NULL,
  pertanyaan    TEXT NOT NULL,
  pilihan_a     VARCHAR(255) NOT NULL,
  pilihan_b     VARCHAR(255) NOT NULL,
  pilihan_c     VARCHAR(255) NOT NULL,
  pilihan_d     VARCHAR(255) NOT NULL,
  jawaban_benar ENUM('A','B','C','D') NOT NULL,
  PRIMARY KEY (soal_id),
  KEY kuis_id (kuis_id),
  KEY materi_id (materi_id),
  CONSTRAINT soal_ibfk_1 FOREIGN KEY (kuis_id)
    REFERENCES kuis (kuis_id) ON DELETE CASCADE,
  CONSTRAINT soal_ibfk_2 FOREIGN KEY (materi_id)
    REFERENCES materi (materi_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 8. Tabel hasil_kuis
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS hasil_kuis (
  hasil_id           INT NOT NULL AUTO_INCREMENT,
  user_id            INT NOT NULL,
  kuis_id            INT NOT NULL,
  nilai              INT NOT NULL,
  tanggal_pengerjaan DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (hasil_id),
  KEY user_id (user_id),
  KEY kuis_id (kuis_id),
  CONSTRAINT hasil_kuis_ibfk_1 FOREIGN KEY (user_id)
    REFERENCES users (user_id) ON DELETE CASCADE,
  CONSTRAINT hasil_kuis_ibfk_2 FOREIGN KEY (kuis_id)
    REFERENCES kuis (kuis_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 9. Tabel detail_hasil_kuis
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS detail_hasil_kuis (
  detail_hasil_id INT NOT NULL AUTO_INCREMENT,
  hasil_id        INT NOT NULL,
  soal_id         INT NOT NULL,
  jawaban_user    ENUM('A','B','C','D') NULL DEFAULT NULL,
  is_benar        TINYINT NOT NULL,
  PRIMARY KEY (detail_hasil_id),
  KEY hasil_id (hasil_id),
  KEY soal_id (soal_id),
  CONSTRAINT detail_hasil_kuis_ibfk_1 FOREIGN KEY (hasil_id)
    REFERENCES hasil_kuis (hasil_id) ON DELETE CASCADE,
  CONSTRAINT detail_hasil_kuis_ibfk_2 FOREIGN KEY (soal_id)
    REFERENCES soal (soal_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 10. Tabel topik_kuis
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS topik_kuis (
  topik_id   INT NOT NULL AUTO_INCREMENT,
  kuis_id    INT NOT NULL,
  nama_topik VARCHAR(50) NOT NULL,
  PRIMARY KEY (topik_id),
  KEY kuis_id (kuis_id),
  CONSTRAINT fk_topik_kuis_kuis FOREIGN KEY (kuis_id)
    REFERENCES kuis (kuis_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- =====================================================================
-- VIEWS (4 view dengan kolom user_id)
-- =====================================================================

-- VIEW 1: detail satu kali pengerjaan kuis beserta tiap soalnya
CREATE OR REPLACE VIEW vw_detail_hasil_kuis AS
SELECT
  h.hasil_id,
  h.user_id,
  h.tanggal_pengerjaan,
  u.nama_lengkap,
  k.judul_kuis,
  h.nilai,
  s.soal_id,
  s.pertanyaan,
  d.jawaban_user,
  s.jawaban_benar,
  CASE WHEN d.is_benar = 1 THEN 'Benar' ELSE 'Salah' END AS status_jawaban
FROM hasil_kuis AS h
JOIN users             AS u ON h.user_id  = u.user_id
JOIN kuis              AS k ON h.kuis_id  = k.kuis_id
JOIN detail_hasil_kuis AS d ON h.hasil_id = d.hasil_id
JOIN soal              AS s ON d.soal_id  = s.soal_id;

-- VIEW 2: riwayat transaksi keuangan pengguna
CREATE OR REPLACE VIEW vw_riwayat_transaksi AS
SELECT
  t.transaksi_id,
  t.user_id,
  t.tanggal,
  u.nama_lengkap,
  c.nama_kategori,
  t.tipe,
  t.jumlah,
  t.keterangan
FROM transaksi AS t
JOIN users              AS u ON t.user_id     = u.user_id
JOIN kategori_transaksi AS c ON t.kategori_id = c.kategori_id;

-- VIEW 3: ringkasan hasil kuis per pengerjaan (jumlah soal, benar, salah)
CREATE OR REPLACE VIEW vw_ringkasan_hasil_kuis AS
SELECT
  h.hasil_id,
  h.user_id,
  h.tanggal_pengerjaan,
  u.nama_lengkap,
  k.judul_kuis,
  k.kategori,
  COUNT(d.detail_hasil_id)                      AS jumlah_soal,
  SUM(CASE WHEN d.is_benar = 1 THEN 1 ELSE 0 END) AS jumlah_benar,
  SUM(CASE WHEN d.is_benar = 0 THEN 1 ELSE 0 END) AS jumlah_salah,
  h.nilai
FROM hasil_kuis AS h
JOIN users             AS u ON h.user_id  = u.user_id
JOIN kuis              AS k ON h.kuis_id  = k.kuis_id
JOIN detail_hasil_kuis AS d ON h.hasil_id = d.hasil_id
GROUP BY
  h.hasil_id,
  h.user_id,
  h.tanggal_pengerjaan,
  u.nama_lengkap,
  k.judul_kuis,
  k.kategori,
  h.nilai;

-- VIEW 4: progres belajar materi per pengguna
CREATE OR REPLACE VIEW vw_progress_materi AS
SELECT
  p.progress_id,
  p.user_id,
  u.nama_lengkap,
  m.judul AS judul_materi,
  m.kategori,
  m.waktu_baca,
  CASE WHEN p.status_selesai = 1 THEN 'Selesai' ELSE 'Belum selesai' END AS status_belajar,
  p.tanggal_akses
FROM progress_materi AS p
JOIN users  AS u ON p.user_id   = u.user_id
JOIN materi AS m ON p.materi_id = m.materi_id;
