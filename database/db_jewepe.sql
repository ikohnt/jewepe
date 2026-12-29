-- =========================================================================
-- DATABASE: db_jewepe
-- Studi Kasus: Website Wedding Organizer JeWePe (CodeIgniter 3)
-- Import file ini melalui phpMyAdmin atau MySQL CLI:
--    mysql -u root -p < db_jewepe.sql
-- =========================================================================

CREATE DATABASE IF NOT EXISTS `db_jewepe` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `db_jewepe`;

-- -------------------------------------------------------------------------
-- Tabel 1: tb_users (Administrator)
-- -------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tb_users` (
  `user_id` INT(11) NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `username` VARCHAR(50) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `unique_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Inisialisasi akun Administrator
INSERT INTO `tb_users` (`user_id`, `name`, `username`, `password`) VALUES
(1, 'Administrator', 'admin', '$2y$10$1z2glBOsJwa4MCkhHOHzX.b1ckiZWct8P5AhrdLCD417ZVT836Nh6')
ON DUPLICATE KEY UPDATE `name` = VALUES(`name`);

-- -------------------------------------------------------------------------
-- Tabel 2: tb_settings (Profil & Informasi Website)
-- -------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tb_settings` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `website_name` VARCHAR(100) NOT NULL,
  `phone_number1` VARCHAR(30) DEFAULT NULL,
  `phone_number2` VARCHAR(30) DEFAULT NULL,
  `email1` VARCHAR(100) DEFAULT NULL,
  `email2` VARCHAR(100) DEFAULT NULL,
  `address` TEXT DEFAULT NULL,
  `header_bussines_hour` VARCHAR(50) DEFAULT NULL,
  `time_bussines_hour` VARCHAR(50) DEFAULT NULL,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `tb_settings` (`id`, `website_name`, `phone_number1`, `email1`, `address`, `header_bussines_hour`, `time_bussines_hour`) VALUES
(1, 'Wedding Organizer JeWePe', '0811-1222-2222', 'kontak@jewepe.com', 'Jl. Raya Kalimalang No. 12, Bekasi, Jawa Barat', 'Senin - Sabtu', '08:00 - 17:00 WIB')
ON DUPLICATE KEY UPDATE
  `website_name` = VALUES(`website_name`),
  `phone_number1` = VALUES(`phone_number1`),
  `email1` = VALUES(`email1`),
  `address` = VALUES(`address`),
  `header_bussines_hour` = VALUES(`header_bussines_hour`),
  `time_bussines_hour` = VALUES(`time_bussines_hour`);

-- -------------------------------------------------------------------------
-- Tabel 3: tb_catalogues (Katalog Paket Pernikahan)
-- -------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tb_catalogues` (
  `catalogue_id` INT(11) NOT NULL AUTO_INCREMENT,
  `user_id` INT(11) NOT NULL DEFAULT 1,
  `package_name` VARCHAR(150) NOT NULL,
  `price` BIGINT(20) NOT NULL,
  `image` VARCHAR(255) NOT NULL,
  `description` TEXT NOT NULL,
  `status_publish` ENUM('Y','N') NOT NULL DEFAULT 'Y',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`catalogue_id`),
  KEY `fk_catalogues_user` (`user_id`),
  CONSTRAINT `fk_catalogues_user` FOREIGN KEY (`user_id`) REFERENCES `tb_users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `tb_catalogues` (`catalogue_id`, `user_id`, `package_name`, `price`, `image`, `description`, `status_publish`) VALUES
(1, 1, 'Paket Intimate Akad', 12500000, 'paket-intimate-akad.jpg', 'Paket pernikahan hangat dan sakral untuk 50–100 Tamu, dirancang khusus bagi pasangan yang menginginkan momen akad nikah elegan dan berkesan.\n\n• Dekorasi Akad Nikah 4m dengan backdrop kain ivory & bunga segar\n• Rias & Busana Pengantin Akad (1 pasang) + Melati Segar\n• Rias & Busana Orang Tua Kedua Mempelai (2 pasang)\n• MC Akad Nikah Profesional & Sound System Standar\n• 50 Kursi Tiffany Putih & Meja Akad Eksklusif\n• Dokumentasi Foto & Video Highlight (1 Album Kolase + Softfile)\n• Tim Wedding Organizer 4 Kru (Pendampingan Hari-H)', 'Y'),
(2, 1, 'Paket Silver Elegant', 22000000, 'paket-silver-elegant.jpg', 'Paket resepsi modern dan elegan untuk 200 Tamu dengan perpaduan dekorasi champagne gold, catering lezat, dan dokumentasi lengkap.\n\n• Dekorasi Pelaminan Modern 6m, Mini Garden & Lorong Bunga\n• Rias & Busana Pengantin Akad dan Resepsi (2 pasang)\n• Rias & Busana Orang Tua (2 pasang) + 4 Pagar Ayu\n• Catering Buffet 200 Porsi + 2 Stall Gubukan Pilihan\n• MC Akad & Resepsi + Live Acoustic Entertainment\n• Dokumentasi Foto Unlimited & Video Cinematic Full HD\n• Tim Wedding Organizer 6 Kru + Free Buku Tamu & Kotak Angpau', 'Y'),
(3, 1, 'Paket Garden Romantic', 32500000, 'paket-garden-romantic.jpg', 'Paket pernikahan outdoor romantis untuk 300 Tamu di bawah gemerlap lampu fairy lights dengan sentuhan rustic floral yang memukau.\n\n• Dekorasi Outdoor Garden, Pergola Floral Arch & Canopy Fairy Lights\n• Rias & Busana Pengantin Modern Internasional (Akad & Resepsi)\n• Catering Buffet 300 Porsi + 3 Stall Gubukan + Coffee Bar\n• Live Acoustic Band & MC Bilingual Profesional\n• Dokumentasi Foto, Video Drone & Same Day Edit (SDE)\n• Area Photobooth Rustic + Welcome Sign & Seating Chart Custom\n• Tim Wedding Organizer 8 Kru + Konsultasi Konsep dari H-60', 'Y'),
(4, 1, 'Paket Adat Nusantara', 38000000, 'paket-adat-nusantara.jpg', 'Paket pernikahan adat Jawa, Sunda, atau Nusantara untuk 400 Tamu dengan gebyok ukir megah, prosesi adat sakral, dan jamuan istimewa.\n\n• Dekorasi Pelaminan Adat Gebyok / Modifikasi 8m + Janur & Melati Segar\n• Rias Paes / Siger & Busana Pengantin Adat Lengkap (Akad & Resepsi)\n• Busana Orang Tua, Besan & Pagar Ayu/Bagus (6 pasang)\n• Pendampingan Prosesi Adat Lengkap (Siraman, Sungkem & Kirab)\n• Catering Buffet 400 Porsi + 4 Stall Kuliner Tradisional\n• Iringan Musik Tradisional / Gamelan & MC Adat Berpengalaman\n• Dokumentasi Album Eksklusif, Video Cinematic & Tim WO 10 Kru', 'Y'),
(5, 1, 'Paket Gold Royal', 48500000, 'paket-gold-royal.jpg', 'Paket ballroom mewah untuk 500 Tamu dengan dekorasi bunga segar premium, mirror aisle, kue pengantin bertingkat, dan layanan VIP.\n\n• Dekorasi Pelaminan Grand 10m Full Fresh Flowers & Reflective Mirror Aisle\n• Rias & Busana Pengantin Eksklusif (Custom Fitting) + 2 Keluarga Inti\n• Catering Hotel Premium 500 Porsi + 5 Stall Gubukan + Meja VIP Keluarga\n• 3-Tier Luxury Wedding Cake & Champagne Pouring Ceremony\n• Full Band Entertainment & MC Profesional Berpengalaman\n• 2 Fotografer + 2 Videografer + Same Day Edit + Photobooth 360°\n• Bonus Sesi Prewedding Studio & Tim WO 12 Kru', 'Y'),
(6, 1, 'Paket Platinum Grand Ballroom', 75000000, 'paket-platinum-ballroom.jpg', 'Paket pernikahan grand luxury all-inclusive untuk 800–1000 Tamu dengan desain dekorasi custom 3D, katering bintang 5, dan layanan full planning.\n\n• Dekorasi Grand Ballroom 14m Custom 3D Full Imported Fresh Flowers\n• Tata Cahaya Ambient Ballroom & Background LED Videotron\n• MUA Ternama & Busana Designer Couture (Akad & Resepsi)\n• Catering Bintang 5 (800 Porsi + 7 Stall + VIP Family Dining)\n• Full Orchestra / Band + MC Senior & Sound System Konser\n• Tim Dokumentasi Lengkap + Drone + SDE + Photobooth Unlimited\n• Bonus Honeymoon Staycation 3H2M Bali, Bridal Car & Tim WO 15 Kru (H-90)', 'Y')
ON DUPLICATE KEY UPDATE
  `package_name` = VALUES(`package_name`),
  `price` = VALUES(`price`),
  `image` = VALUES(`image`),
  `description` = VALUES(`description`),
  `status_publish` = VALUES(`status_publish`);

-- -------------------------------------------------------------------------
-- Tabel 4: tb_order (Pesanan dari Pengunjung / Pemesan)
-- -------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `tb_order` (
  `order_id` INT(11) NOT NULL AUTO_INCREMENT,
  `user_id` INT(11) DEFAULT 1,
  `catalogue_id` INT(11) NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `phone_number` VARCHAR(20) NOT NULL,
  `wedding_date` DATE NOT NULL,
  `status` ENUM('requested','approved') NOT NULL DEFAULT 'requested',
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`order_id`),
  KEY `fk_order_catalogue` (`catalogue_id`),
  CONSTRAINT `fk_order_catalogue` FOREIGN KEY (`catalogue_id`) REFERENCES `tb_catalogues` (`catalogue_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
