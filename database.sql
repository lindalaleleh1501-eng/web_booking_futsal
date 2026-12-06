-- FutsalBook - Database MySQL
CREATE DATABASE IF NOT EXISTS futsal_booking CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE futsal_booking;

DROP TABLE IF EXISTS booking;
DROP TABLE IF EXISTS lapangan;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,          -- MD5 (khusus demo)
  nama VARCHAR(100) NOT NULL,
  role ENUM('admin','staff','user') NOT NULL DEFAULT 'user'
) ENGINE=InnoDB;

CREATE TABLE lapangan (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100) NOT NULL,
  kategori ENUM('Vinyl','Sintetis','Interlock','Parquet') NOT NULL,
  harga_per_jam INT NOT NULL,
  deskripsi TEXT,
  status ENUM('tersedia','perawatan') NOT NULL DEFAULT 'tersedia'
) ENGINE=InnoDB;

CREATE TABLE booking (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  lapangan_id INT NOT NULL,
  tanggal DATE NOT NULL,
  jam_mulai TIME NOT NULL,
  jam_selesai TIME NOT NULL,
  durasi INT NOT NULL,
  total INT NOT NULL,
  status ENUM('dipesan','selesai','batal') NOT NULL DEFAULT 'dipesan',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (lapangan_id) REFERENCES lapangan(id) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO users (username, password, nama, role) VALUES
('admin', MD5('admin123'), 'Administrator', 'admin'),
('budi',  MD5('budi123'),  'Budi Santoso',  'user'),
('siti',  MD5('siti123'),  'Siti Rahma',    'user'),
('rian',  MD5('rian123'),  'Rian Pratama',  'staff');

INSERT INTO lapangan (nama, kategori, harga_per_jam, deskripsi, status) VALUES
('Lapangan A - Vinyl',      'Vinyl',     120000, 'Lantai vinyl standar indoor, pencahayaan LED terang.', 'tersedia'),
('Lapangan B - Sintetis',   'Sintetis',  150000, 'Rumput sintetis kualitas turnamen dengan drainase baik.', 'tersedia'),
('Lapangan C - Interlock',  'Interlock', 100000, 'Lantai interlock anti selip, cocok untuk latihan.', 'tersedia'),
('Lapangan D - Parquet',    'Parquet',   180000, 'Lantai kayu parquet premium, tribun penonton.', 'tersedia'),
('Lapangan E - Sintetis',   'Sintetis',  140000, 'Lapangan outdoor dengan atap penuh.', 'tersedia'),
('Lapangan VIP - Parquet',  'Parquet',   250000, 'Sedang renovasi lantai (tidak dapat dipesan).', 'perawatan');

INSERT INTO booking (user_id, lapangan_id, tanggal, jam_mulai, jam_selesai, durasi, total, status) VALUES
(2, 1, CURDATE() + INTERVAL 1 DAY, '19:00:00', '21:00:00', 2, 240000, 'dipesan'),
(2, 2, CURDATE() - INTERVAL 3 DAY, '16:00:00', '17:00:00', 1, 150000, 'selesai'),
(3, 4, CURDATE() + INTERVAL 2 DAY, '20:00:00', '22:00:00', 2, 360000, 'dipesan'),
(3, 3, CURDATE() - INTERVAL 5 DAY, '18:00:00', '19:00:00', 1, 100000, 'batal');
