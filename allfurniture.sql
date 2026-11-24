-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: allfurniture
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Furniture Ruang Tamu','furniture-ruang-tamu','Set lengkap furniture ruang tamu dengan desain premium','sofa',NULL,1,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(2,'Furniture Kamar Tidur','furniture-kamar-tidur','Meja tidur, lemari, dan perlengkapan kamar tidur premium','bed',NULL,2,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(3,'Furniture Ruang Makan','furniture-ruang-makan','Meja makan, kursi, dan set meja makan elegan','utensils',NULL,3,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(4,'Meja dan Kursi Sekolah','meja-dan-kursi-sekolah','Meja dan kursi sekolah ergonomis dan tahan lama','chalkboard',NULL,4,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(5,'Meja Guru dan Furniture Guru','meja-guru-dan-furniture-guru','Furniture khusus untuk ruang guru dan tenaga pendidikan','user-graduate',NULL,5,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(6,'Lemari dan Rak Penyimpanan','lemari-dan-rak-penyimpanan','Lemari rak penyimpanan untuk berbagai kebutuhan ruang','drawer',NULL,6,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(7,'Furniture Kantor','furniture-kantor','Meja kerja, rak arsip, dan furniture kantor premium','briefcase',NULL,7,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(8,'Furniture Custom','furniture-custom','Desain furniture custom sesuai kebutuhan khusus pelanggan','palette',NULL,8,1,'2026-10-31 23:43:45','2026-10-31 23:43:45');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company_features`
--

DROP TABLE IF EXISTS `company_features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `company_features` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `icon` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company_features`
--

LOCK TABLES `company_features` WRITE;
/*!40000 ALTER TABLE `company_features` DISABLE KEYS */;
INSERT INTO `company_features` VALUES (1,'truck-moving','Kirim ke Mana saja','Layanan pengiriman ke seluruh Indonesia dengan paket yang aman dan terpercaya',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(2,'palette','Desain Custom','Furniture dibuat sesuai desain dan spesifikasi yang Anda inginkan',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(3,'search','Pencarian Mudah','Temukan furniture ideal dengan filter kategori dan pencarian yang cepat',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(4,'headphones','Konsultasi Gratis','Tim desain siap membantu konsultasi kebutuhan furniture Anda',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(5,'shield-check','Kualitas Terjamin','Semua produk teruji kualitas dan finishing yang sempurna',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(6,'users','Banyak Pilihan','Jutaan pilihan furniture untuk rumah dan sekolah dengan variasi desain yang luas',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(7,'handshake','Jasa Pasang Profesional','Tim instalasi terlatih memastikan furniture dipasang dengan benar dan rapi',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(8,'lightbulb','Garansi Produk','Produk memiliki garansi kualitas dan finishing untuk jangka panjang',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(9,'headset','Support 24/7','Tim customer service siap membantu Anda kapan saja',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(10,'folder','Organisir dengan Elegan','Solusi penyimpanan yang fungsional untuk mengoptimalkan ruang Anda',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(11,'book-open','Konsultasi Desain','Tim desain siap membantu merancang ruang Anda dengan furniture yang tepat',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(12,'pallet','Harga Kompetitif','Kualitas premium dengan harga yang bersaing dan transparan',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(13,'calendar','Tempo Pengiriman','Waktu pengiriman yang dapat diandalkan sesuai jadwal yang disepakati',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(14,'hand-pointer','Panduan Pilihan','Bantuan untuk memilih furniture yang tepat sesuai ruang dan kebutuhan Anda',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(15,'check-circle','Satisfaction Guaranteed','Kepuasan pelanggan adalah prioritas utama dalam setiap transaksi',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(16,'layers','Rumah & Sekolah','Furniture yang dirancang khusus untuk kedua segmen, rumah dan sekolah',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(17,'briefcase','Pelayanan Pribadi','Pelayanan khusus dan terpercaya untuk setiap pelanggan',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(18,'clipboard-check','Pemesanan Mudah','Proses pemesanan yang mudah dari konsultasi hingga pengiriman',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(19,'exclamation-triangle','Konfirmasi Dini','Konfirmasi pesanan dan estimasi waktu produksi segera setelah pembayaran diterima',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(20,'package','Pengiriman Langsung','Barang dikirim langsung dari workshop ke lokasi pemasangan Anda',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(21,'activity','Berbagai Variasi','Warna, material, dan ukuran yang dapat disesuaikan dengan kebutuhan Anda',0,1,'2026-10-31 23:43:45','2026-10-31 23:43:45');
/*!40000 ALTER TABLE `company_features` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contact_messages` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `whatsapp` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `requirement` text DEFAULT NULL,
  `message` text NOT NULL,
  `status` enum('new','processed','completed') NOT NULL DEFAULT 'new',
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faqs`
--

DROP TABLE IF EXISTS `faqs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faqs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `sort_order` smallint(5) unsigned NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faqs`
--

LOCK TABLES `faqs` WRITE;
/*!40000 ALTER TABLE `faqs` DISABLE KEYS */;
INSERT INTO `faqs` VALUES (1,'Apakah tersedia furniture untuk rumah dan sekolah?','Ya, kami menyediakan furniture untuk kedua segmen dengan desain yang sesuai kebutuhan masing-masing. Untuk rumah kami menyediakan furniture ruang tamu, kamar tidur, ruang makan, dan lainnya. Untuk sekolah tersedia meja, kursi, lemari, dan furniture kelas yang ergonomis.',1,1,'2026-11-01 21:10:49','2026-11-01 21:10:49'),(2,'Apakah bisa memesan furniture custom?','Tentu saja. Kami menawarkan layanan furniture custom sesuai desain, ukuran, warna, dan material yang Anda inginkan. Tim desainer kami siap membantu dari tahap konsultasi hingga produksi selesai.',2,1,'2026-11-01 21:10:49','2026-11-01 21:10:49'),(3,'Bagaimana cara meminta penawaran harga?','Anda bisa menghubungi kami melalui WhatsApp atau mengisi formulir kontak di website. Sertakan informasi jenis furniture, ukuran ruangan, dan kebutuhan khusus. Tim kami akan merespons dan memberikan penawaran harga dalam 1x24 jam.',3,1,'2026-11-01 21:10:49','2026-11-01 21:10:49'),(4,'Apakah tersedia layanan pengiriman dan pemasangan?','Ya, kami menawarkan layanan pengiriman ke seluruh Indonesia dengan pengemasan yang aman. Tersedia juga jasa pemasangan oleh tim profesional kami yang berpengalaman, sehingga furniture terpasang dengan rapi dan tepat.',4,1,'2026-11-01 21:10:49','2026-11-01 21:10:49'),(5,'Berapa lama waktu produksi furniture?','Waktu produksi tergantung pada jenis dan kompleksitas furniture. Untuk produk standar biasanya 7-14 hari kerja. Untuk furniture custom, estimasi akan diberikan setelah konsultasi desain dan konfirmasi pesanan.',5,1,'2026-11-01 21:10:49','2026-11-01 21:10:49'),(6,'Apakah ada garansi untuk produk ALL FURNITURE?','Ya, semua produk kami dilengkapi garansi kualitas material dan finishing. Jika terdapat kerusakan akibat cacat produksi dalam periode garansi, kami akan melakukan perbaikan atau penggantian tanpa biaya tambahan.',6,1,'2026-11-01 21:10:49','2026-11-01 21:10:49');
/*!40000 ALTER TABLE `faqs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2026_11_01_062234_create_users_table',1),(2,'2026_11_01_062258_create_navigation_items_table',1),(3,'2026_11_01_062639_create_site_settings_table',1),(4,'2026_11_01_062848_create_categories_table',1),(5,'2026_11_01_063252_create_products_table',1),(6,'2026_11_01_063308_create_product_images_table',1),(7,'2026_11_01_063319_create_product_variants_table',1),(8,'2026_11_01_063330_create_company_features_table',1),(9,'2026_11_01_063349_create_projects_table',1),(10,'2026_11_01_063408_create_project_images_table',1),(11,'2026_11_01_063452_create_testimonials_table',1),(12,'2026_11_01_063722_create_contact_messages_table',1),(13,'2026_11_01_064135_create_social_links_table',1),(14,'2026_11_01_064349_create_ordering_steps_table',2),(15,'2026_11_01_070841_create_sessions_table',3),(16,'2026_11_01_072554_create_password_reset_tokens_table',4),(17,'2026_11_01_074904_create_cache_table',5),(18,'2026_11_01_080202_add_soft_deletes_to_products_table',6),(19,'2026_11_02_040858_create_faqs_table',7),(20,'2026_11_04_114025_make_category_id_nullable_on_products_table',8),(21,'2026_11_04_115135_add_shopee_fields_to_products_table',9),(22,'2026_11_04_115135_create_product_materials_table',9);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `navigation_items`
--

DROP TABLE IF EXISTS `navigation_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `navigation_items` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL,
  `target` varchar(255) NOT NULL DEFAULT '_self',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_external` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `navigation_items`
--

LOCK TABLES `navigation_items` WRITE;
/*!40000 ALTER TABLE `navigation_items` DISABLE KEYS */;
INSERT INTO `navigation_items` VALUES (1,'Beranda','/','_self',1,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(2,'Tentang Kami','/#tentang-kami','_self',2,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(3,'Produk Unggulan','/#produk-unggulan','_self',3,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(4,'Kategori Produk','/kategori-produk','_self',4,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(5,'Keunggulan','/#keunggulan','_self',5,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(6,'Proyek','/#proyek','_self',6,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(7,'Testimoni','/#testimoni','_self',7,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(8,'FAQ','/#faq','_self',8,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(9,'Kontak','/#kontak','_self',9,1,0,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(10,'Hubungi Kami','https://wa.me/628123456789','_blank',10,1,1,'2026-10-31 23:43:45','2026-10-31 23:43:45');
/*!40000 ALTER TABLE `navigation_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ordering_steps`
--

DROP TABLE IF EXISTS `ordering_steps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ordering_steps` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `icon` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `step_number` int(11) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordering_steps`
--

LOCK TABLES `ordering_steps` WRITE;
/*!40000 ALTER TABLE `ordering_steps` DISABLE KEYS */;
INSERT INTO `ordering_steps` VALUES (1,'check-circle','Selesai','Furniture selesai dipasang dan siap digunakan',1,0,1,'2026-10-31 23:44:04','2026-11-01 21:02:29');
/*!40000 ALTER TABLE `ordering_steps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_images` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `alt_text` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_images_product_id_foreign` (`product_id`),
  CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,1,'products/kBl40Vv7V3PawOpwPw9m49g5T6OF3ucRyykMyAqI.png',NULL,0,1,'2026-11-04 04:41:59','2026-11-04 04:41:59');
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_materials`
--

DROP TABLE IF EXISTS `product_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_materials` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `spec_notes` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_materials_product_id_foreign` (`product_id`),
  CONSTRAINT `product_materials_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_materials`
--

LOCK TABLES `product_materials` WRITE;
/*!40000 ALTER TABLE `product_materials` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variants`
--

DROP TABLE IF EXISTS `product_variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_variants` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `value` varchar(255) NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `sku` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_variants_product_id_foreign` (`product_id`),
  CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variants`
--

LOCK TABLES `product_variants` WRITE;
/*!40000 ALTER TABLE `product_variants` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint(20) unsigned DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `material` varchar(255) DEFAULT NULL,
  `dimensions` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `price_label` varchar(255) DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `badge` varchar(255) DEFAULT NULL,
  `shopee_url` varchar(255) DEFAULT NULL,
  `shopee_store_name` varchar(255) DEFAULT NULL,
  `shopee_notes` text DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_slug_unique` (`slug`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'KURISO','kuriso',NULL,NULL,NULL,NULL,NULL,1,1,0,NULL,NULL,NULL,NULL,NULL,NULL,0,'2026-11-04 04:41:59','2026-11-04 05:16:44',NULL);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_images`
--

DROP TABLE IF EXISTS `project_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `project_images` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `project_id` bigint(20) unsigned NOT NULL,
  `image_path` varchar(255) NOT NULL,
  `alt_text` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_images_project_id_foreign` (`project_id`),
  CONSTRAINT `project_images_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_images`
--

LOCK TABLES `project_images` WRITE;
/*!40000 ALTER TABLE `project_images` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `projects` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `year` int(11) DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `projects_slug_unique` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('0X2mr4Cbm0msd1VY3zEVaKJqS29pxlYRSZQz5LYg',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ0tsaDN6b0diaDJkeWFHbGM3bFF6NUNFcmlpRDNZU2RZTm9PVmRpNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jYXRlZ29yaWVzL2Z1cm5pdHVyZS1rYW50b3IvcHJvZHVjdHMiO3M6NToicm91dGUiO3M6MTc6ImNhdGVnb3J5LnByb2R1Y3RzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1795266716),('AObn9ydVcep4uoAJzRzl3nVYHsfiauDU3eUIXl4v',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','YTo1OntzOjY6Il90b2tlbiI7czo0MDoia2h0TXRXbGlUMTAyRm5CMGRUcXhWZFo4U3hFTHViVUd6cTVZaUtnYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9zZXR0aW5ncyI7czo1OiJyb3V0ZSI7czoxNDoiYWRtaW4uc2V0dGluZ3MiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiJjM2FhZWY2YTIwNTE4OWM3OWZiM2FlYmFkYTk0NmYyYzk1NjViNDkwNTE0MDY4MjJkZTZkNzg1M2QwNzI5MzUzIjt9',1795494759),('NVDcVH3zYJp03enJgOaf2MfwE2axtb1pDOJQbfBR',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36 Edg/157.0.0.0','YTozOntzOjY6Il90b2tlbiI7czo0MDoiejJ1S2ZBTmJmalpmOUp5NmZXYWtMVlpLMmI2b1V4T3FieGZsNEZKVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==',1795262240);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `site_settings`
--

DROP TABLE IF EXISTS `site_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `site_settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `value` text DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'text',
  `group` varchar(255) NOT NULL DEFAULT 'general',
  `label` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_settings`
--

LOCK TABLES `site_settings` WRITE;
/*!40000 ALTER TABLE `site_settings` DISABLE KEYS */;
INSERT INTO `site_settings` VALUES (1,'site_name','ALL FURNITURE','text','general','Nama Situs',NULL,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(2,'site_tagline','Furniture Berkualitas untuk Rumah dan Ruang Belajar','text','general','Tagline',NULL,2,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(3,'site_description','Menyediakan furniture premium untuk rumah, sekolah, dan kantor dengan kualitas terbaik dan harga terjangkau.','textarea','general','Deskripsi Situs',NULL,3,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(4,'site_logo','','image','general','Logo',NULL,4,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(5,'site_favicon','','image','general','Favicon',NULL,5,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(6,'contact_whatsapp','628123456789','text','contact','Nomor WhatsApp',NULL,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(7,'contact_email','info@allfurniture.com','email','contact','Email',NULL,2,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(8,'contact_address','Jl. Raya No. 123, Jakarta Selatan','textarea','contact','Alamat',NULL,3,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(9,'contact_hours','Senin - Sabtu: 08:00 - 17:00','text','contact','Jam Operasional',NULL,4,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(10,'contact_maps_embed','','textarea','contact','Google Maps Embed URL',NULL,5,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(11,'theme_primary_color','#d78f14','color','theme','Warna Utama',NULL,1,'2026-10-31 23:43:45','2026-11-03 21:45:56'),(12,'theme_secondary_color','#221b11','color','theme','Warna Sekunder',NULL,2,'2026-10-31 23:43:45','2026-11-03 21:45:07'),(13,'theme_accent_color','#cd961d','color','theme','Warna Aksen',NULL,3,'2026-10-31 23:43:45','2026-11-03 21:45:56'),(14,'theme_font_heading','Playfair Display','text','theme','Font Heading',NULL,4,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(15,'theme_font_body','Inter','text','theme','Font Body',NULL,5,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(16,'seo_title','ALL FURNITURE - Furniture Berkualitas untuk Rumah dan Sekolah','text','seo','SEO Title',NULL,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(17,'seo_description','ALL FURNITURE menyediakan furniture berkualitas premium untuk rumah, sekolah, dan kantor. Custom furniture, meja kursi sekolah, dan furniture ruang tamu.','textarea','seo','Meta Description',NULL,2,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(18,'seo_og_image','','image','seo','Open Graph Image',NULL,3,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(19,'navbar_background','#FFFFFF','color','navbar','Warna Background Navbar',NULL,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(20,'navbar_text_color','#2F4F4F','color','navbar','Warna Teks Navbar',NULL,2,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(21,'hero_headline','Furniture Berkualitas untuk Rumah dan Ruang Belajar','text','hero','Headline Utama',NULL,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(22,'hero_subheadline','Menciptakan ruang yang nyaman, fungsional, dan estetis dengan furniture premium yang dirancang khusus untuk kebutuhan Anda.','textarea','hero','Sub-headline',NULL,2,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(23,'hero_cta_primary_text','Jelajahi Produk','text','hero','Teks Tombol Utama',NULL,3,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(24,'hero_cta_primary_link','#produk','text','hero','Link Tombol Utama',NULL,4,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(25,'hero_cta_secondary_text','Konsultasi Gratis','text','hero','Teks Tombol Sekunder',NULL,5,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(26,'hero_cta_secondary_link','#kontak','text','hero','Link Tombol Sekunder',NULL,6,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(27,'hero_image_desktop','settings/6gud8FBljzuP9fW3itUSf100dPBP4fMQh2JTEEuB.png','image','hero','Gambar Desktop',NULL,7,'2026-10-31 23:43:45','2026-11-03 04:23:38'),(28,'hero_image_mobile','settings/ooFdweXs5BVbITB72FePklyRozLnU42Hof6idYfo.png','image','hero','Gambar Mobile',NULL,8,'2026-10-31 23:43:45','2026-11-03 04:23:38'),(29,'hero_image_position','right','select','hero','Posisi Gambar','left, center, right',9,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(30,'about_title','Tentang Kami','text','about','Judul Section',NULL,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(31,'about_story','ALL FURNITURE didirikan dengan visi untuk menyediakan furniture berkualitas tinggi yang mengutamakan kenyamanan, fungsionalitas, dan estetika.','textarea','about','Cerita Perusahaan',NULL,2,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(32,'about_vision','Menjadi penyedia furniture terpercaya nomor satu di Indonesia untuk segmen rumah, sekolah, dan kantor.','textarea','about','Visi',NULL,3,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(33,'about_mission','Memberikan solusi furniture berkualitas dengan desain fungsional, material terbaik, dan layanan pelanggan yang prima.','textarea','about','Misi',NULL,4,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(34,'about_image','','image','about','Gambar Workshop/Showroom',NULL,5,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(35,'stat_1_label','Proyek Selesai','text','stats','Statistik 1 Label',NULL,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(36,'stat_1_value','500+','text','stats','Statistik 1 Nilai',NULL,2,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(37,'stat_2_label','Pelanggan Puas','text','stats','Statistik 2 Label',NULL,3,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(38,'stat_2_value','1000+','text','stats','Statistik 2 Nilai',NULL,4,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(39,'stat_3_label','Tahun Pengalaman','text','stats','Statistik 3 Label',NULL,5,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(40,'stat_3_value','15+','text','stats','Statistik 3 Nilai',NULL,6,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(41,'stat_4_label','Produk Tersedia','text','stats','Statistik 4 Label',NULL,7,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(42,'stat_4_value','200+','text','stats','Statistik 4 Nilai',NULL,8,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(43,'footer_description','ALL FURNITURE menyediakan furniture berkualitas untuk rumah, sekolah, dan kantor dengan desain modern dan material terbaik.','textarea','footer','Deskripsi Footer',NULL,1,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(44,'footer_copyright','ALL FURNITURE. All rights reserved.','text','footer','Copyright Text',NULL,2,'2026-10-31 23:43:45','2026-10-31 23:43:45'),(45,'footer_privacy_link','#','text','footer','Link Kebijakan Privasi',NULL,3,'2026-10-31 23:43:45','2026-10-31 23:43:45');
/*!40000 ALTER TABLE `site_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_links`
--

DROP TABLE IF EXISTS `social_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `social_links` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `platform` varchar(255) NOT NULL,
  `url` varchar(255) NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_links`
--

LOCK TABLES `social_links` WRITE;
/*!40000 ALTER TABLE `social_links` DISABLE KEYS */;
INSERT INTO `social_links` VALUES (1,'Instagram','https://www.instagram.com/',NULL,1,1,'2026-11-07 08:38:16','2026-11-07 08:38:16');
/*!40000 ALTER TABLE `social_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `testimonials` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `photo_path` varchar(255) DEFAULT NULL,
  `message` text NOT NULL,
  `project_type` varchar(255) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `testimonials`
--

LOCK TABLES `testimonials` WRITE;
/*!40000 ALTER TABLE `testimonials` DISABLE KEYS */;
INSERT INTO `testimonials` VALUES (1,'Luthvi Kandias','testimonials/rhNuCsnp3E0BZr7wMT4rnj6tZrqEghgxpdK9QtMz.png','asfaf','asafa',5,1,0,'2026-11-04 05:21:59','2026-11-04 05:21:59');
/*!40000 ALTER TABLE `testimonials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin ALL FURNITURE','admin@allfurniture.com',NULL,'$2y$12$Aei.g0xxefFY2JKy2TAgnes6WkSaiohlqqMQnkkUyjHR9Rrr2pKj6','admin',NULL,'2026-10-31 23:43:45','2026-11-23 21:21:53');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-24 17:13:51
