-- MySQL dump 10.13  Distrib 9.4.0, for macos15.4 (arm64)
--
-- Host: localhost    Database: bagisto
-- ------------------------------------------------------
-- Server version	9.4.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `address_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_address_id` int unsigned DEFAULT NULL,
  `customer_id` int unsigned DEFAULT NULL COMMENT 'null if guest checkout',
  `cart_id` int unsigned DEFAULT NULL COMMENT 'only for cart_addresses',
  `order_id` int unsigned DEFAULT NULL COMMENT 'only for order_addresses',
  `first_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postcode` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vat_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `default_address` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'only for customer_addresses',
  `use_for_shipping` tinyint(1) NOT NULL DEFAULT '0',
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `addresses_customer_id_foreign` (`customer_id`),
  KEY `addresses_cart_id_foreign` (`cart_id`),
  KEY `addresses_order_id_foreign` (`order_id`),
  KEY `addresses_parent_address_id_foreign` (`parent_address_id`),
  CONSTRAINT `addresses_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`id`) ON DELETE CASCADE,
  CONSTRAINT `addresses_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `addresses_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `addresses_parent_address_id_foreign` FOREIGN KEY (`parent_address_id`) REFERENCES `addresses` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admin_password_resets`
--

DROP TABLE IF EXISTS `admin_password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `admin_password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_password_resets`
--

LOCK TABLES `admin_password_resets` WRITE;
/*!40000 ALTER TABLE `admin_password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `admin_password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `api_token` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `role_id` int unsigned NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admins_email_unique` (`email`),
  UNIQUE KEY `admins_api_token_unique` (`api_token`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'Ejemplo','admin@example.com','$2y$10$PUM63Ym2txtDtBucfeXKKu00p3BdlAQPjCHzj9d9OmftFvCabfNtq','r0nhoxIi88cvUPceZLYRXc2h5jNSdJzM0VduNNllEy23cxALchiCLHVyigIb3WFcBaVIi4z9Ek2UIIeT',1,1,NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attribute_families`
--

DROP TABLE IF EXISTS `attribute_families`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attribute_families` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `is_user_defined` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attribute_families`
--

LOCK TABLES `attribute_families` WRITE;
/*!40000 ALTER TABLE `attribute_families` DISABLE KEYS */;
INSERT INTO `attribute_families` VALUES (1,'default','Predeterminado',0,1);
/*!40000 ALTER TABLE `attribute_families` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attribute_group_mappings`
--

DROP TABLE IF EXISTS `attribute_group_mappings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attribute_group_mappings` (
  `attribute_id` int unsigned NOT NULL,
  `attribute_group_id` int unsigned NOT NULL,
  `position` int DEFAULT NULL,
  PRIMARY KEY (`attribute_id`,`attribute_group_id`),
  KEY `attribute_group_mappings_attribute_group_id_foreign` (`attribute_group_id`),
  CONSTRAINT `attribute_group_mappings_attribute_group_id_foreign` FOREIGN KEY (`attribute_group_id`) REFERENCES `attribute_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `attribute_group_mappings_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attribute_group_mappings`
--

LOCK TABLES `attribute_group_mappings` WRITE;
/*!40000 ALTER TABLE `attribute_group_mappings` DISABLE KEYS */;
INSERT INTO `attribute_group_mappings` VALUES (1,1,1),(2,1,3),(3,1,4),(4,1,5),(5,6,1),(6,6,2),(7,6,3),(8,6,4),(9,2,1),(10,2,2),(11,4,1),(12,4,2),(13,4,3),(14,4,4),(15,4,5),(16,3,1),(17,3,2),(18,3,3),(19,5,1),(20,5,2),(21,5,3),(22,5,4),(23,1,6),(24,1,7),(25,1,8),(26,6,5),(27,1,2),(28,7,1);
/*!40000 ALTER TABLE `attribute_group_mappings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attribute_groups`
--

DROP TABLE IF EXISTS `attribute_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attribute_groups` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attribute_family_id` int unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `column` int NOT NULL DEFAULT '1',
  `position` int NOT NULL,
  `is_user_defined` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `attribute_groups_attribute_family_id_name_unique` (`attribute_family_id`,`name`),
  CONSTRAINT `attribute_groups_attribute_family_id_foreign` FOREIGN KEY (`attribute_family_id`) REFERENCES `attribute_families` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attribute_groups`
--

LOCK TABLES `attribute_groups` WRITE;
/*!40000 ALTER TABLE `attribute_groups` DISABLE KEYS */;
INSERT INTO `attribute_groups` VALUES (1,'general',1,'General',1,1,0),(2,'description',1,'Descripción',1,2,0),(3,'meta_description',1,'Meta Descripción',1,3,0),(4,'price',1,'Precio',2,1,0),(5,'shipping',1,'Envío',2,2,0),(6,'settings',1,'Configuraciones',2,3,0),(7,'inventories',1,'Inventarios',2,4,0);
/*!40000 ALTER TABLE `attribute_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attribute_option_translations`
--

DROP TABLE IF EXISTS `attribute_option_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attribute_option_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `attribute_option_id` int unsigned NOT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `attribute_option_translations_attribute_option_id_locale_unique` (`attribute_option_id`,`locale`),
  CONSTRAINT `attribute_option_translations_attribute_option_id_foreign` FOREIGN KEY (`attribute_option_id`) REFERENCES `attribute_options` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attribute_option_translations`
--

LOCK TABLES `attribute_option_translations` WRITE;
/*!40000 ALTER TABLE `attribute_option_translations` DISABLE KEYS */;
INSERT INTO `attribute_option_translations` VALUES (1,1,'es','Rojo'),(2,2,'es','Verde'),(3,3,'es','Amarillo'),(4,4,'es','Negro'),(5,5,'es','Blanco'),(6,6,'es','S'),(7,7,'es','M'),(8,8,'es','L'),(9,9,'es','XL');
/*!40000 ALTER TABLE `attribute_option_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attribute_options`
--

DROP TABLE IF EXISTS `attribute_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attribute_options` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `attribute_id` int unsigned NOT NULL,
  `admin_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int DEFAULT NULL,
  `swatch_value` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `attribute_options_attribute_id_foreign` (`attribute_id`),
  CONSTRAINT `attribute_options_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attribute_options`
--

LOCK TABLES `attribute_options` WRITE;
/*!40000 ALTER TABLE `attribute_options` DISABLE KEYS */;
INSERT INTO `attribute_options` VALUES (1,23,'Rojo',1,NULL),(2,23,'Verde',2,NULL),(3,23,'Amarillo',3,NULL),(4,23,'Negro',4,NULL),(5,23,'Blanco',5,NULL),(6,24,'S',1,NULL),(7,24,'M',2,NULL),(8,24,'L',3,NULL),(9,24,'XL',4,NULL);
/*!40000 ALTER TABLE `attribute_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attribute_translations`
--

DROP TABLE IF EXISTS `attribute_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attribute_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `attribute_id` int unsigned NOT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `attribute_translations_attribute_id_locale_unique` (`attribute_id`,`locale`),
  CONSTRAINT `attribute_translations_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attribute_translations`
--

LOCK TABLES `attribute_translations` WRITE;
/*!40000 ALTER TABLE `attribute_translations` DISABLE KEYS */;
INSERT INTO `attribute_translations` VALUES (1,1,'es','SKU'),(2,2,'es','Nombre'),(3,3,'es','Clave de URL'),(4,4,'es','Categoría de Impuestos'),(5,5,'es','Nuevo'),(6,6,'es','Destacado'),(7,7,'es','Visible Individualmente'),(8,8,'es','Estado'),(9,9,'es','Descripción Corta'),(10,10,'es','Descripción'),(11,11,'es','Precio'),(12,12,'es','Costo'),(13,13,'es','Precio Especial'),(14,14,'es','Precio Especial Desde'),(15,15,'es','Precio Especial Hasta'),(16,16,'es','Meta Título'),(17,17,'es','Meta Palabras Clave'),(18,18,'es','Meta Descripción'),(19,19,'es','Longitud'),(20,20,'es','Ancho'),(21,21,'es','Altura'),(22,22,'es','Peso'),(23,23,'es','Color'),(24,24,'es','Tamaño'),(25,25,'es','Marca'),(26,26,'es','Compra de Invitado'),(27,27,'es','Número de Producto'),(28,28,'es','Gestionar Stock');
/*!40000 ALTER TABLE `attribute_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attributes`
--

DROP TABLE IF EXISTS `attributes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attributes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `admin_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `swatch_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `validation` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `regex` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `position` int DEFAULT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT '0',
  `is_unique` tinyint(1) NOT NULL DEFAULT '0',
  `is_filterable` tinyint(1) NOT NULL DEFAULT '0',
  `is_comparable` tinyint(1) NOT NULL DEFAULT '0',
  `is_configurable` tinyint(1) NOT NULL DEFAULT '0',
  `is_user_defined` tinyint(1) NOT NULL DEFAULT '1',
  `is_visible_on_front` tinyint(1) NOT NULL DEFAULT '0',
  `value_per_locale` tinyint(1) NOT NULL DEFAULT '0',
  `value_per_channel` tinyint(1) NOT NULL DEFAULT '0',
  `default_value` int DEFAULT NULL,
  `enable_wysiwyg` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `attributes_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attributes`
--

LOCK TABLES `attributes` WRITE;
/*!40000 ALTER TABLE `attributes` DISABLE KEYS */;
INSERT INTO `attributes` VALUES (1,'sku','SKU','text',NULL,NULL,NULL,1,1,1,0,0,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(2,'name','Nombre','text',NULL,NULL,NULL,3,1,0,0,1,0,0,0,1,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(3,'url_key','Clave de URL','text',NULL,NULL,NULL,4,1,1,0,0,0,0,0,1,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(4,'tax_category_id','Categoría de Impuestos','select',NULL,NULL,NULL,5,0,0,0,0,0,0,0,0,1,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(5,'new','Nuevo','boolean',NULL,NULL,NULL,6,0,0,0,0,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(6,'featured','Destacado','boolean',NULL,NULL,NULL,7,0,0,0,0,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(7,'visible_individually','Visible Individualmente','boolean',NULL,NULL,NULL,9,1,0,0,0,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(8,'status','Estado','boolean',NULL,NULL,NULL,10,1,0,0,0,0,0,0,0,1,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(9,'short_description','Descripción Corta','textarea',NULL,NULL,NULL,11,1,0,0,0,0,0,0,1,0,NULL,1,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(10,'description','Descripción','textarea',NULL,NULL,NULL,12,1,0,0,1,0,0,0,1,0,NULL,1,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(11,'price','Precio','price',NULL,'decimal',NULL,13,1,0,1,1,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(12,'cost','Costo','price',NULL,'decimal',NULL,14,0,0,0,0,0,1,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(13,'special_price','Precio Especial','price',NULL,'decimal',NULL,15,0,0,0,0,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(14,'special_price_from','Precio Especial Desde','date',NULL,NULL,NULL,16,0,0,0,0,0,0,0,0,1,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(15,'special_price_to','Precio Especial Hasta','date',NULL,NULL,NULL,17,0,0,0,0,0,0,0,0,1,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(16,'meta_title','Meta Título','textarea',NULL,NULL,NULL,18,0,0,0,0,0,0,0,1,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(17,'meta_keywords','Meta Palabras Clave','textarea',NULL,NULL,NULL,20,0,0,0,0,0,0,0,1,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(18,'meta_description','Meta Descripción','textarea',NULL,NULL,NULL,21,0,0,0,0,0,1,0,1,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(19,'length','Longitud','text',NULL,'decimal',NULL,22,0,0,0,0,0,1,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(20,'width','Ancho','text',NULL,'decimal',NULL,23,0,0,0,0,0,1,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(21,'height','Altura','text',NULL,'decimal',NULL,24,0,0,0,0,0,1,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(22,'weight','Peso','text',NULL,'decimal',NULL,25,1,0,0,0,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(23,'color','Color','select',NULL,NULL,NULL,26,0,0,1,0,1,1,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(24,'size','Tamaño','select',NULL,NULL,NULL,27,0,0,1,0,1,1,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(25,'brand','Marca','select',NULL,NULL,NULL,28,0,0,1,0,0,1,1,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(26,'guest_checkout','Compra de Invitado','boolean',NULL,NULL,NULL,8,1,0,0,0,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(27,'product_number','Número de Producto','text',NULL,NULL,NULL,2,0,1,0,0,0,0,0,0,0,NULL,0,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(28,'manage_stock','Gestionar Stock','boolean',NULL,NULL,NULL,1,0,0,0,0,0,0,0,0,1,1,0,'2026-02-08 11:44:21','2026-02-08 11:44:21');
/*!40000 ALTER TABLE `attributes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `customer_email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_first_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_last_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coupon_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_gift` tinyint(1) NOT NULL DEFAULT '0',
  `items_count` int DEFAULT NULL,
  `items_qty` decimal(12,4) DEFAULT NULL,
  `exchange_rate` decimal(12,4) DEFAULT NULL,
  `global_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `base_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cart_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grand_total` decimal(12,4) DEFAULT '0.0000',
  `base_grand_total` decimal(12,4) DEFAULT '0.0000',
  `sub_total` decimal(12,4) DEFAULT '0.0000',
  `base_sub_total` decimal(12,4) DEFAULT '0.0000',
  `tax_total` decimal(12,4) DEFAULT '0.0000',
  `base_tax_total` decimal(12,4) DEFAULT '0.0000',
  `discount_amount` decimal(12,4) DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `shipping_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `shipping_amount_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_amount_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `sub_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_sub_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `checkout_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_guest` tinyint(1) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `applied_cart_rule_ids` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_id` int unsigned DEFAULT NULL,
  `channel_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_customer_id_foreign` (`customer_id`),
  KEY `cart_channel_id_foreign` (`channel_id`),
  CONSTRAINT `cart_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES (1,NULL,NULL,NULL,NULL,NULL,0,1,1.0000,NULL,'COP','COP','COP','COP',99.0000,99.0000,99.0000,99.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,99.0000,99.0000,NULL,1,1,NULL,NULL,1,'2026-02-11 07:04:16','2026-02-11 07:04:16'),(2,NULL,NULL,NULL,NULL,NULL,0,1,2.0000,NULL,'COP','COP','COP','COP',178.0000,178.0000,178.0000,178.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,178.0000,178.0000,NULL,1,1,NULL,NULL,1,'2026-02-20 05:53:20','2026-02-20 07:15:58'),(3,NULL,NULL,NULL,NULL,NULL,0,1,1.0000,NULL,'COP','COP','COP','COP',75000.0000,75000.0000,75000.0000,75000.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,75000.0000,75000.0000,NULL,1,1,NULL,NULL,1,'2026-03-04 12:33:05','2026-03-04 12:33:05');
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_item_inventories`
--

DROP TABLE IF EXISTS `cart_item_inventories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_item_inventories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `qty` int unsigned NOT NULL DEFAULT '0',
  `inventory_source_id` int unsigned DEFAULT NULL,
  `cart_item_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_item_inventories`
--

LOCK TABLES `cart_item_inventories` WRITE;
/*!40000 ALTER TABLE `cart_item_inventories` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_item_inventories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `quantity` int unsigned NOT NULL DEFAULT '0',
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coupon_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `weight` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total_weight` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total_weight` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `price` decimal(12,4) NOT NULL DEFAULT '1.0000',
  `base_price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `custom_price` decimal(12,4) DEFAULT NULL,
  `total` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `tax_percent` decimal(12,4) DEFAULT '0.0000',
  `tax_amount` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount` decimal(12,4) DEFAULT '0.0000',
  `discount_percent` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `discount_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `applied_tax_rate` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int unsigned DEFAULT NULL,
  `product_id` int unsigned NOT NULL,
  `cart_id` int unsigned NOT NULL,
  `tax_category_id` int unsigned DEFAULT NULL,
  `applied_cart_rule_ids` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_items_parent_id_foreign` (`parent_id`),
  KEY `cart_items_product_id_foreign` (`product_id`),
  KEY `cart_items_cart_id_foreign` (`cart_id`),
  KEY `cart_items_tax_category_id_foreign` (`tax_category_id`),
  CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_items_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `cart_items` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_items_tax_category_id_foreign` FOREIGN KEY (`tax_category_id`) REFERENCES `tax_categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
INSERT INTO `cart_items` VALUES (3,2,'APP-DB01-CAM-GOK-NEG-M-V1','simple','Camisa Giren  Negra – Drop DB01',NULL,0.5000,1.0000,1.0000,89.0000,89.0000,NULL,178.0000,178.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,89.0000,89.0000,178.0000,178.0000,NULL,NULL,14,2,NULL,NULL,'{\"quantity\": 2, \"is_buy_now\": \"0\", \"product_id\": \"14\"}','2026-02-20 07:07:47','2026-02-20 07:07:47'),(4,1,'DBZ-BEERUS-TSHIRT-002','simple','Camiseta Beerus Dragon Ball Super Power Anime',NULL,0.3000,0.3000,0.3000,75000.0000,75000.0000,NULL,75000.0000,75000.0000,0.0000,0.0000,0.0000,0.0000,0.0000,0.0000,75000.0000,75000.0000,75000.0000,75000.0000,NULL,NULL,18,3,NULL,NULL,'{\"quantity\": 1, \"product_id\": 18}','2026-03-04 12:33:05','2026-03-04 12:33:05');
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_payment`
--

DROP TABLE IF EXISTS `cart_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_payment` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `method` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cart_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_payment_cart_id_foreign` (`cart_id`),
  CONSTRAINT `cart_payment_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_payment`
--

LOCK TABLES `cart_payment` WRITE;
/*!40000 ALTER TABLE `cart_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_rule_channels`
--

DROP TABLE IF EXISTS `cart_rule_channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_rule_channels` (
  `cart_rule_id` int unsigned NOT NULL,
  `channel_id` int unsigned NOT NULL,
  PRIMARY KEY (`cart_rule_id`,`channel_id`),
  KEY `cart_rule_channels_channel_id_foreign` (`channel_id`),
  CONSTRAINT `cart_rule_channels_cart_rule_id_foreign` FOREIGN KEY (`cart_rule_id`) REFERENCES `cart_rules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_rule_channels_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_rule_channels`
--

LOCK TABLES `cart_rule_channels` WRITE;
/*!40000 ALTER TABLE `cart_rule_channels` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_rule_channels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_rule_coupon_usage`
--

DROP TABLE IF EXISTS `cart_rule_coupon_usage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_rule_coupon_usage` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `times_used` int NOT NULL DEFAULT '0',
  `cart_rule_coupon_id` int unsigned NOT NULL,
  `customer_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_rule_coupon_usage_cart_rule_coupon_id_foreign` (`cart_rule_coupon_id`),
  KEY `cart_rule_coupon_usage_customer_id_foreign` (`customer_id`),
  CONSTRAINT `cart_rule_coupon_usage_cart_rule_coupon_id_foreign` FOREIGN KEY (`cart_rule_coupon_id`) REFERENCES `cart_rule_coupons` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_rule_coupon_usage_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_rule_coupon_usage`
--

LOCK TABLES `cart_rule_coupon_usage` WRITE;
/*!40000 ALTER TABLE `cart_rule_coupon_usage` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_rule_coupon_usage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_rule_coupons`
--

DROP TABLE IF EXISTS `cart_rule_coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_rule_coupons` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `usage_limit` int unsigned NOT NULL DEFAULT '0',
  `usage_per_customer` int unsigned NOT NULL DEFAULT '0',
  `times_used` int unsigned NOT NULL DEFAULT '0',
  `type` int unsigned NOT NULL DEFAULT '0',
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `expired_at` date DEFAULT NULL,
  `cart_rule_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_rule_coupons_cart_rule_id_foreign` (`cart_rule_id`),
  CONSTRAINT `cart_rule_coupons_cart_rule_id_foreign` FOREIGN KEY (`cart_rule_id`) REFERENCES `cart_rules` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_rule_coupons`
--

LOCK TABLES `cart_rule_coupons` WRITE;
/*!40000 ALTER TABLE `cart_rule_coupons` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_rule_coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_rule_customer_groups`
--

DROP TABLE IF EXISTS `cart_rule_customer_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_rule_customer_groups` (
  `cart_rule_id` int unsigned NOT NULL,
  `customer_group_id` int unsigned NOT NULL,
  PRIMARY KEY (`cart_rule_id`,`customer_group_id`),
  KEY `cart_rule_customer_groups_customer_group_id_foreign` (`customer_group_id`),
  CONSTRAINT `cart_rule_customer_groups_cart_rule_id_foreign` FOREIGN KEY (`cart_rule_id`) REFERENCES `cart_rules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_rule_customer_groups_customer_group_id_foreign` FOREIGN KEY (`customer_group_id`) REFERENCES `customer_groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_rule_customer_groups`
--

LOCK TABLES `cart_rule_customer_groups` WRITE;
/*!40000 ALTER TABLE `cart_rule_customer_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_rule_customer_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_rule_customers`
--

DROP TABLE IF EXISTS `cart_rule_customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_rule_customers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `times_used` bigint unsigned NOT NULL DEFAULT '0',
  `customer_id` int unsigned NOT NULL,
  `cart_rule_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_rule_customers_cart_rule_id_foreign` (`cart_rule_id`),
  KEY `cart_rule_customers_customer_id_foreign` (`customer_id`),
  CONSTRAINT `cart_rule_customers_cart_rule_id_foreign` FOREIGN KEY (`cart_rule_id`) REFERENCES `cart_rules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_rule_customers_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_rule_customers`
--

LOCK TABLES `cart_rule_customers` WRITE;
/*!40000 ALTER TABLE `cart_rule_customers` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_rule_customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_rule_translations`
--

DROP TABLE IF EXISTS `cart_rule_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_rule_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` text COLLATE utf8mb4_unicode_ci,
  `cart_rule_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cart_rule_translations_cart_rule_id_locale_unique` (`cart_rule_id`,`locale`),
  CONSTRAINT `cart_rule_translations_cart_rule_id_foreign` FOREIGN KEY (`cart_rule_id`) REFERENCES `cart_rules` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_rule_translations`
--

LOCK TABLES `cart_rule_translations` WRITE;
/*!40000 ALTER TABLE `cart_rule_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_rule_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_rules`
--

DROP TABLE IF EXISTS `cart_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_rules` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `starts_from` datetime DEFAULT NULL,
  `ends_till` datetime DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `coupon_type` int NOT NULL DEFAULT '1',
  `use_auto_generation` tinyint(1) NOT NULL DEFAULT '0',
  `usage_per_customer` int NOT NULL DEFAULT '0',
  `uses_per_coupon` int NOT NULL DEFAULT '0',
  `times_used` int unsigned NOT NULL DEFAULT '0',
  `condition_type` tinyint(1) NOT NULL DEFAULT '1',
  `conditions` json DEFAULT NULL,
  `end_other_rules` tinyint(1) NOT NULL DEFAULT '0',
  `uses_attribute_conditions` tinyint(1) NOT NULL DEFAULT '0',
  `action_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `discount_quantity` int NOT NULL DEFAULT '1',
  `discount_step` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `apply_to_shipping` tinyint(1) NOT NULL DEFAULT '0',
  `free_shipping` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_rules`
--

LOCK TABLES `cart_rules` WRITE;
/*!40000 ALTER TABLE `cart_rules` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_rules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_shipping_rates`
--

DROP TABLE IF EXISTS `cart_shipping_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_shipping_rates` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `carrier` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `carrier_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method_description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double DEFAULT '0',
  `base_price` double DEFAULT '0',
  `discount_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `tax_percent` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `tax_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_tax_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `applied_tax_rate` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_calculate_tax` tinyint(1) NOT NULL DEFAULT '1',
  `cart_address_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `cart_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_shipping_rates_cart_id_foreign` (`cart_id`),
  CONSTRAINT `cart_shipping_rates_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_shipping_rates`
--

LOCK TABLES `cart_shipping_rates` WRITE;
/*!40000 ALTER TABLE `cart_shipping_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_shipping_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalog_rule_channels`
--

DROP TABLE IF EXISTS `catalog_rule_channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalog_rule_channels` (
  `catalog_rule_id` int unsigned NOT NULL,
  `channel_id` int unsigned NOT NULL,
  PRIMARY KEY (`catalog_rule_id`,`channel_id`),
  KEY `catalog_rule_channels_channel_id_foreign` (`channel_id`),
  CONSTRAINT `catalog_rule_channels_catalog_rule_id_foreign` FOREIGN KEY (`catalog_rule_id`) REFERENCES `catalog_rules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catalog_rule_channels_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalog_rule_channels`
--

LOCK TABLES `catalog_rule_channels` WRITE;
/*!40000 ALTER TABLE `catalog_rule_channels` DISABLE KEYS */;
/*!40000 ALTER TABLE `catalog_rule_channels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalog_rule_customer_groups`
--

DROP TABLE IF EXISTS `catalog_rule_customer_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalog_rule_customer_groups` (
  `catalog_rule_id` int unsigned NOT NULL,
  `customer_group_id` int unsigned NOT NULL,
  PRIMARY KEY (`catalog_rule_id`,`customer_group_id`),
  KEY `catalog_rule_customer_groups_customer_group_id_foreign` (`customer_group_id`),
  CONSTRAINT `catalog_rule_customer_groups_catalog_rule_id_foreign` FOREIGN KEY (`catalog_rule_id`) REFERENCES `catalog_rules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catalog_rule_customer_groups_customer_group_id_foreign` FOREIGN KEY (`customer_group_id`) REFERENCES `customer_groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalog_rule_customer_groups`
--

LOCK TABLES `catalog_rule_customer_groups` WRITE;
/*!40000 ALTER TABLE `catalog_rule_customer_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `catalog_rule_customer_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalog_rule_product_prices`
--

DROP TABLE IF EXISTS `catalog_rule_product_prices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalog_rule_product_prices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `rule_date` date NOT NULL,
  `starts_from` datetime DEFAULT NULL,
  `ends_till` datetime DEFAULT NULL,
  `product_id` int unsigned NOT NULL,
  `customer_group_id` int unsigned NOT NULL,
  `catalog_rule_id` int unsigned NOT NULL,
  `channel_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `catalog_rule_product_prices_product_id_foreign` (`product_id`),
  KEY `catalog_rule_product_prices_customer_group_id_foreign` (`customer_group_id`),
  KEY `catalog_rule_product_prices_catalog_rule_id_foreign` (`catalog_rule_id`),
  KEY `catalog_rule_product_prices_channel_id_foreign` (`channel_id`),
  CONSTRAINT `catalog_rule_product_prices_catalog_rule_id_foreign` FOREIGN KEY (`catalog_rule_id`) REFERENCES `catalog_rules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catalog_rule_product_prices_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catalog_rule_product_prices_customer_group_id_foreign` FOREIGN KEY (`customer_group_id`) REFERENCES `customer_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catalog_rule_product_prices_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalog_rule_product_prices`
--

LOCK TABLES `catalog_rule_product_prices` WRITE;
/*!40000 ALTER TABLE `catalog_rule_product_prices` DISABLE KEYS */;
/*!40000 ALTER TABLE `catalog_rule_product_prices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalog_rule_products`
--

DROP TABLE IF EXISTS `catalog_rule_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalog_rule_products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `starts_from` datetime DEFAULT NULL,
  `ends_till` datetime DEFAULT NULL,
  `end_other_rules` tinyint(1) NOT NULL DEFAULT '0',
  `action_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `product_id` int unsigned NOT NULL,
  `customer_group_id` int unsigned NOT NULL,
  `catalog_rule_id` int unsigned NOT NULL,
  `channel_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `catalog_rule_products_product_id_foreign` (`product_id`),
  KEY `catalog_rule_products_customer_group_id_foreign` (`customer_group_id`),
  KEY `catalog_rule_products_catalog_rule_id_foreign` (`catalog_rule_id`),
  KEY `catalog_rule_products_channel_id_foreign` (`channel_id`),
  CONSTRAINT `catalog_rule_products_catalog_rule_id_foreign` FOREIGN KEY (`catalog_rule_id`) REFERENCES `catalog_rules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catalog_rule_products_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catalog_rule_products_customer_group_id_foreign` FOREIGN KEY (`customer_group_id`) REFERENCES `customer_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `catalog_rule_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalog_rule_products`
--

LOCK TABLES `catalog_rule_products` WRITE;
/*!40000 ALTER TABLE `catalog_rule_products` DISABLE KEYS */;
/*!40000 ALTER TABLE `catalog_rule_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalog_rules`
--

DROP TABLE IF EXISTS `catalog_rules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalog_rules` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `starts_from` date DEFAULT NULL,
  `ends_till` date DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `condition_type` tinyint(1) NOT NULL DEFAULT '1',
  `conditions` json DEFAULT NULL,
  `end_other_rules` tinyint(1) NOT NULL DEFAULT '0',
  `action_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalog_rules`
--

LOCK TABLES `catalog_rules` WRITE;
/*!40000 ALTER TABLE `catalog_rules` DISABLE KEYS */;
/*!40000 ALTER TABLE `catalog_rules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `position` int NOT NULL DEFAULT '0',
  `logo_path` text COLLATE utf8mb4_unicode_ci,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `display_mode` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'products_and_description',
  `_lft` int unsigned NOT NULL DEFAULT '0',
  `_rgt` int unsigned NOT NULL DEFAULT '0',
  `parent_id` int unsigned DEFAULT NULL,
  `additional` json DEFAULT NULL,
  `banner_path` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `categories__lft__rgt_parent_id_index` (`_lft`,`_rgt`,`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,1,NULL,1,'products_and_description',1,14,NULL,NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category_filterable_attributes`
--

DROP TABLE IF EXISTS `category_filterable_attributes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category_filterable_attributes` (
  `category_id` int unsigned NOT NULL,
  `attribute_id` int unsigned NOT NULL,
  KEY `category_filterable_attributes_category_id_foreign` (`category_id`),
  KEY `category_filterable_attributes_attribute_id_foreign` (`attribute_id`),
  CONSTRAINT `category_filterable_attributes_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `category_filterable_attributes_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category_filterable_attributes`
--

LOCK TABLES `category_filterable_attributes` WRITE;
/*!40000 ALTER TABLE `category_filterable_attributes` DISABLE KEYS */;
/*!40000 ALTER TABLE `category_filterable_attributes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category_translations`
--

DROP TABLE IF EXISTS `category_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_path` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `meta_title` text COLLATE utf8mb4_unicode_ci,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text COLLATE utf8mb4_unicode_ci,
  `locale_id` int unsigned DEFAULT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `category_translations_category_id_slug_locale_unique` (`category_id`,`slug`,`locale`),
  KEY `category_translations_locale_id_foreign` (`locale_id`),
  CONSTRAINT `category_translations_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `category_translations_locale_id_foreign` FOREIGN KEY (`locale_id`) REFERENCES `locales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category_translations`
--

LOCK TABLES `category_translations` WRITE;
/*!40000 ALTER TABLE `category_translations` DISABLE KEYS */;
INSERT INTO `category_translations` VALUES (1,1,'Raíz','root','','Descripción de la Categoría Raíz','','','',NULL,'es');
/*!40000 ALTER TABLE `category_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `channel_currencies`
--

DROP TABLE IF EXISTS `channel_currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `channel_currencies` (
  `channel_id` int unsigned NOT NULL,
  `currency_id` int unsigned NOT NULL,
  PRIMARY KEY (`channel_id`,`currency_id`),
  KEY `channel_currencies_currency_id_foreign` (`currency_id`),
  CONSTRAINT `channel_currencies_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `channel_currencies_currency_id_foreign` FOREIGN KEY (`currency_id`) REFERENCES `currencies` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `channel_currencies`
--

LOCK TABLES `channel_currencies` WRITE;
/*!40000 ALTER TABLE `channel_currencies` DISABLE KEYS */;
INSERT INTO `channel_currencies` VALUES (1,1);
/*!40000 ALTER TABLE `channel_currencies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `channel_inventory_sources`
--

DROP TABLE IF EXISTS `channel_inventory_sources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `channel_inventory_sources` (
  `channel_id` int unsigned NOT NULL,
  `inventory_source_id` int unsigned NOT NULL,
  UNIQUE KEY `channel_inventory_sources_channel_id_inventory_source_id_unique` (`channel_id`,`inventory_source_id`),
  KEY `channel_inventory_sources_inventory_source_id_foreign` (`inventory_source_id`),
  CONSTRAINT `channel_inventory_sources_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `channel_inventory_sources_inventory_source_id_foreign` FOREIGN KEY (`inventory_source_id`) REFERENCES `inventory_sources` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `channel_inventory_sources`
--

LOCK TABLES `channel_inventory_sources` WRITE;
/*!40000 ALTER TABLE `channel_inventory_sources` DISABLE KEYS */;
INSERT INTO `channel_inventory_sources` VALUES (1,1);
/*!40000 ALTER TABLE `channel_inventory_sources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `channel_locales`
--

DROP TABLE IF EXISTS `channel_locales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `channel_locales` (
  `channel_id` int unsigned NOT NULL,
  `locale_id` int unsigned NOT NULL,
  PRIMARY KEY (`channel_id`,`locale_id`),
  KEY `channel_locales_locale_id_foreign` (`locale_id`),
  CONSTRAINT `channel_locales_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `channel_locales_locale_id_foreign` FOREIGN KEY (`locale_id`) REFERENCES `locales` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `channel_locales`
--

LOCK TABLES `channel_locales` WRITE;
/*!40000 ALTER TABLE `channel_locales` DISABLE KEYS */;
INSERT INTO `channel_locales` VALUES (1,1);
/*!40000 ALTER TABLE `channel_locales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `channel_translations`
--

DROP TABLE IF EXISTS `channel_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `channel_translations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `channel_id` int unsigned NOT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `maintenance_mode_text` text COLLATE utf8mb4_unicode_ci,
  `home_seo` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `channel_translations_channel_id_locale_unique` (`channel_id`,`locale`),
  KEY `channel_translations_locale_index` (`locale`),
  CONSTRAINT `channel_translations_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `channel_translations`
--

LOCK TABLES `channel_translations` WRITE;
/*!40000 ALTER TABLE `channel_translations` DISABLE KEYS */;
INSERT INTO `channel_translations` VALUES (1,1,'es','Predeterminado',NULL,'','{\"meta_title\": \"Tienda de Demostración\", \"meta_keywords\": \"Palabras Clave de Meta de la Tienda de Demostración\", \"meta_description\": \"Descripción de Meta de la Tienda de Demostración\"}',NULL,'2026-02-09 14:20:14');
/*!40000 ALTER TABLE `channel_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `channels`
--

DROP TABLE IF EXISTS `channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `channels` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `timezone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `theme` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hostname` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `favicon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `home_seo` json DEFAULT NULL,
  `is_maintenance_on` tinyint(1) NOT NULL DEFAULT '0',
  `allowed_ips` text COLLATE utf8mb4_unicode_ci,
  `root_category_id` int unsigned DEFAULT NULL,
  `default_locale_id` int unsigned NOT NULL,
  `base_currency_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `channels_root_category_id_foreign` (`root_category_id`),
  KEY `channels_default_locale_id_foreign` (`default_locale_id`),
  KEY `channels_base_currency_id_foreign` (`base_currency_id`),
  CONSTRAINT `channels_base_currency_id_foreign` FOREIGN KEY (`base_currency_id`) REFERENCES `currencies` (`id`),
  CONSTRAINT `channels_default_locale_id_foreign` FOREIGN KEY (`default_locale_id`) REFERENCES `locales` (`id`),
  CONSTRAINT `channels_root_category_id_foreign` FOREIGN KEY (`root_category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `channels`
--

LOCK TABLES `channels` WRITE;
/*!40000 ALTER TABLE `channels` DISABLE KEYS */;
INSERT INTO `channels` VALUES (1,'default',NULL,'default','http://localhost',NULL,NULL,NULL,0,'',1,1,1,'2026-02-08 11:44:21','2026-02-09 14:20:14');
/*!40000 ALTER TABLE `channels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_page_channels`
--

DROP TABLE IF EXISTS `cms_page_channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_page_channels` (
  `cms_page_id` int unsigned NOT NULL,
  `channel_id` int unsigned NOT NULL,
  UNIQUE KEY `cms_page_channels_cms_page_id_channel_id_unique` (`cms_page_id`,`channel_id`),
  KEY `cms_page_channels_channel_id_foreign` (`channel_id`),
  CONSTRAINT `cms_page_channels_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cms_page_channels_cms_page_id_foreign` FOREIGN KEY (`cms_page_id`) REFERENCES `cms_pages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_page_channels`
--

LOCK TABLES `cms_page_channels` WRITE;
/*!40000 ALTER TABLE `cms_page_channels` DISABLE KEYS */;
/*!40000 ALTER TABLE `cms_page_channels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_page_translations`
--

DROP TABLE IF EXISTS `cms_page_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_page_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `page_title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url_key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `html_content` longtext COLLATE utf8mb4_unicode_ci,
  `meta_title` text COLLATE utf8mb4_unicode_ci,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text COLLATE utf8mb4_unicode_ci,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cms_page_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cms_page_translations_cms_page_id_url_key_locale_unique` (`cms_page_id`,`url_key`,`locale`),
  CONSTRAINT `cms_page_translations_cms_page_id_foreign` FOREIGN KEY (`cms_page_id`) REFERENCES `cms_pages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_page_translations`
--

LOCK TABLES `cms_page_translations` WRITE;
/*!40000 ALTER TABLE `cms_page_translations` DISABLE KEYS */;
INSERT INTO `cms_page_translations` VALUES (1,'Acerca de Nosotros','about-us','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Acerca de Nosotros</div></div>','about us','','aboutus','es',1),(2,'Política de Retorno','return-policy','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Política de Retorno</div></div>','return policy','','return, policy','es',2),(3,'Política de Devolución','refund-policy','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Política de Devolución</div></div>','Refund policy','','refund, policy','es',3),(4,'Términos y Condiciones','terms-conditions','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Términos y Condiciones</div></div>','Terms & Conditions','','term, conditions','es',4),(5,'Términos de Uso','terms-of-use','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Términos de Uso</div></div>','Terms of use','','term, use','es',5),(6,'Servicio al Cliente','customer-service','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Servicio al Cliente</div></div>','Customer Service','','customer, service','es',7),(7,'Novedades','whats-new','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Novedades</div></div>','What\'s New','','new','es',8),(8,'Política de Pago','payment-policy','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Política de Pago</div></div>','Payment Policy','','payment, policy','es',9),(9,'Política de Envío','shipping-policy','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Política de Envío</div></div>','Shipping Policy','','shipping, policy','es',10),(10,'Política de Privacidad','privacy-policy','<div class=\"static-container\"><div class=\"mb-5\">Contenido de la Página Política de Privacidad</div></div>','Privacy Policy','','privacy, policy','es',11);
/*!40000 ALTER TABLE `cms_page_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cms_pages`
--

DROP TABLE IF EXISTS `cms_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cms_pages` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `layout` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cms_pages`
--

LOCK TABLES `cms_pages` WRITE;
/*!40000 ALTER TABLE `cms_pages` DISABLE KEYS */;
INSERT INTO `cms_pages` VALUES (1,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(2,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(3,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(4,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(5,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(6,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(7,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(8,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(9,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(10,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(11,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21');
/*!40000 ALTER TABLE `cms_pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compare_items`
--

DROP TABLE IF EXISTS `compare_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compare_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `customer_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `compare_items_product_id_foreign` (`product_id`),
  KEY `compare_items_customer_id_foreign` (`customer_id`),
  CONSTRAINT `compare_items_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `compare_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compare_items`
--

LOCK TABLES `compare_items` WRITE;
/*!40000 ALTER TABLE `compare_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `compare_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `core_config`
--

DROP TABLE IF EXISTS `core_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `core_config` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `channel_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `locale_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `core_config`
--

LOCK TABLES `core_config` WRITE;
/*!40000 ALTER TABLE `core_config` DISABLE KEYS */;
INSERT INTO `core_config` VALUES (1,'sales.checkout.shopping_cart.allow_guest_checkout','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(2,'emails.general.notifications.emails.general.notifications.verification','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(3,'emails.general.notifications.emails.general.notifications.registration','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(4,'emails.general.notifications.emails.general.notifications.customer','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(5,'emails.general.notifications.emails.general.notifications.new_order','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(6,'emails.general.notifications.emails.general.notifications.new_admin','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(7,'emails.general.notifications.emails.general.notifications.new_invoice','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(8,'emails.general.notifications.emails.general.notifications.new_refund','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(9,'emails.general.notifications.emails.general.notifications.new_shipment','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(10,'emails.general.notifications.emails.general.notifications.new_inventory_source','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(11,'emails.general.notifications.emails.general.notifications.cancel_order','1',NULL,NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(12,'customer.settings.social_login.enable_facebook','1','default',NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(13,'customer.settings.social_login.enable_twitter','1','default',NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(14,'customer.settings.social_login.enable_google','1','default',NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(15,'customer.settings.social_login.enable_linkedin','1','default',NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(16,'customer.settings.social_login.enable_github','1','default',NULL,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(21,'customer.settings.wishlist.wishlist_option','1',NULL,NULL,'2026-02-20 06:16:07','2026-02-20 06:16:07'),(22,'customer.settings.login_options.redirected_to_page','home',NULL,NULL,'2026-02-20 06:16:07','2026-02-20 06:16:07'),(23,'customer.settings.create_new_account_options.default_group','guest',NULL,NULL,'2026-02-20 06:16:07','2026-02-20 06:16:07'),(24,'customer.settings.create_new_account_options.news_letter','1',NULL,NULL,'2026-02-20 06:16:07','2026-02-20 06:16:07'),(25,'customer.settings.newsletter.subscription','1',NULL,NULL,'2026-02-20 06:16:07','2026-02-20 06:16:07'),(26,'customer.settings.email.verification','0',NULL,NULL,'2026-02-20 06:16:07','2026-02-20 06:16:07'),(27,'customer.settings.social_login.enable_linkedin-openid','0','default',NULL,'2026-02-20 06:16:07','2026-02-20 06:16:07'),(28,'general.design.admin_logo.logo_image','configuration/xSOhhq0i4ImgTdY3mKZS1BV4T98EDk5gsY02xhsn.png',NULL,NULL,'2026-02-24 13:11:42','2026-02-24 13:11:42');
/*!40000 ALTER TABLE `core_config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=256 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
INSERT INTO `countries` VALUES (1,'AF','Afghanistan'),(2,'AX','Åland Islands'),(3,'AL','Albania'),(4,'DZ','Algeria'),(5,'AS','American Samoa'),(6,'AD','Andorra'),(7,'AO','Angola'),(8,'AI','Anguilla'),(9,'AQ','Antarctica'),(10,'AG','Antigua & Barbuda'),(11,'AR','Argentina'),(12,'AM','Armenia'),(13,'AW','Aruba'),(14,'AC','Ascension Island'),(15,'AU','Australia'),(16,'AT','Austria'),(17,'AZ','Azerbaijan'),(18,'BS','Bahamas'),(19,'BH','Bahrain'),(20,'BD','Bangladesh'),(21,'BB','Barbados'),(22,'BY','Belarus'),(23,'BE','Belgium'),(24,'BZ','Belize'),(25,'BJ','Benin'),(26,'BM','Bermuda'),(27,'BT','Bhutan'),(28,'BO','Bolivia'),(29,'BA','Bosnia & Herzegovina'),(30,'BW','Botswana'),(31,'BR','Brazil'),(32,'IO','British Indian Ocean Territory'),(33,'VG','British Virgin Islands'),(34,'BN','Brunei'),(35,'BG','Bulgaria'),(36,'BF','Burkina Faso'),(37,'BI','Burundi'),(38,'KH','Cambodia'),(39,'CM','Cameroon'),(40,'CA','Canada'),(41,'IC','Canary Islands'),(42,'CV','Cape Verde'),(43,'BQ','Caribbean Netherlands'),(44,'KY','Cayman Islands'),(45,'CF','Central African Republic'),(46,'EA','Ceuta & Melilla'),(47,'TD','Chad'),(48,'CL','Chile'),(49,'CN','China'),(50,'CX','Christmas Island'),(51,'CC','Cocos (Keeling) Islands'),(52,'CO','Colombia'),(53,'KM','Comoros'),(54,'CG','Congo - Brazzaville'),(55,'CD','Congo - Kinshasa'),(56,'CK','Cook Islands'),(57,'CR','Costa Rica'),(58,'CI','Côte d’Ivoire'),(59,'HR','Croatia'),(60,'CU','Cuba'),(61,'CW','Curaçao'),(62,'CY','Cyprus'),(63,'CZ','Czechia'),(64,'DK','Denmark'),(65,'DG','Diego Garcia'),(66,'DJ','Djibouti'),(67,'DM','Dominica'),(68,'DO','Dominican Republic'),(69,'EC','Ecuador'),(70,'EG','Egypt'),(71,'SV','El Salvador'),(72,'GQ','Equatorial Guinea'),(73,'ER','Eritrea'),(74,'EE','Estonia'),(75,'ET','Ethiopia'),(76,'EZ','Eurozone'),(77,'FK','Falkland Islands'),(78,'FO','Faroe Islands'),(79,'FJ','Fiji'),(80,'FI','Finland'),(81,'FR','France'),(82,'GF','French Guiana'),(83,'PF','French Polynesia'),(84,'TF','French Southern Territories'),(85,'GA','Gabon'),(86,'GM','Gambia'),(87,'GE','Georgia'),(88,'DE','Germany'),(89,'GH','Ghana'),(90,'GI','Gibraltar'),(91,'GR','Greece'),(92,'GL','Greenland'),(93,'GD','Grenada'),(94,'GP','Guadeloupe'),(95,'GU','Guam'),(96,'GT','Guatemala'),(97,'GG','Guernsey'),(98,'GN','Guinea'),(99,'GW','Guinea-Bissau'),(100,'GY','Guyana'),(101,'HT','Haiti'),(102,'HN','Honduras'),(103,'HK','Hong Kong SAR China'),(104,'HU','Hungary'),(105,'IS','Iceland'),(106,'IN','India'),(107,'ID','Indonesia'),(108,'IR','Iran'),(109,'IQ','Iraq'),(110,'IE','Ireland'),(111,'IM','Isle of Man'),(112,'IL','Israel'),(113,'IT','Italy'),(114,'JM','Jamaica'),(115,'JP','Japan'),(116,'JE','Jersey'),(117,'JO','Jordan'),(118,'KZ','Kazakhstan'),(119,'KE','Kenya'),(120,'KI','Kiribati'),(121,'XK','Kosovo'),(122,'KW','Kuwait'),(123,'KG','Kyrgyzstan'),(124,'LA','Laos'),(125,'LV','Latvia'),(126,'LB','Lebanon'),(127,'LS','Lesotho'),(128,'LR','Liberia'),(129,'LY','Libya'),(130,'LI','Liechtenstein'),(131,'LT','Lithuania'),(132,'LU','Luxembourg'),(133,'MO','Macau SAR China'),(134,'MK','Macedonia'),(135,'MG','Madagascar'),(136,'MW','Malawi'),(137,'MY','Malaysia'),(138,'MV','Maldives'),(139,'ML','Mali'),(140,'MT','Malta'),(141,'MH','Marshall Islands'),(142,'MQ','Martinique'),(143,'MR','Mauritania'),(144,'MU','Mauritius'),(145,'YT','Mayotte'),(146,'MX','Mexico'),(147,'FM','Micronesia'),(148,'MD','Moldova'),(149,'MC','Monaco'),(150,'MN','Mongolia'),(151,'ME','Montenegro'),(152,'MS','Montserrat'),(153,'MA','Morocco'),(154,'MZ','Mozambique'),(155,'MM','Myanmar (Burma)'),(156,'NA','Namibia'),(157,'NR','Nauru'),(158,'NP','Nepal'),(159,'NL','Netherlands'),(160,'NC','New Caledonia'),(161,'NZ','New Zealand'),(162,'NI','Nicaragua'),(163,'NE','Niger'),(164,'NG','Nigeria'),(165,'NU','Niue'),(166,'NF','Norfolk Island'),(167,'KP','North Korea'),(168,'MP','Northern Mariana Islands'),(169,'NO','Norway'),(170,'OM','Oman'),(171,'PK','Pakistan'),(172,'PW','Palau'),(173,'PS','Palestinian Territories'),(174,'PA','Panama'),(175,'PG','Papua New Guinea'),(176,'PY','Paraguay'),(177,'PE','Peru'),(178,'PH','Philippines'),(179,'PN','Pitcairn Islands'),(180,'PL','Poland'),(181,'PT','Portugal'),(182,'PR','Puerto Rico'),(183,'QA','Qatar'),(184,'RE','Réunion'),(185,'RO','Romania'),(186,'RU','Russia'),(187,'RW','Rwanda'),(188,'WS','Samoa'),(189,'SM','San Marino'),(190,'ST','São Tomé & Príncipe'),(191,'SA','Saudi Arabia'),(192,'SN','Senegal'),(193,'RS','Serbia'),(194,'SC','Seychelles'),(195,'SL','Sierra Leone'),(196,'SG','Singapore'),(197,'SX','Sint Maarten'),(198,'SK','Slovakia'),(199,'SI','Slovenia'),(200,'SB','Solomon Islands'),(201,'SO','Somalia'),(202,'ZA','South Africa'),(203,'GS','South Georgia & South Sandwich Islands'),(204,'KR','South Korea'),(205,'SS','South Sudan'),(206,'ES','Spain'),(207,'LK','Sri Lanka'),(208,'BL','St. Barthélemy'),(209,'SH','St. Helena'),(210,'KN','St. Kitts & Nevis'),(211,'LC','St. Lucia'),(212,'MF','St. Martin'),(213,'PM','St. Pierre & Miquelon'),(214,'VC','St. Vincent & Grenadines'),(215,'SD','Sudan'),(216,'SR','Suriname'),(217,'SJ','Svalbard & Jan Mayen'),(218,'SZ','Swaziland'),(219,'SE','Sweden'),(220,'CH','Switzerland'),(221,'SY','Syria'),(222,'TW','Taiwan'),(223,'TJ','Tajikistan'),(224,'TZ','Tanzania'),(225,'TH','Thailand'),(226,'TL','Timor-Leste'),(227,'TG','Togo'),(228,'TK','Tokelau'),(229,'TO','Tonga'),(230,'TT','Trinidad & Tobago'),(231,'TA','Tristan da Cunha'),(232,'TN','Tunisia'),(233,'TR','Turkey'),(234,'TM','Turkmenistan'),(235,'TC','Turks & Caicos Islands'),(236,'TV','Tuvalu'),(237,'UM','U.S. Outlying Islands'),(238,'VI','U.S. Virgin Islands'),(239,'UG','Uganda'),(240,'UA','Ukraine'),(241,'AE','United Arab Emirates'),(242,'GB','United Kingdom'),(243,'UN','United Nations'),(244,'US','United States'),(245,'UY','Uruguay'),(246,'UZ','Uzbekistan'),(247,'VU','Vanuatu'),(248,'VA','Vatican City'),(249,'VE','Venezuela'),(250,'VN','Vietnam'),(251,'WF','Wallis & Futuna'),(252,'EH','Western Sahara'),(253,'YE','Yemen'),(254,'ZM','Zambia'),(255,'ZW','Zimbabwe');
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `country_state_translations`
--

DROP TABLE IF EXISTS `country_state_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `country_state_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `country_state_id` int unsigned NOT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `default_name` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `country_state_translations_country_state_id_foreign` (`country_state_id`),
  CONSTRAINT `country_state_translations_country_state_id_foreign` FOREIGN KEY (`country_state_id`) REFERENCES `country_states` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `country_state_translations`
--

LOCK TABLES `country_state_translations` WRITE;
/*!40000 ALTER TABLE `country_state_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `country_state_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `country_states`
--

DROP TABLE IF EXISTS `country_states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `country_states` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `country_id` int unsigned DEFAULT NULL,
  `country_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `default_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `country_states_country_id_foreign` (`country_id`),
  CONSTRAINT `country_states_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=587 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `country_states`
--

LOCK TABLES `country_states` WRITE;
/*!40000 ALTER TABLE `country_states` DISABLE KEYS */;
INSERT INTO `country_states` VALUES (1,244,'US','AL','Alabama'),(2,244,'US','AK','Alaska'),(3,244,'US','AS','American Samoa'),(4,244,'US','AZ','Arizona'),(5,244,'US','AR','Arkansas'),(6,244,'US','AE','Armed Forces Africa'),(7,244,'US','AA','Armed Forces Americas'),(8,244,'US','AE','Armed Forces Canada'),(9,244,'US','AE','Armed Forces Europe'),(10,244,'US','AE','Armed Forces Middle East'),(11,244,'US','AP','Armed Forces Pacific'),(12,244,'US','CA','California'),(13,244,'US','CO','Colorado'),(14,244,'US','CT','Connecticut'),(15,244,'US','DE','Delaware'),(16,244,'US','DC','District of Columbia'),(17,244,'US','FM','Federated States Of Micronesia'),(18,244,'US','FL','Florida'),(19,244,'US','GA','Georgia'),(20,244,'US','GU','Guam'),(21,244,'US','HI','Hawaii'),(22,244,'US','ID','Idaho'),(23,244,'US','IL','Illinois'),(24,244,'US','IN','Indiana'),(25,244,'US','IA','Iowa'),(26,244,'US','KS','Kansas'),(27,244,'US','KY','Kentucky'),(28,244,'US','LA','Louisiana'),(29,244,'US','ME','Maine'),(30,244,'US','MH','Marshall Islands'),(31,244,'US','MD','Maryland'),(32,244,'US','MA','Massachusetts'),(33,244,'US','MI','Michigan'),(34,244,'US','MN','Minnesota'),(35,244,'US','MS','Mississippi'),(36,244,'US','MO','Missouri'),(37,244,'US','MT','Montana'),(38,244,'US','NE','Nebraska'),(39,244,'US','NV','Nevada'),(40,244,'US','NH','New Hampshire'),(41,244,'US','NJ','New Jersey'),(42,244,'US','NM','New Mexico'),(43,244,'US','NY','New York'),(44,244,'US','NC','North Carolina'),(45,244,'US','ND','North Dakota'),(46,244,'US','MP','Northern Mariana Islands'),(47,244,'US','OH','Ohio'),(48,244,'US','OK','Oklahoma'),(49,244,'US','OR','Oregon'),(50,244,'US','PW','Palau'),(51,244,'US','PA','Pennsylvania'),(52,244,'US','PR','Puerto Rico'),(53,244,'US','RI','Rhode Island'),(54,244,'US','SC','South Carolina'),(55,244,'US','SD','South Dakota'),(56,244,'US','TN','Tennessee'),(57,244,'US','TX','Texas'),(58,244,'US','UT','Utah'),(59,244,'US','VT','Vermont'),(60,244,'US','VI','Virgin Islands'),(61,244,'US','VA','Virginia'),(62,244,'US','WA','Washington'),(63,244,'US','WV','West Virginia'),(64,244,'US','WI','Wisconsin'),(65,244,'US','WY','Wyoming'),(66,40,'CA','AB','Alberta'),(67,40,'CA','BC','British Columbia'),(68,40,'CA','MB','Manitoba'),(69,40,'CA','NL','Newfoundland and Labrador'),(70,40,'CA','NB','New Brunswick'),(71,40,'CA','NS','Nova Scotia'),(72,40,'CA','NT','Northwest Territories'),(73,40,'CA','NU','Nunavut'),(74,40,'CA','ON','Ontario'),(75,40,'CA','PE','Prince Edward Island'),(76,40,'CA','QC','Quebec'),(77,40,'CA','SK','Saskatchewan'),(78,40,'CA','YT','Yukon Territory'),(79,88,'DE','NDS','Niedersachsen'),(80,88,'DE','BAW','Baden-Württemberg'),(81,88,'DE','BAY','Bayern'),(82,88,'DE','BER','Berlin'),(83,88,'DE','BRG','Brandenburg'),(84,88,'DE','BRE','Bremen'),(85,88,'DE','HAM','Hamburg'),(86,88,'DE','HES','Hessen'),(87,88,'DE','MEC','Mecklenburg-Vorpommern'),(88,88,'DE','NRW','Nordrhein-Westfalen'),(89,88,'DE','RHE','Rheinland-Pfalz'),(90,88,'DE','SAR','Saarland'),(91,88,'DE','SAS','Sachsen'),(92,88,'DE','SAC','Sachsen-Anhalt'),(93,88,'DE','SCN','Schleswig-Holstein'),(94,88,'DE','THE','Thüringen'),(95,16,'AT','WI','Wien'),(96,16,'AT','NO','Niederösterreich'),(97,16,'AT','OO','Oberösterreich'),(98,16,'AT','SB','Salzburg'),(99,16,'AT','KN','Kärnten'),(100,16,'AT','ST','Steiermark'),(101,16,'AT','TI','Tirol'),(102,16,'AT','BL','Burgenland'),(103,16,'AT','VB','Vorarlberg'),(104,220,'CH','AG','Aargau'),(105,220,'CH','AI','Appenzell Innerrhoden'),(106,220,'CH','AR','Appenzell Ausserrhoden'),(107,220,'CH','BE','Bern'),(108,220,'CH','BL','Basel-Landschaft'),(109,220,'CH','BS','Basel-Stadt'),(110,220,'CH','FR','Freiburg'),(111,220,'CH','GE','Genf'),(112,220,'CH','GL','Glarus'),(113,220,'CH','GR','Graubünden'),(114,220,'CH','JU','Jura'),(115,220,'CH','LU','Luzern'),(116,220,'CH','NE','Neuenburg'),(117,220,'CH','NW','Nidwalden'),(118,220,'CH','OW','Obwalden'),(119,220,'CH','SG','St. Gallen'),(120,220,'CH','SH','Schaffhausen'),(121,220,'CH','SO','Solothurn'),(122,220,'CH','SZ','Schwyz'),(123,220,'CH','TG','Thurgau'),(124,220,'CH','TI','Tessin'),(125,220,'CH','UR','Uri'),(126,220,'CH','VD','Waadt'),(127,220,'CH','VS','Wallis'),(128,220,'CH','ZG','Zug'),(129,220,'CH','ZH','Zürich'),(130,206,'ES','A Coruсa','A Coruña'),(131,206,'ES','Alava','Alava'),(132,206,'ES','Albacete','Albacete'),(133,206,'ES','Alicante','Alicante'),(134,206,'ES','Almeria','Almeria'),(135,206,'ES','Asturias','Asturias'),(136,206,'ES','Avila','Avila'),(137,206,'ES','Badajoz','Badajoz'),(138,206,'ES','Baleares','Baleares'),(139,206,'ES','Barcelona','Barcelona'),(140,206,'ES','Burgos','Burgos'),(141,206,'ES','Caceres','Caceres'),(142,206,'ES','Cadiz','Cadiz'),(143,206,'ES','Cantabria','Cantabria'),(144,206,'ES','Castellon','Castellon'),(145,206,'ES','Ceuta','Ceuta'),(146,206,'ES','Ciudad Real','Ciudad Real'),(147,206,'ES','Cordoba','Cordoba'),(148,206,'ES','Cuenca','Cuenca'),(149,206,'ES','Girona','Girona'),(150,206,'ES','Granada','Granada'),(151,206,'ES','Guadalajara','Guadalajara'),(152,206,'ES','Guipuzcoa','Guipuzcoa'),(153,206,'ES','Huelva','Huelva'),(154,206,'ES','Huesca','Huesca'),(155,206,'ES','Jaen','Jaen'),(156,206,'ES','La Rioja','La Rioja'),(157,206,'ES','Las Palmas','Las Palmas'),(158,206,'ES','Leon','Leon'),(159,206,'ES','Lleida','Lleida'),(160,206,'ES','Lugo','Lugo'),(161,206,'ES','Madrid','Madrid'),(162,206,'ES','Malaga','Malaga'),(163,206,'ES','Melilla','Melilla'),(164,206,'ES','Murcia','Murcia'),(165,206,'ES','Navarra','Navarra'),(166,206,'ES','Ourense','Ourense'),(167,206,'ES','Palencia','Palencia'),(168,206,'ES','Pontevedra','Pontevedra'),(169,206,'ES','Salamanca','Salamanca'),(170,206,'ES','Santa Cruz de Tenerife','Santa Cruz de Tenerife'),(171,206,'ES','Segovia','Segovia'),(172,206,'ES','Sevilla','Sevilla'),(173,206,'ES','Soria','Soria'),(174,206,'ES','Tarragona','Tarragona'),(175,206,'ES','Teruel','Teruel'),(176,206,'ES','Toledo','Toledo'),(177,206,'ES','Valencia','Valencia'),(178,206,'ES','Valladolid','Valladolid'),(179,206,'ES','Vizcaya','Vizcaya'),(180,206,'ES','Zamora','Zamora'),(181,206,'ES','Zaragoza','Zaragoza'),(182,81,'FR','1','Ain'),(183,81,'FR','2','Aisne'),(184,81,'FR','3','Allier'),(185,81,'FR','4','Alpes-de-Haute-Provence'),(186,81,'FR','5','Hautes-Alpes'),(187,81,'FR','6','Alpes-Maritimes'),(188,81,'FR','7','Ardèche'),(189,81,'FR','8','Ardennes'),(190,81,'FR','9','Ariège'),(191,81,'FR','10','Aube'),(192,81,'FR','11','Aude'),(193,81,'FR','12','Aveyron'),(194,81,'FR','13','Bouches-du-Rhône'),(195,81,'FR','14','Calvados'),(196,81,'FR','15','Cantal'),(197,81,'FR','16','Charente'),(198,81,'FR','17','Charente-Maritime'),(199,81,'FR','18','Cher'),(200,81,'FR','19','Corrèze'),(201,81,'FR','2A','Corse-du-Sud'),(202,81,'FR','2B','Haute-Corse'),(203,81,'FR','21','Côte-d\'Or'),(204,81,'FR','22','Côtes-d\'Armor'),(205,81,'FR','23','Creuse'),(206,81,'FR','24','Dordogne'),(207,81,'FR','25','Doubs'),(208,81,'FR','26','Drôme'),(209,81,'FR','27','Eure'),(210,81,'FR','28','Eure-et-Loir'),(211,81,'FR','29','Finistère'),(212,81,'FR','30','Gard'),(213,81,'FR','31','Haute-Garonne'),(214,81,'FR','32','Gers'),(215,81,'FR','33','Gironde'),(216,81,'FR','34','Hérault'),(217,81,'FR','35','Ille-et-Vilaine'),(218,81,'FR','36','Indre'),(219,81,'FR','37','Indre-et-Loire'),(220,81,'FR','38','Isère'),(221,81,'FR','39','Jura'),(222,81,'FR','40','Landes'),(223,81,'FR','41','Loir-et-Cher'),(224,81,'FR','42','Loire'),(225,81,'FR','43','Haute-Loire'),(226,81,'FR','44','Loire-Atlantique'),(227,81,'FR','45','Loiret'),(228,81,'FR','46','Lot'),(229,81,'FR','47','Lot-et-Garonne'),(230,81,'FR','48','Lozère'),(231,81,'FR','49','Maine-et-Loire'),(232,81,'FR','50','Manche'),(233,81,'FR','51','Marne'),(234,81,'FR','52','Haute-Marne'),(235,81,'FR','53','Mayenne'),(236,81,'FR','54','Meurthe-et-Moselle'),(237,81,'FR','55','Meuse'),(238,81,'FR','56','Morbihan'),(239,81,'FR','57','Moselle'),(240,81,'FR','58','Nièvre'),(241,81,'FR','59','Nord'),(242,81,'FR','60','Oise'),(243,81,'FR','61','Orne'),(244,81,'FR','62','Pas-de-Calais'),(245,81,'FR','63','Puy-de-Dôme'),(246,81,'FR','64','Pyrénées-Atlantiques'),(247,81,'FR','65','Hautes-Pyrénées'),(248,81,'FR','66','Pyrénées-Orientales'),(249,81,'FR','67','Bas-Rhin'),(250,81,'FR','68','Haut-Rhin'),(251,81,'FR','69','Rhône'),(252,81,'FR','70','Haute-Saône'),(253,81,'FR','71','Saône-et-Loire'),(254,81,'FR','72','Sarthe'),(255,81,'FR','73','Savoie'),(256,81,'FR','74','Haute-Savoie'),(257,81,'FR','75','Paris'),(258,81,'FR','76','Seine-Maritime'),(259,81,'FR','77','Seine-et-Marne'),(260,81,'FR','78','Yvelines'),(261,81,'FR','79','Deux-Sèvres'),(262,81,'FR','80','Somme'),(263,81,'FR','81','Tarn'),(264,81,'FR','82','Tarn-et-Garonne'),(265,81,'FR','83','Var'),(266,81,'FR','84','Vaucluse'),(267,81,'FR','85','Vendée'),(268,81,'FR','86','Vienne'),(269,81,'FR','87','Haute-Vienne'),(270,81,'FR','88','Vosges'),(271,81,'FR','89','Yonne'),(272,81,'FR','90','Territoire-de-Belfort'),(273,81,'FR','91','Essonne'),(274,81,'FR','92','Hauts-de-Seine'),(275,81,'FR','93','Seine-Saint-Denis'),(276,81,'FR','94','Val-de-Marne'),(277,81,'FR','95','Val-d\'Oise'),(278,185,'RO','AB','Alba'),(279,185,'RO','AR','Arad'),(280,185,'RO','AG','Argeş'),(281,185,'RO','BC','Bacău'),(282,185,'RO','BH','Bihor'),(283,185,'RO','BN','Bistriţa-Năsăud'),(284,185,'RO','BT','Botoşani'),(285,185,'RO','BV','Braşov'),(286,185,'RO','BR','Brăila'),(287,185,'RO','B','Bucureşti'),(288,185,'RO','BZ','Buzău'),(289,185,'RO','CS','Caraş-Severin'),(290,185,'RO','CL','Călăraşi'),(291,185,'RO','CJ','Cluj'),(292,185,'RO','CT','Constanţa'),(293,185,'RO','CV','Covasna'),(294,185,'RO','DB','Dâmboviţa'),(295,185,'RO','DJ','Dolj'),(296,185,'RO','GL','Galaţi'),(297,185,'RO','GR','Giurgiu'),(298,185,'RO','GJ','Gorj'),(299,185,'RO','HR','Harghita'),(300,185,'RO','HD','Hunedoara'),(301,185,'RO','IL','Ialomiţa'),(302,185,'RO','IS','Iaşi'),(303,185,'RO','IF','Ilfov'),(304,185,'RO','MM','Maramureş'),(305,185,'RO','MH','Mehedinţi'),(306,185,'RO','MS','Mureş'),(307,185,'RO','NT','Neamţ'),(308,185,'RO','OT','Olt'),(309,185,'RO','PH','Prahova'),(310,185,'RO','SM','Satu-Mare'),(311,185,'RO','SJ','Sălaj'),(312,185,'RO','SB','Sibiu'),(313,185,'RO','SV','Suceava'),(314,185,'RO','TR','Teleorman'),(315,185,'RO','TM','Timiş'),(316,185,'RO','TL','Tulcea'),(317,185,'RO','VS','Vaslui'),(318,185,'RO','VL','Vâlcea'),(319,185,'RO','VN','Vrancea'),(320,80,'FI','Lappi','Lappi'),(321,80,'FI','Pohjois-Pohjanmaa','Pohjois-Pohjanmaa'),(322,80,'FI','Kainuu','Kainuu'),(323,80,'FI','Pohjois-Karjala','Pohjois-Karjala'),(324,80,'FI','Pohjois-Savo','Pohjois-Savo'),(325,80,'FI','Etelä-Savo','Etelä-Savo'),(326,80,'FI','Etelä-Pohjanmaa','Etelä-Pohjanmaa'),(327,80,'FI','Pohjanmaa','Pohjanmaa'),(328,80,'FI','Pirkanmaa','Pirkanmaa'),(329,80,'FI','Satakunta','Satakunta'),(330,80,'FI','Keski-Pohjanmaa','Keski-Pohjanmaa'),(331,80,'FI','Keski-Suomi','Keski-Suomi'),(332,80,'FI','Varsinais-Suomi','Varsinais-Suomi'),(333,80,'FI','Etelä-Karjala','Etelä-Karjala'),(334,80,'FI','Päijät-Häme','Päijät-Häme'),(335,80,'FI','Kanta-Häme','Kanta-Häme'),(336,80,'FI','Uusimaa','Uusimaa'),(337,80,'FI','Itä-Uusimaa','Itä-Uusimaa'),(338,80,'FI','Kymenlaakso','Kymenlaakso'),(339,80,'FI','Ahvenanmaa','Ahvenanmaa'),(340,74,'EE','EE-37','Harjumaa'),(341,74,'EE','EE-39','Hiiumaa'),(342,74,'EE','EE-44','Ida-Virumaa'),(343,74,'EE','EE-49','Jõgevamaa'),(344,74,'EE','EE-51','Järvamaa'),(345,74,'EE','EE-57','Läänemaa'),(346,74,'EE','EE-59','Lääne-Virumaa'),(347,74,'EE','EE-65','Põlvamaa'),(348,74,'EE','EE-67','Pärnumaa'),(349,74,'EE','EE-70','Raplamaa'),(350,74,'EE','EE-74','Saaremaa'),(351,74,'EE','EE-78','Tartumaa'),(352,74,'EE','EE-82','Valgamaa'),(353,74,'EE','EE-84','Viljandimaa'),(354,74,'EE','EE-86','Võrumaa'),(355,125,'LV','LV-DGV','Daugavpils'),(356,125,'LV','LV-JEL','Jelgava'),(357,125,'LV','Jēkabpils','Jēkabpils'),(358,125,'LV','LV-JUR','Jūrmala'),(359,125,'LV','LV-LPX','Liepāja'),(360,125,'LV','LV-LE','Liepājas novads'),(361,125,'LV','LV-REZ','Rēzekne'),(362,125,'LV','LV-RIX','Rīga'),(363,125,'LV','LV-RI','Rīgas novads'),(364,125,'LV','Valmiera','Valmiera'),(365,125,'LV','LV-VEN','Ventspils'),(366,125,'LV','Aglonas novads','Aglonas novads'),(367,125,'LV','LV-AI','Aizkraukles novads'),(368,125,'LV','Aizputes novads','Aizputes novads'),(369,125,'LV','Aknīstes novads','Aknīstes novads'),(370,125,'LV','Alojas novads','Alojas novads'),(371,125,'LV','Alsungas novads','Alsungas novads'),(372,125,'LV','LV-AL','Alūksnes novads'),(373,125,'LV','Amatas novads','Amatas novads'),(374,125,'LV','Apes novads','Apes novads'),(375,125,'LV','Auces novads','Auces novads'),(376,125,'LV','Babītes novads','Babītes novads'),(377,125,'LV','Baldones novads','Baldones novads'),(378,125,'LV','Baltinavas novads','Baltinavas novads'),(379,125,'LV','LV-BL','Balvu novads'),(380,125,'LV','LV-BU','Bauskas novads'),(381,125,'LV','Beverīnas novads','Beverīnas novads'),(382,125,'LV','Brocēnu novads','Brocēnu novads'),(383,125,'LV','Burtnieku novads','Burtnieku novads'),(384,125,'LV','Carnikavas novads','Carnikavas novads'),(385,125,'LV','Cesvaines novads','Cesvaines novads'),(386,125,'LV','Ciblas novads','Ciblas novads'),(387,125,'LV','LV-CE','Cēsu novads'),(388,125,'LV','Dagdas novads','Dagdas novads'),(389,125,'LV','LV-DA','Daugavpils novads'),(390,125,'LV','LV-DO','Dobeles novads'),(391,125,'LV','Dundagas novads','Dundagas novads'),(392,125,'LV','Durbes novads','Durbes novads'),(393,125,'LV','Engures novads','Engures novads'),(394,125,'LV','Garkalnes novads','Garkalnes novads'),(395,125,'LV','Grobiņas novads','Grobiņas novads'),(396,125,'LV','LV-GU','Gulbenes novads'),(397,125,'LV','Iecavas novads','Iecavas novads'),(398,125,'LV','Ikšķiles novads','Ikšķiles novads'),(399,125,'LV','Ilūkstes novads','Ilūkstes novads'),(400,125,'LV','Inčukalna novads','Inčukalna novads'),(401,125,'LV','Jaunjelgavas novads','Jaunjelgavas novads'),(402,125,'LV','Jaunpiebalgas novads','Jaunpiebalgas novads'),(403,125,'LV','Jaunpils novads','Jaunpils novads'),(404,125,'LV','LV-JL','Jelgavas novads'),(405,125,'LV','LV-JK','Jēkabpils novads'),(406,125,'LV','Kandavas novads','Kandavas novads'),(407,125,'LV','Kokneses novads','Kokneses novads'),(408,125,'LV','Krimuldas novads','Krimuldas novads'),(409,125,'LV','Krustpils novads','Krustpils novads'),(410,125,'LV','LV-KR','Krāslavas novads'),(411,125,'LV','LV-KU','Kuldīgas novads'),(412,125,'LV','Kārsavas novads','Kārsavas novads'),(413,125,'LV','Lielvārdes novads','Lielvārdes novads'),(414,125,'LV','LV-LM','Limbažu novads'),(415,125,'LV','Lubānas novads','Lubānas novads'),(416,125,'LV','LV-LU','Ludzas novads'),(417,125,'LV','Līgatnes novads','Līgatnes novads'),(418,125,'LV','Līvānu novads','Līvānu novads'),(419,125,'LV','LV-MA','Madonas novads'),(420,125,'LV','Mazsalacas novads','Mazsalacas novads'),(421,125,'LV','Mālpils novads','Mālpils novads'),(422,125,'LV','Mārupes novads','Mārupes novads'),(423,125,'LV','Naukšēnu novads','Naukšēnu novads'),(424,125,'LV','Neretas novads','Neretas novads'),(425,125,'LV','Nīcas novads','Nīcas novads'),(426,125,'LV','LV-OG','Ogres novads'),(427,125,'LV','Olaines novads','Olaines novads'),(428,125,'LV','Ozolnieku novads','Ozolnieku novads'),(429,125,'LV','LV-PR','Preiļu novads'),(430,125,'LV','Priekules novads','Priekules novads'),(431,125,'LV','Priekuļu novads','Priekuļu novads'),(432,125,'LV','Pārgaujas novads','Pārgaujas novads'),(433,125,'LV','Pāvilostas novads','Pāvilostas novads'),(434,125,'LV','Pļaviņu novads','Pļaviņu novads'),(435,125,'LV','Raunas novads','Raunas novads'),(436,125,'LV','Riebiņu novads','Riebiņu novads'),(437,125,'LV','Rojas novads','Rojas novads'),(438,125,'LV','Ropažu novads','Ropažu novads'),(439,125,'LV','Rucavas novads','Rucavas novads'),(440,125,'LV','Rugāju novads','Rugāju novads'),(441,125,'LV','Rundāles novads','Rundāles novads'),(442,125,'LV','LV-RE','Rēzeknes novads'),(443,125,'LV','Rūjienas novads','Rūjienas novads'),(444,125,'LV','Salacgrīvas novads','Salacgrīvas novads'),(445,125,'LV','Salas novads','Salas novads'),(446,125,'LV','Salaspils novads','Salaspils novads'),(447,125,'LV','LV-SA','Saldus novads'),(448,125,'LV','Saulkrastu novads','Saulkrastu novads'),(449,125,'LV','Siguldas novads','Siguldas novads'),(450,125,'LV','Skrundas novads','Skrundas novads'),(451,125,'LV','Skrīveru novads','Skrīveru novads'),(452,125,'LV','Smiltenes novads','Smiltenes novads'),(453,125,'LV','Stopiņu novads','Stopiņu novads'),(454,125,'LV','Strenču novads','Strenču novads'),(455,125,'LV','Sējas novads','Sējas novads'),(456,125,'LV','LV-TA','Talsu novads'),(457,125,'LV','LV-TU','Tukuma novads'),(458,125,'LV','Tērvetes novads','Tērvetes novads'),(459,125,'LV','Vaiņodes novads','Vaiņodes novads'),(460,125,'LV','LV-VK','Valkas novads'),(461,125,'LV','LV-VM','Valmieras novads'),(462,125,'LV','Varakļānu novads','Varakļānu novads'),(463,125,'LV','Vecpiebalgas novads','Vecpiebalgas novads'),(464,125,'LV','Vecumnieku novads','Vecumnieku novads'),(465,125,'LV','LV-VE','Ventspils novads'),(466,125,'LV','Viesītes novads','Viesītes novads'),(467,125,'LV','Viļakas novads','Viļakas novads'),(468,125,'LV','Viļānu novads','Viļānu novads'),(469,125,'LV','Vārkavas novads','Vārkavas novads'),(470,125,'LV','Zilupes novads','Zilupes novads'),(471,125,'LV','Ādažu novads','Ādažu novads'),(472,125,'LV','Ērgļu novads','Ērgļu novads'),(473,125,'LV','Ķeguma novads','Ķeguma novads'),(474,125,'LV','Ķekavas novads','Ķekavas novads'),(475,131,'LT','LT-AL','Alytaus Apskritis'),(476,131,'LT','LT-KU','Kauno Apskritis'),(477,131,'LT','LT-KL','Klaipėdos Apskritis'),(478,131,'LT','LT-MR','Marijampolės Apskritis'),(479,131,'LT','LT-PN','Panevėžio Apskritis'),(480,131,'LT','LT-SA','Šiaulių Apskritis'),(481,131,'LT','LT-TA','Tauragės Apskritis'),(482,131,'LT','LT-TE','Telšių Apskritis'),(483,131,'LT','LT-UT','Utenos Apskritis'),(484,131,'LT','LT-VL','Vilniaus Apskritis'),(485,31,'BR','AC','Acre'),(486,31,'BR','AL','Alagoas'),(487,31,'BR','AP','Amapá'),(488,31,'BR','AM','Amazonas'),(489,31,'BR','BA','Bahia'),(490,31,'BR','CE','Ceará'),(491,31,'BR','ES','Espírito Santo'),(492,31,'BR','GO','Goiás'),(493,31,'BR','MA','Maranhão'),(494,31,'BR','MT','Mato Grosso'),(495,31,'BR','MS','Mato Grosso do Sul'),(496,31,'BR','MG','Minas Gerais'),(497,31,'BR','PA','Pará'),(498,31,'BR','PB','Paraíba'),(499,31,'BR','PR','Paraná'),(500,31,'BR','PE','Pernambuco'),(501,31,'BR','PI','Piauí'),(502,31,'BR','RJ','Rio de Janeiro'),(503,31,'BR','RN','Rio Grande do Norte'),(504,31,'BR','RS','Rio Grande do Sul'),(505,31,'BR','RO','Rondônia'),(506,31,'BR','RR','Roraima'),(507,31,'BR','SC','Santa Catarina'),(508,31,'BR','SP','São Paulo'),(509,31,'BR','SE','Sergipe'),(510,31,'BR','TO','Tocantins'),(511,31,'BR','DF','Distrito Federal'),(512,59,'HR','HR-01','Zagrebačka županija'),(513,59,'HR','HR-02','Krapinsko-zagorska županija'),(514,59,'HR','HR-03','Sisačko-moslavačka županija'),(515,59,'HR','HR-04','Karlovačka županija'),(516,59,'HR','HR-05','Varaždinska županija'),(517,59,'HR','HR-06','Koprivničko-križevačka županija'),(518,59,'HR','HR-07','Bjelovarsko-bilogorska županija'),(519,59,'HR','HR-08','Primorsko-goranska županija'),(520,59,'HR','HR-09','Ličko-senjska županija'),(521,59,'HR','HR-10','Virovitičko-podravska županija'),(522,59,'HR','HR-11','Požeško-slavonska županija'),(523,59,'HR','HR-12','Brodsko-posavska županija'),(524,59,'HR','HR-13','Zadarska županija'),(525,59,'HR','HR-14','Osječko-baranjska županija'),(526,59,'HR','HR-15','Šibensko-kninska županija'),(527,59,'HR','HR-16','Vukovarsko-srijemska županija'),(528,59,'HR','HR-17','Splitsko-dalmatinska županija'),(529,59,'HR','HR-18','Istarska županija'),(530,59,'HR','HR-19','Dubrovačko-neretvanska županija'),(531,59,'HR','HR-20','Međimurska županija'),(532,59,'HR','HR-21','Grad Zagreb'),(533,106,'IN','AN','Andaman and Nicobar Islands'),(534,106,'IN','AP','Andhra Pradesh'),(535,106,'IN','AR','Arunachal Pradesh'),(536,106,'IN','AS','Assam'),(537,106,'IN','BR','Bihar'),(538,106,'IN','CH','Chandigarh'),(539,106,'IN','CT','Chhattisgarh'),(540,106,'IN','DN','Dadra and Nagar Haveli'),(541,106,'IN','DD','Daman and Diu'),(542,106,'IN','DL','Delhi'),(543,106,'IN','GA','Goa'),(544,106,'IN','GJ','Gujarat'),(545,106,'IN','HR','Haryana'),(546,106,'IN','HP','Himachal Pradesh'),(547,106,'IN','JK','Jammu and Kashmir'),(548,106,'IN','JH','Jharkhand'),(549,106,'IN','KA','Karnataka'),(550,106,'IN','KL','Kerala'),(551,106,'IN','LD','Lakshadweep'),(552,106,'IN','MP','Madhya Pradesh'),(553,106,'IN','MH','Maharashtra'),(554,106,'IN','MN','Manipur'),(555,106,'IN','ML','Meghalaya'),(556,106,'IN','MZ','Mizoram'),(557,106,'IN','NL','Nagaland'),(558,106,'IN','OR','Odisha'),(559,106,'IN','PY','Puducherry'),(560,106,'IN','PB','Punjab'),(561,106,'IN','RJ','Rajasthan'),(562,106,'IN','SK','Sikkim'),(563,106,'IN','TN','Tamil Nadu'),(564,106,'IN','TG','Telangana'),(565,106,'IN','TR','Tripura'),(566,106,'IN','UP','Uttar Pradesh'),(567,106,'IN','UT','Uttarakhand'),(568,106,'IN','WB','West Bengal'),(569,176,'PY','PY-16','Alto Paraguay'),(570,176,'PY','PY-10','Alto Paraná'),(571,176,'PY','PY-13','Amambay'),(572,176,'PY','PY-ASU','Asunción'),(573,176,'PY','PY-19','Boquerón'),(574,176,'PY','PY-5','Caaguazú'),(575,176,'PY','PY-6','Caazapá'),(576,176,'PY','PY-14','Canindeyú'),(577,176,'PY','PY-11','Central'),(578,176,'PY','PY-1','Concepción'),(579,176,'PY','PY-3','Cordillera'),(580,176,'PY','PY-4','Guairá'),(581,176,'PY','PY-7','Itapúa'),(582,176,'PY','PY-8','Misiones'),(583,176,'PY','PY-9','Paraguarí'),(584,176,'PY','PY-15','Presidente Hayes'),(585,176,'PY','PY-2','San Pedro'),(586,176,'PY','PY-12','Ñeembucú');
/*!40000 ALTER TABLE `country_states` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `country_translations`
--

DROP TABLE IF EXISTS `country_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `country_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `country_id` int unsigned NOT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `country_translations_country_id_foreign` (`country_id`),
  CONSTRAINT `country_translations_country_id_foreign` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `country_translations`
--

LOCK TABLES `country_translations` WRITE;
/*!40000 ALTER TABLE `country_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `country_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currencies`
--

DROP TABLE IF EXISTS `currencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currencies` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `symbol` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decimal` int unsigned NOT NULL DEFAULT '2',
  `group_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT ',',
  `decimal_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '.',
  `currency_position` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currencies`
--

LOCK TABLES `currencies` WRITE;
/*!40000 ALTER TABLE `currencies` DISABLE KEYS */;
INSERT INTO `currencies` VALUES (1,'COP','Peso Colombiano','$',2,',','.',NULL,NULL,NULL);
/*!40000 ALTER TABLE `currencies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currency_exchange_rates`
--

DROP TABLE IF EXISTS `currency_exchange_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `currency_exchange_rates` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `rate` decimal(24,12) NOT NULL,
  `target_currency` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `currency_exchange_rates_target_currency_unique` (`target_currency`),
  CONSTRAINT `currency_exchange_rates_target_currency_foreign` FOREIGN KEY (`target_currency`) REFERENCES `currencies` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currency_exchange_rates`
--

LOCK TABLES `currency_exchange_rates` WRITE;
/*!40000 ALTER TABLE `currency_exchange_rates` DISABLE KEYS */;
/*!40000 ALTER TABLE `currency_exchange_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_groups`
--

DROP TABLE IF EXISTS `customer_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_groups` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_user_defined` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customer_groups_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_groups`
--

LOCK TABLES `customer_groups` WRITE;
/*!40000 ALTER TABLE `customer_groups` DISABLE KEYS */;
INSERT INTO `customer_groups` VALUES (1,'guest','Invitado',0,NULL,NULL),(2,'general','General',0,NULL,NULL),(3,'wholesale','Mayorista',0,NULL,NULL);
/*!40000 ALTER TABLE `customer_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_notes`
--

DROP TABLE IF EXISTS `customer_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_notes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int unsigned DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_notified` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `customer_notes_customer_id_foreign` (`customer_id`),
  CONSTRAINT `customer_notes_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_notes`
--

LOCK TABLES `customer_notes` WRITE;
/*!40000 ALTER TABLE `customer_notes` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_password_resets`
--

DROP TABLE IF EXISTS `customer_password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `customer_password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_password_resets`
--

LOCK TABLES `customer_password_resets` WRITE;
/*!40000 ALTER TABLE `customer_password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer_password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_social_accounts`
--

DROP TABLE IF EXISTS `customer_social_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_social_accounts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int unsigned NOT NULL,
  `provider_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customer_social_accounts_provider_id_unique` (`provider_id`),
  KEY `customer_social_accounts_customer_id_foreign` (`customer_id`),
  CONSTRAINT `customer_social_accounts_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_social_accounts`
--

LOCK TABLES `customer_social_accounts` WRITE;
/*!40000 ALTER TABLE `customer_social_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `customer_social_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `first_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gender` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `password` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `api_token` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_group_id` int unsigned DEFAULT NULL,
  `channel_id` int unsigned DEFAULT NULL,
  `subscribed_to_news_letter` tinyint(1) NOT NULL DEFAULT '0',
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `is_suspended` tinyint unsigned NOT NULL DEFAULT '0',
  `token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customers_email_unique` (`email`),
  UNIQUE KEY `customers_phone_unique` (`phone`),
  UNIQUE KEY `customers_api_token_unique` (`api_token`),
  KEY `customers_customer_group_id_foreign` (`customer_group_id`),
  KEY `customers_channel_id_foreign` (`channel_id`),
  CONSTRAINT `customers_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE SET NULL,
  CONSTRAINT `customers_customer_group_id_foreign` FOREIGN KEY (`customer_group_id`) REFERENCES `customer_groups` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `datagrid_saved_filters`
--

DROP TABLE IF EXISTS `datagrid_saved_filters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `datagrid_saved_filters` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `src` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `applied` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `datagrid_saved_filters_user_id_name_src_unique` (`user_id`,`name`,`src`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `datagrid_saved_filters`
--

LOCK TABLES `datagrid_saved_filters` WRITE;
/*!40000 ALTER TABLE `datagrid_saved_filters` DISABLE KEYS */;
/*!40000 ALTER TABLE `datagrid_saved_filters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `downloadable_link_purchased`
--

DROP TABLE IF EXISTS `downloadable_link_purchased`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `downloadable_link_purchased` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `download_bought` int NOT NULL DEFAULT '0',
  `download_used` int NOT NULL DEFAULT '0',
  `status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_id` int unsigned NOT NULL,
  `order_id` int unsigned NOT NULL,
  `order_item_id` int unsigned NOT NULL,
  `download_canceled` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `downloadable_link_purchased_customer_id_foreign` (`customer_id`),
  KEY `downloadable_link_purchased_order_id_foreign` (`order_id`),
  KEY `downloadable_link_purchased_order_item_id_foreign` (`order_item_id`),
  CONSTRAINT `downloadable_link_purchased_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `downloadable_link_purchased_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `downloadable_link_purchased_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `downloadable_link_purchased`
--

LOCK TABLES `downloadable_link_purchased` WRITE;
/*!40000 ALTER TABLE `downloadable_link_purchased` DISABLE KEYS */;
/*!40000 ALTER TABLE `downloadable_link_purchased` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `import_batches`
--

DROP TABLE IF EXISTS `import_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `import_batches` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `data` json NOT NULL,
  `summary` json DEFAULT NULL,
  `import_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `import_batches_import_id_foreign` (`import_id`),
  CONSTRAINT `import_batches_import_id_foreign` FOREIGN KEY (`import_id`) REFERENCES `imports` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `import_batches`
--

LOCK TABLES `import_batches` WRITE;
/*!40000 ALTER TABLE `import_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `import_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `imports`
--

DROP TABLE IF EXISTS `imports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `imports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `process_in_queue` tinyint(1) NOT NULL DEFAULT '1',
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `action` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `validation_strategy` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `allowed_errors` int NOT NULL DEFAULT '0',
  `processed_rows_count` int NOT NULL DEFAULT '0',
  `invalid_rows_count` int NOT NULL DEFAULT '0',
  `errors_count` int NOT NULL DEFAULT '0',
  `errors` json DEFAULT NULL,
  `field_separator` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `images_directory_path` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `error_file_path` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `summary` json DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imports`
--

LOCK TABLES `imports` WRITE;
/*!40000 ALTER TABLE `imports` DISABLE KEYS */;
/*!40000 ALTER TABLE `imports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_sources`
--

DROP TABLE IF EXISTS `inventory_sources`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_sources` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `contact_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_fax` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `street` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `postcode` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `priority` int NOT NULL DEFAULT '0',
  `latitude` decimal(10,5) DEFAULT NULL,
  `longitude` decimal(10,5) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `inventory_sources_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_sources`
--

LOCK TABLES `inventory_sources` WRITE;
/*!40000 ALTER TABLE `inventory_sources` DISABLE KEYS */;
INSERT INTO `inventory_sources` VALUES (1,'default','Predeterminado',NULL,'Predeterminado','warehouse@example.com','1234567899',NULL,'US','MI','Detroit','12th Street','48127',0,NULL,NULL,1,NULL,NULL);
/*!40000 ALTER TABLE `inventory_sources` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_items`
--

DROP TABLE IF EXISTS `invoice_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoice_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` int unsigned DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `tax_amount` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount` decimal(12,4) DEFAULT '0.0000',
  `discount_percent` decimal(12,4) DEFAULT '0.0000',
  `discount_amount` decimal(12,4) DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `product_id` int unsigned DEFAULT NULL,
  `product_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_item_id` int unsigned DEFAULT NULL,
  `invoice_id` int unsigned DEFAULT NULL,
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoice_items_invoice_id_foreign` (`invoice_id`),
  KEY `invoice_items_parent_id_foreign` (`parent_id`),
  CONSTRAINT `invoice_items_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE,
  CONSTRAINT `invoice_items_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `invoice_items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_items`
--

LOCK TABLES `invoice_items` WRITE;
/*!40000 ALTER TABLE `invoice_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoice_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invoices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `increment_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_sent` tinyint(1) NOT NULL DEFAULT '0',
  `total_qty` int DEFAULT NULL,
  `base_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sub_total` decimal(12,4) DEFAULT '0.0000',
  `base_sub_total` decimal(12,4) DEFAULT '0.0000',
  `grand_total` decimal(12,4) DEFAULT '0.0000',
  `base_grand_total` decimal(12,4) DEFAULT '0.0000',
  `shipping_amount` decimal(12,4) DEFAULT '0.0000',
  `base_shipping_amount` decimal(12,4) DEFAULT '0.0000',
  `tax_amount` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount` decimal(12,4) DEFAULT '0.0000',
  `discount_amount` decimal(12,4) DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `shipping_tax_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_tax_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `sub_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_sub_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `shipping_amount_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_amount_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `order_id` int unsigned DEFAULT NULL,
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reminders` int NOT NULL DEFAULT '0',
  `next_reminder_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `invoices_order_id_foreign` (`order_id`),
  CONSTRAINT `invoices_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locales`
--

DROP TABLE IF EXISTS `locales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locales` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direction` enum('ltr','rtl') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ltr',
  `logo_path` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `locales_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locales`
--

LOCK TABLES `locales` WRITE;
/*!40000 ALTER TABLE `locales` DISABLE KEYS */;
INSERT INTO `locales` VALUES (1,'es','Español','ltr','locales/ZZVTLGj1Vh5LFVeAatsEXt5FnUBF8yTfx9PZrAD3.png',NULL,NULL);
/*!40000 ALTER TABLE `locales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marketing_campaigns`
--

DROP TABLE IF EXISTS `marketing_campaigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marketing_campaigns` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mail_to` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `spooling` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel_id` int unsigned DEFAULT NULL,
  `customer_group_id` int unsigned DEFAULT NULL,
  `marketing_template_id` int unsigned DEFAULT NULL,
  `marketing_event_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `marketing_campaigns_channel_id_foreign` (`channel_id`),
  KEY `marketing_campaigns_customer_group_id_foreign` (`customer_group_id`),
  KEY `marketing_campaigns_marketing_template_id_foreign` (`marketing_template_id`),
  KEY `marketing_campaigns_marketing_event_id_foreign` (`marketing_event_id`),
  CONSTRAINT `marketing_campaigns_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE SET NULL,
  CONSTRAINT `marketing_campaigns_customer_group_id_foreign` FOREIGN KEY (`customer_group_id`) REFERENCES `customer_groups` (`id`) ON DELETE SET NULL,
  CONSTRAINT `marketing_campaigns_marketing_event_id_foreign` FOREIGN KEY (`marketing_event_id`) REFERENCES `marketing_events` (`id`) ON DELETE SET NULL,
  CONSTRAINT `marketing_campaigns_marketing_template_id_foreign` FOREIGN KEY (`marketing_template_id`) REFERENCES `marketing_templates` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marketing_campaigns`
--

LOCK TABLES `marketing_campaigns` WRITE;
/*!40000 ALTER TABLE `marketing_campaigns` DISABLE KEYS */;
/*!40000 ALTER TABLE `marketing_campaigns` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marketing_events`
--

DROP TABLE IF EXISTS `marketing_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marketing_events` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marketing_events`
--

LOCK TABLES `marketing_events` WRITE;
/*!40000 ALTER TABLE `marketing_events` DISABLE KEYS */;
INSERT INTO `marketing_events` VALUES (1,'Birthday','Birthday',NULL,NULL,NULL);
/*!40000 ALTER TABLE `marketing_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marketing_templates`
--

DROP TABLE IF EXISTS `marketing_templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `marketing_templates` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marketing_templates`
--

LOCK TABLES `marketing_templates` WRITE;
/*!40000 ALTER TABLE `marketing_templates` DISABLE KEYS */;
/*!40000 ALTER TABLE `marketing_templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=143 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_admin_password_resets_table',1),(3,'2014_10_12_100000_create_password_resets_table',1),(4,'2018_06_12_111907_create_admins_table',1),(5,'2018_06_13_055341_create_roles_table',1),(6,'2018_07_05_130148_create_attributes_table',1),(7,'2018_07_05_132854_create_attribute_translations_table',1),(8,'2018_07_05_135150_create_attribute_families_table',1),(9,'2018_07_05_135152_create_attribute_groups_table',1),(10,'2018_07_05_140832_create_attribute_options_table',1),(11,'2018_07_05_140856_create_attribute_option_translations_table',1),(12,'2018_07_05_142820_create_categories_table',1),(13,'2018_07_10_055143_create_locales_table',1),(14,'2018_07_20_054426_create_countries_table',1),(15,'2018_07_20_054502_create_currencies_table',1),(16,'2018_07_20_054542_create_currency_exchange_rates_table',1),(17,'2018_07_20_064849_create_channels_table',1),(18,'2018_07_21_142836_create_category_translations_table',1),(19,'2018_07_23_110040_create_inventory_sources_table',1),(20,'2018_07_24_082635_create_customer_groups_table',1),(21,'2018_07_24_082930_create_customers_table',1),(22,'2018_07_27_065727_create_products_table',1),(23,'2018_07_27_070011_create_product_attribute_values_table',1),(24,'2018_07_27_092623_create_product_reviews_table',1),(25,'2018_07_27_113941_create_product_images_table',1),(26,'2018_07_27_113956_create_product_inventories_table',1),(27,'2018_08_30_064755_create_tax_categories_table',1),(28,'2018_08_30_065042_create_tax_rates_table',1),(29,'2018_08_30_065840_create_tax_mappings_table',1),(30,'2018_09_05_150444_create_cart_table',1),(31,'2018_09_05_150915_create_cart_items_table',1),(32,'2018_09_11_064045_customer_password_resets',1),(33,'2018_09_19_093453_create_cart_payment',1),(34,'2018_09_19_093508_create_cart_shipping_rates_table',1),(35,'2018_09_20_060658_create_core_config_table',1),(36,'2018_09_27_113154_create_orders_table',1),(37,'2018_09_27_113207_create_order_items_table',1),(38,'2018_09_27_115022_create_shipments_table',1),(39,'2018_09_27_115029_create_shipment_items_table',1),(40,'2018_09_27_115135_create_invoices_table',1),(41,'2018_09_27_115144_create_invoice_items_table',1),(42,'2018_10_01_095504_create_order_payment_table',1),(43,'2018_10_03_025230_create_wishlist_table',1),(44,'2018_10_12_101803_create_country_translations_table',1),(45,'2018_10_12_101913_create_country_states_table',1),(46,'2018_10_12_101923_create_country_state_translations_table',1),(47,'2018_11_16_173504_create_subscribers_list_table',1),(48,'2018_11_21_144411_create_cart_item_inventories_table',1),(49,'2018_12_06_185202_create_product_flat_table',1),(50,'2018_12_24_123812_create_channel_inventory_sources_table',1),(51,'2018_12_26_165327_create_product_ordered_inventories_table',1),(52,'2019_05_13_024321_create_cart_rules_table',1),(53,'2019_05_13_024322_create_cart_rule_channels_table',1),(54,'2019_05_13_024323_create_cart_rule_customer_groups_table',1),(55,'2019_05_13_024324_create_cart_rule_translations_table',1),(56,'2019_05_13_024325_create_cart_rule_customers_table',1),(57,'2019_05_13_024326_create_cart_rule_coupons_table',1),(58,'2019_05_13_024327_create_cart_rule_coupon_usage_table',1),(59,'2019_06_17_180258_create_product_downloadable_samples_table',1),(60,'2019_06_17_180314_create_product_downloadable_sample_translations_table',1),(61,'2019_06_17_180325_create_product_downloadable_links_table',1),(62,'2019_06_17_180346_create_product_downloadable_link_translations_table',1),(63,'2019_06_21_202249_create_downloadable_link_purchased_table',1),(64,'2019_07_30_153530_create_cms_pages_table',1),(65,'2019_07_31_143339_create_category_filterable_attributes_table',1),(66,'2019_08_02_105320_create_product_grouped_products_table',1),(67,'2019_08_20_170510_create_product_bundle_options_table',1),(68,'2019_08_20_170520_create_product_bundle_option_translations_table',1),(69,'2019_08_20_170528_create_product_bundle_option_products_table',1),(70,'2019_09_11_184511_create_refunds_table',1),(71,'2019_09_11_184519_create_refund_items_table',1),(72,'2019_12_03_184613_create_catalog_rules_table',1),(73,'2019_12_03_184651_create_catalog_rule_channels_table',1),(74,'2019_12_03_184732_create_catalog_rule_customer_groups_table',1),(75,'2019_12_06_101110_create_catalog_rule_products_table',1),(76,'2019_12_06_110507_create_catalog_rule_product_prices_table',1),(77,'2019_12_14_000001_create_personal_access_tokens_table',1),(78,'2020_01_14_191854_create_cms_page_translations_table',1),(79,'2020_01_15_130209_create_cms_page_channels_table',1),(80,'2020_04_16_185147_add_table_addresses',1),(81,'2020_05_06_171638_create_order_comments_table',1),(82,'2020_05_21_171500_create_product_customer_group_prices_table',1),(83,'2020_06_25_162154_create_customer_social_accounts_table',1),(84,'2020_11_19_112228_create_product_videos_table',1),(85,'2020_11_26_141455_create_marketing_templates_table',1),(86,'2020_11_26_150534_create_marketing_events_table',1),(87,'2020_11_26_150644_create_marketing_campaigns_table',1),(88,'2020_12_21_000200_create_channel_translations_table',1),(89,'2020_12_27_121950_create_jobs_table',1),(90,'2021_03_11_212124_create_order_transactions_table',1),(91,'2021_04_07_132010_create_product_review_images_table',1),(92,'2021_12_15_104544_notifications',1),(93,'2022_03_15_160510_create_failed_jobs_table',1),(94,'2022_04_01_094622_create_sitemaps_table',1),(95,'2022_10_03_144232_create_product_price_indices_table',1),(96,'2022_10_04_144444_create_job_batches_table',1),(97,'2022_10_08_134150_create_product_inventory_indices_table',1),(98,'2023_05_26_213105_create_wishlist_items_table',1),(99,'2023_05_26_213120_create_compare_items_table',1),(100,'2023_06_27_163529_rename_product_review_images_to_product_review_attachments',1),(101,'2023_07_06_140013_add_logo_path_column_to_locales',1),(102,'2023_07_10_184256_create_theme_customizations_table',1),(103,'2023_07_12_181722_remove_home_page_and_footer_content_column_from_channel_translations_table',1),(104,'2023_07_20_185324_add_column_column_in_attribute_groups_table',1),(105,'2023_07_25_145943_add_regex_column_in_attributes_table',1),(106,'2023_07_25_165945_drop_notes_column_from_customers_table',1),(107,'2023_07_25_171058_create_customer_notes_table',1),(108,'2023_07_31_125232_rename_image_and_category_banner_columns_from_categories_table',1),(109,'2023_09_15_170053_create_theme_customization_translations_table',1),(110,'2023_09_20_102031_add_default_value_column_in_attributes_table',1),(111,'2023_09_20_102635_add_inventories_group_in_attribute_groups_table',1),(112,'2023_09_26_155709_add_columns_to_currencies',1),(113,'2023_10_05_163612_create_visits_table',1),(114,'2023_10_12_090446_add_tax_category_id_column_in_order_items_table',1),(115,'2023_11_08_054614_add_code_column_in_attribute_groups_table',1),(116,'2023_11_08_140116_create_search_terms_table',1),(117,'2023_11_09_162805_create_url_rewrites_table',1),(118,'2023_11_17_150401_create_search_synonyms_table',1),(119,'2023_12_11_054614_add_channel_id_column_in_product_price_indices_table',1),(120,'2024_01_11_154640_create_imports_table',1),(121,'2024_01_11_154741_create_import_batches_table',1),(122,'2024_01_19_170350_add_unique_id_column_in_product_attribute_values_table',1),(123,'2024_01_19_170350_add_unique_id_column_in_product_customer_group_prices_table',1),(124,'2024_01_22_170814_add_unique_index_in_mapping_tables',1),(125,'2024_02_26_153000_add_columns_to_addresses_table',1),(126,'2024_03_07_193421_rename_address1_column_in_addresses_table',1),(127,'2024_04_16_144400_add_cart_id_column_in_cart_shipping_rates_table',1),(128,'2024_04_19_102939_add_incl_tax_columns_in_orders_table',1),(129,'2024_04_19_135405_add_incl_tax_columns_in_cart_items_table',1),(130,'2024_04_19_144641_add_incl_tax_columns_in_order_items_table',1),(131,'2024_04_23_133154_add_incl_tax_columns_in_cart_table',1),(132,'2024_04_23_150945_add_incl_tax_columns_in_cart_shipping_rates_table',1),(133,'2024_04_24_102939_add_incl_tax_columns_in_invoices_table',1),(134,'2024_04_24_102939_add_incl_tax_columns_in_refunds_table',1),(135,'2024_04_24_144641_add_incl_tax_columns_in_invoice_items_table',1),(136,'2024_04_24_144641_add_incl_tax_columns_in_refund_items_table',1),(137,'2024_04_24_144641_add_incl_tax_columns_in_shipment_items_table',1),(138,'2024_05_10_152848_create_saved_filters_table',1),(139,'2024_06_03_174128_create_product_channels_table',1),(140,'2024_06_04_130527_add_channel_id_column_in_customers_table',1),(141,'2024_06_04_134403_add_channel_id_column_in_visits_table',1),(142,'2024_06_13_184426_add_theme_column_into_theme_customizations_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `read` tinyint(1) NOT NULL DEFAULT '0',
  `order_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_order_id_foreign` (`order_id`),
  CONSTRAINT `notifications_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_comments`
--

DROP TABLE IF EXISTS `order_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_comments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned DEFAULT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_notified` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_comments_order_id_foreign` (`order_id`),
  CONSTRAINT `order_comments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_comments`
--

LOCK TABLES `order_comments` WRITE;
/*!40000 ALTER TABLE `order_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coupon_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `weight` decimal(12,4) DEFAULT '0.0000',
  `total_weight` decimal(12,4) DEFAULT '0.0000',
  `qty_ordered` int DEFAULT '0',
  `qty_shipped` int DEFAULT '0',
  `qty_invoiced` int DEFAULT '0',
  `qty_canceled` int DEFAULT '0',
  `qty_refunded` int DEFAULT '0',
  `price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total_invoiced` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total_invoiced` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `amount_refunded` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_amount_refunded` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `discount_percent` decimal(12,4) DEFAULT '0.0000',
  `discount_amount` decimal(12,4) DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `discount_invoiced` decimal(12,4) DEFAULT '0.0000',
  `base_discount_invoiced` decimal(12,4) DEFAULT '0.0000',
  `discount_refunded` decimal(12,4) DEFAULT '0.0000',
  `base_discount_refunded` decimal(12,4) DEFAULT '0.0000',
  `tax_percent` decimal(12,4) DEFAULT '0.0000',
  `tax_amount` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount` decimal(12,4) DEFAULT '0.0000',
  `tax_amount_invoiced` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount_invoiced` decimal(12,4) DEFAULT '0.0000',
  `tax_amount_refunded` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount_refunded` decimal(12,4) DEFAULT '0.0000',
  `price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `product_id` int unsigned DEFAULT NULL,
  `product_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_id` int unsigned DEFAULT NULL,
  `tax_category_id` int unsigned DEFAULT NULL,
  `parent_id` int unsigned DEFAULT NULL,
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_parent_id_foreign` (`parent_id`),
  KEY `order_items_tax_category_id_foreign` (`tax_category_id`),
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_tax_category_id_foreign` FOREIGN KEY (`tax_category_id`) REFERENCES `tax_categories` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_payment`
--

DROP TABLE IF EXISTS `order_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_payment` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int unsigned DEFAULT NULL,
  `method` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `method_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_payment_order_id_foreign` (`order_id`),
  CONSTRAINT `order_payment_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_payment`
--

LOCK TABLES `order_payment` WRITE;
/*!40000 ALTER TABLE `order_payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_transactions`
--

DROP TABLE IF EXISTS `order_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_transactions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `transaction_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `amount` decimal(12,4) DEFAULT '0.0000',
  `payment_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` json DEFAULT NULL,
  `invoice_id` int unsigned NOT NULL,
  `order_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_transactions_order_id_foreign` (`order_id`),
  CONSTRAINT `order_transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_transactions`
--

LOCK TABLES `order_transactions` WRITE;
/*!40000 ALTER TABLE `order_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `increment_id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_guest` tinyint(1) DEFAULT NULL,
  `customer_email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_first_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_last_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `shipping_description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `coupon_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_gift` tinyint(1) NOT NULL DEFAULT '0',
  `total_item_count` int DEFAULT NULL,
  `total_qty_ordered` int DEFAULT NULL,
  `base_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `grand_total` decimal(12,4) DEFAULT '0.0000',
  `base_grand_total` decimal(12,4) DEFAULT '0.0000',
  `grand_total_invoiced` decimal(12,4) DEFAULT '0.0000',
  `base_grand_total_invoiced` decimal(12,4) DEFAULT '0.0000',
  `grand_total_refunded` decimal(12,4) DEFAULT '0.0000',
  `base_grand_total_refunded` decimal(12,4) DEFAULT '0.0000',
  `sub_total` decimal(12,4) DEFAULT '0.0000',
  `base_sub_total` decimal(12,4) DEFAULT '0.0000',
  `sub_total_invoiced` decimal(12,4) DEFAULT '0.0000',
  `base_sub_total_invoiced` decimal(12,4) DEFAULT '0.0000',
  `sub_total_refunded` decimal(12,4) DEFAULT '0.0000',
  `base_sub_total_refunded` decimal(12,4) DEFAULT '0.0000',
  `discount_percent` decimal(12,4) DEFAULT '0.0000',
  `discount_amount` decimal(12,4) DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `discount_invoiced` decimal(12,4) DEFAULT '0.0000',
  `base_discount_invoiced` decimal(12,4) DEFAULT '0.0000',
  `discount_refunded` decimal(12,4) DEFAULT '0.0000',
  `base_discount_refunded` decimal(12,4) DEFAULT '0.0000',
  `tax_amount` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount` decimal(12,4) DEFAULT '0.0000',
  `tax_amount_invoiced` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount_invoiced` decimal(12,4) DEFAULT '0.0000',
  `tax_amount_refunded` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount_refunded` decimal(12,4) DEFAULT '0.0000',
  `shipping_amount` decimal(12,4) DEFAULT '0.0000',
  `base_shipping_amount` decimal(12,4) DEFAULT '0.0000',
  `shipping_invoiced` decimal(12,4) DEFAULT '0.0000',
  `base_shipping_invoiced` decimal(12,4) DEFAULT '0.0000',
  `shipping_refunded` decimal(12,4) DEFAULT '0.0000',
  `base_shipping_refunded` decimal(12,4) DEFAULT '0.0000',
  `shipping_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `base_shipping_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `shipping_tax_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_tax_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `shipping_tax_refunded` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_tax_refunded` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `sub_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_sub_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `shipping_amount_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_amount_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `customer_id` int unsigned DEFAULT NULL,
  `customer_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel_id` int unsigned DEFAULT NULL,
  `channel_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cart_id` int DEFAULT NULL,
  `applied_cart_rule_ids` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_increment_id_unique` (`increment_id`),
  KEY `orders_customer_id_foreign` (`customer_id`),
  KEY `orders_channel_id_foreign` (`channel_id`),
  CONSTRAINT `orders_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_attribute_values`
--

DROP TABLE IF EXISTS `product_attribute_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_attribute_values` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `text_value` text COLLATE utf8mb4_unicode_ci,
  `boolean_value` tinyint(1) DEFAULT NULL,
  `integer_value` int DEFAULT NULL,
  `float_value` decimal(12,4) DEFAULT NULL,
  `datetime_value` datetime DEFAULT NULL,
  `date_value` date DEFAULT NULL,
  `json_value` json DEFAULT NULL,
  `product_id` int unsigned NOT NULL,
  `attribute_id` int unsigned NOT NULL,
  `unique_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `chanel_locale_attribute_value_index_unique` (`channel`,`locale`,`attribute_id`,`product_id`),
  UNIQUE KEY `product_attribute_values_unique_id_unique` (`unique_id`),
  KEY `product_attribute_values_product_id_foreign` (`product_id`),
  KEY `product_attribute_values_attribute_id_foreign` (`attribute_id`),
  CONSTRAINT `product_attribute_values_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_attribute_values_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=224 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_attribute_values`
--

LOCK TABLES `product_attribute_values` WRITE;
/*!40000 ALTER TABLE `product_attribute_values` DISABLE KEYS */;
INSERT INTO `product_attribute_values` VALUES (93,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,5,5,'5|5'),(94,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,5,6,'5|6'),(95,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,5,7,'5|7'),(96,NULL,'default',NULL,0,NULL,NULL,NULL,NULL,NULL,5,8,'default|5|8'),(97,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,5,26,'5|26'),(98,'es',NULL,'<p>Camisa esqueleto inspirada en Goku, dise&ntilde;ada para el Drop DB01.<br>Corte c&oacute;modo, tela suave y estampado de alta durabilidad.<br>Edici&oacute;n limitada para verdaderos fans del streetwear anime.</p>',NULL,NULL,NULL,NULL,NULL,NULL,5,9,'es|5|9'),(99,'es',NULL,'<p>La energ&iacute;a del guerrero m&aacute;s ic&oacute;nico llega a tu outfit.</p>\r\n<p>Esta camisa esqueleto inspirada en Goku forma parte del Drop DB01,<br>una colecci&oacute;n limitada creada para quienes viven el streetwear con identidad.</p>\r\n<p>&bull; Tela ligera y transpirable &nbsp;<br>&bull; Estampado de alta resistencia al lavado &nbsp;<br>&bull; Corte moderno y c&oacute;modo para uso diario &nbsp;<br>&bull; Producci&oacute;n limitada por drop &nbsp;</p>\r\n<p>Una prenda pensada para destacar sin esfuerzo.<br>Cuando se agote, no vuelve en este drop.</p>',NULL,NULL,NULL,NULL,NULL,NULL,5,10,'es|5|10'),(100,NULL,NULL,'DB01',NULL,NULL,NULL,NULL,NULL,NULL,5,1,'5|1'),(101,'es',NULL,'Camisa Esqueleto Beerus – Drop DB01',NULL,NULL,NULL,NULL,NULL,NULL,5,2,'es|5|2'),(102,'es',NULL,'camisa-esqueleto-beerus-drop-db01',NULL,NULL,NULL,NULL,NULL,NULL,5,3,'es|5|3'),(103,NULL,NULL,'DB01-CMT-GOK',NULL,NULL,NULL,NULL,NULL,NULL,5,27,'5|27'),(104,NULL,'default',NULL,0,NULL,NULL,NULL,NULL,NULL,5,28,'default|5|28'),(105,'es',NULL,'Camisa Esqueleto Goku Drop DB01 | Streetwear Anime',NULL,NULL,NULL,NULL,NULL,NULL,5,16,'es|5|16'),(106,'es',NULL,'camisa goku, ropa dragon ball, streetwear anime, camisa esqueleto anime, drop db01',NULL,NULL,NULL,NULL,NULL,NULL,5,17,'es|5|17'),(107,'es',NULL,'Compra la camisa esqueleto de Goku del Drop DB01. Edición limitada, estilo streetwear anime y envío a todo Colombia.',NULL,NULL,NULL,NULL,NULL,NULL,5,18,'es|5|18'),(108,NULL,NULL,'DB01-variant-5-8',NULL,NULL,NULL,NULL,NULL,NULL,12,1,'12|1'),(109,'es',NULL,'APP-DB01-CMT-GOK-NEG-M-V1',NULL,NULL,NULL,NULL,NULL,NULL,12,2,'es|12|2'),(110,'es',NULL,'DB01-variant-5-8',NULL,NULL,NULL,NULL,NULL,NULL,12,3,'es|12|3'),(111,NULL,'default',NULL,NULL,0,NULL,NULL,NULL,NULL,12,4,'default|12|4'),(112,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,12,8,'default|12|8'),(113,'es',NULL,'DB01-variant-5-8',NULL,NULL,NULL,NULL,NULL,NULL,12,9,'es|12|9'),(114,'es',NULL,'DB01-variant-5-8',NULL,NULL,NULL,NULL,NULL,NULL,12,10,'es|12|10'),(115,NULL,NULL,NULL,NULL,NULL,65000.0000,NULL,NULL,NULL,12,11,'12|11'),(116,NULL,NULL,'1',NULL,NULL,NULL,NULL,NULL,NULL,12,22,'12|22'),(117,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,14,5,'14|5'),(118,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,14,6,'14|6'),(119,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,14,7,'14|7'),(120,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,14,8,'default|14|8'),(121,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,14,26,'14|26'),(122,'es',NULL,'<p data-start=\"518\" data-end=\"648\">Camisa negra inspirada en Goku, parte del Drop DB01.<br data-start=\"570\" data-end=\"573\">Corte c&oacute;modo, tela suave y edici&oacute;n limitada para fans del streetwear anime.</p>',NULL,NULL,NULL,NULL,NULL,NULL,14,9,'es|14|9'),(123,'es',NULL,'<p data-start=\"671\" data-end=\"768\">Eleva tu estilo con esta camisa negra inspirada en Goku, creada exclusivamente para el Drop DB01.</p>\r\n<p data-start=\"770\" data-end=\"940\">Dise&ntilde;ada para quienes viven el streetwear con identidad, esta prenda combina comodidad, resistencia y un estampado duradero que mantiene su intensidad lavado tras lavado.</p>\r\n<p data-start=\"942\" data-end=\"1068\">&bull; Tela suave y transpirable<br data-start=\"969\" data-end=\"972\">&bull; Corte moderno para uso diario<br data-start=\"1003\" data-end=\"1006\">&bull; Estampado de alta calidad<br data-start=\"1033\" data-end=\"1036\">&bull; Producci&oacute;n limitada por drop</p>\r\n<p data-start=\"1070\" data-end=\"1115\">Cuando se agote, no vuelve en esta colecci&oacute;n.</p>',NULL,NULL,NULL,NULL,NULL,NULL,14,10,'es|14|10'),(124,NULL,NULL,'30',NULL,NULL,NULL,NULL,NULL,NULL,14,19,'14|19'),(125,NULL,NULL,'25',NULL,NULL,NULL,NULL,NULL,NULL,14,20,'14|20'),(126,NULL,NULL,'3',NULL,NULL,NULL,NULL,NULL,NULL,14,21,'14|21'),(127,NULL,NULL,'0.5',NULL,NULL,NULL,NULL,NULL,NULL,14,22,'14|22'),(128,NULL,NULL,'APP-DB01-CAM-GOK-NEG-M-V1',NULL,NULL,NULL,NULL,NULL,NULL,14,1,'14|1'),(129,'es',NULL,'Camisa Giren  Negra – Drop DB01',NULL,NULL,NULL,NULL,NULL,NULL,14,2,'es|14|2'),(130,'es',NULL,'camisa-giren-negra-drop-db01',NULL,NULL,NULL,NULL,NULL,NULL,14,3,'es|14|3'),(131,NULL,NULL,NULL,NULL,4,NULL,NULL,NULL,NULL,14,23,'14|23'),(132,NULL,NULL,NULL,NULL,8,NULL,NULL,NULL,NULL,14,24,'14|24'),(133,NULL,NULL,'DB01-CAM-GOK-NEG-M',NULL,NULL,NULL,NULL,NULL,NULL,14,27,'14|27'),(134,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,14,28,'default|14|28'),(135,'es',NULL,'Camisa Goku Negra Drop DB01 | Streetwear Anime',NULL,NULL,NULL,NULL,NULL,NULL,14,16,'es|14|16'),(136,'es',NULL,'camisa goku, ropa anime colombia, streetwear anime, camisa dragon ball negra, drop db01',NULL,NULL,NULL,NULL,NULL,NULL,14,17,'es|14|17'),(137,'es',NULL,'Compra la camisa negra de Goku del Drop DB01. Edición limitada, estilo streetwear anime y envíos a todo Colombia.',NULL,NULL,NULL,NULL,NULL,NULL,14,18,'es|14|18'),(138,NULL,NULL,NULL,NULL,NULL,89.0000,NULL,NULL,NULL,14,11,'14|11'),(139,NULL,NULL,NULL,NULL,NULL,35.0000,NULL,NULL,NULL,14,12,'14|12'),(140,NULL,NULL,NULL,NULL,NULL,79.0000,NULL,NULL,NULL,14,13,'14|13'),(141,NULL,'default',NULL,NULL,NULL,NULL,NULL,'2026-02-22',NULL,14,14,'default|14|14'),(142,NULL,'default',NULL,NULL,NULL,NULL,NULL,'2026-02-22',NULL,14,15,'default|14|15'),(143,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,15,5,'15|5'),(144,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,15,6,'15|6'),(145,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,15,7,'15|7'),(146,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,15,8,'default|15|8'),(147,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,15,26,'15|26'),(148,'es',NULL,'<p>Buzo negro inspirado en Jiren, parte del Drop DB01.<br data-start=\"559\" data-end=\"562\">Comodidad premium, dise&ntilde;o streetwear y edici&oacute;n limitada.</p>',NULL,NULL,NULL,NULL,NULL,NULL,15,9,'es|15|9'),(149,'es',NULL,'<p data-start=\"643\" data-end=\"709\">La fuerza silenciosa del guerrero m&aacute;s imponente llega a tu outfit.</p>\r\n<p data-start=\"711\" data-end=\"888\">Este buzo negro inspirado en Jiren fue creado para el Drop DB01, una colecci&oacute;n limitada pensada para quienes buscan presencia, comodidad y estilo streetwear con identidad anime.</p>\r\n<p data-start=\"890\" data-end=\"1049\">&bull; Tela gruesa y suave al tacto<br data-start=\"920\" data-end=\"923\">&bull; Interior c&aacute;lido ideal para clima fr&iacute;o o noches urbanas<br data-start=\"979\" data-end=\"982\">&bull; Estampado resistente al lavado<br data-start=\"1014\" data-end=\"1017\">&bull; Producci&oacute;n limitada por drop</p>\r\n<p data-start=\"1051\" data-end=\"1096\">Cuando se agote, no vuelve en esta colecci&oacute;n.</p>',NULL,NULL,NULL,NULL,NULL,NULL,15,10,'es|15|10'),(150,NULL,NULL,'35',NULL,NULL,NULL,NULL,NULL,NULL,15,19,'15|19'),(151,NULL,NULL,'30',NULL,NULL,NULL,NULL,NULL,NULL,15,20,'15|20'),(152,NULL,NULL,'6',NULL,NULL,NULL,NULL,NULL,NULL,15,21,'15|21'),(153,NULL,NULL,'0.6',NULL,NULL,NULL,NULL,NULL,NULL,15,22,'15|22'),(154,NULL,NULL,'APP-DB01-BUZ-JIR-NEG-M-V1',NULL,NULL,NULL,NULL,NULL,NULL,15,1,'15|1'),(155,'es',NULL,'Buzo Jiren blanco – Drop DB01',NULL,NULL,NULL,NULL,NULL,NULL,15,2,'es|15|2'),(156,'es',NULL,'buzo-jiren-blanco-drop-db01',NULL,NULL,NULL,NULL,NULL,NULL,15,3,'es|15|3'),(157,NULL,NULL,NULL,NULL,5,NULL,NULL,NULL,NULL,15,23,'15|23'),(158,NULL,NULL,NULL,NULL,7,NULL,NULL,NULL,NULL,15,24,'15|24'),(159,NULL,NULL,'DB01-BUZ-JIR-NEG-M',NULL,NULL,NULL,NULL,NULL,NULL,15,27,'15|27'),(160,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,15,28,'default|15|28'),(161,'es',NULL,'Buzo Jiren Negro Drop DB01 | Streetwear Anime',NULL,NULL,NULL,NULL,NULL,NULL,15,16,'es|15|16'),(162,'es',NULL,'buzo jiren, ropa dragon ball, hoodie anime colombia, streetwear anime, drop db01',NULL,NULL,NULL,NULL,NULL,NULL,15,17,'es|15|17'),(163,'es',NULL,'Compra el buzo negro de Jiren del Drop DB01. Edición limitada, estilo streetwear anime y envíos a todo Colombia.',NULL,NULL,NULL,NULL,NULL,NULL,15,18,'es|15|18'),(164,NULL,NULL,NULL,NULL,NULL,149.0000,NULL,NULL,NULL,15,11,'15|11'),(165,NULL,NULL,NULL,NULL,NULL,65.0000,NULL,NULL,NULL,15,12,'15|12'),(166,NULL,NULL,NULL,NULL,NULL,129.0000,NULL,NULL,NULL,15,13,'15|13'),(167,NULL,'default',NULL,NULL,NULL,NULL,NULL,'2026-02-22',NULL,15,14,'default|15|14'),(168,NULL,'default',NULL,NULL,NULL,NULL,NULL,'2026-02-26',NULL,15,15,'default|15|15'),(169,NULL,'default',NULL,NULL,1,NULL,NULL,NULL,NULL,15,4,'default|15|4'),(170,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,17,5,'17|5'),(171,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,17,6,'17|6'),(172,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,17,7,'17|7'),(173,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,17,8,'default|17|8'),(174,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,17,26,'17|26'),(175,'es',NULL,'<p>Hoodie negro inspirado en <strong data-start=\"535\" data-end=\"587\">Beerus, el Dios de la Destrucci&oacute;n de Dragon Ball</strong>. Dise&ntilde;ado con un estilo anime moderno y gr&aacute;fico de alta calidad en la parte trasera. Ideal para fans del anime que buscan estilo, comodidad y personalidad en una sola prenda.</p>',NULL,NULL,NULL,NULL,NULL,NULL,17,9,'es|17|9'),(176,'es',NULL,'<p data-start=\"783\" data-end=\"1040\">Este hoodie exclusivo presenta un impresionante dise&ntilde;o de <strong data-start=\"841\" data-end=\"922\">Beerus (Bills), el Dios de la Destrucci&oacute;n del Universo 7 en Dragon Ball Super</strong>. Su dise&ntilde;o oscuro y poderoso resalta la esencia del personaje con un estilo urbano perfecto para fan&aacute;ticos del anime.</p>\r\n<p data-start=\"1042\" data-end=\"1252\">Fabricado con materiales c&oacute;modos y resistentes, este saco ofrece <strong data-start=\"1107\" data-end=\"1140\">calidez, durabilidad y estilo</strong> para uso diario. El estampado de alta calidad mantiene los colores vibrantes incluso despu&eacute;s de varios lavados.</p>\r\n<p data-start=\"1254\" data-end=\"1282\">Caracter&iacute;sticas principales:</p>\r\n<ul data-start=\"1284\" data-end=\"1496\">\r\n<li data-start=\"1284\" data-end=\"1328\">\r\n<p data-start=\"1286\" data-end=\"1328\">Dise&ntilde;o exclusivo de <strong data-start=\"1306\" data-end=\"1328\">Beerus Dragon Ball</strong></p>\r\n</li>\r\n<li data-start=\"1329\" data-end=\"1362\">\r\n<p data-start=\"1331\" data-end=\"1362\">Estampado anime de alta calidad</p>\r\n</li>\r\n<li data-start=\"1363\" data-end=\"1384\">\r\n<p data-start=\"1365\" data-end=\"1384\">Tela suave y c&oacute;moda</p>\r\n</li>\r\n<li data-start=\"1385\" data-end=\"1404\">\r\n<p data-start=\"1387\" data-end=\"1404\">Capucha ajustable</p>\r\n</li>\r\n<li data-start=\"1405\" data-end=\"1456\">\r\n<p data-start=\"1407\" data-end=\"1456\">Ideal para fans del anime, gamers y cultura otaku</p>\r\n</li>\r\n<li data-start=\"1457\" data-end=\"1496\">\r\n<p data-start=\"1459\" data-end=\"1496\">Perfecto para uso casual o streetwear</p>\r\n</li>\r\n</ul>\r\n<p data-start=\"1498\" data-end=\"1603\">Lleva contigo el poder del Dios de la Destrucci&oacute;n y destaca con un estilo &uacute;nico inspirado en Dragon Ball.</p>',NULL,NULL,NULL,NULL,NULL,NULL,17,10,'es|17|10'),(177,NULL,NULL,'30',NULL,NULL,NULL,NULL,NULL,NULL,17,19,'17|19'),(178,NULL,NULL,'25',NULL,NULL,NULL,NULL,NULL,NULL,17,20,'17|20'),(179,NULL,NULL,'5',NULL,NULL,NULL,NULL,NULL,NULL,17,21,'17|21'),(180,NULL,NULL,'0.6',NULL,NULL,NULL,NULL,NULL,NULL,17,22,'17|22'),(181,NULL,NULL,'DBZ-BEERUS-HOODIE-001',NULL,NULL,NULL,NULL,NULL,NULL,17,1,'17|1'),(182,'es',NULL,'Saco Hoodie Beerus Dragon Ball Super Power',NULL,NULL,NULL,NULL,NULL,NULL,17,2,'es|17|2'),(183,'es',NULL,'saco-hoodie-beerus-dragon-ball-super-power',NULL,NULL,NULL,NULL,NULL,NULL,17,3,'es|17|3'),(184,NULL,'default',NULL,NULL,1,NULL,NULL,NULL,NULL,17,4,'default|17|4'),(185,NULL,NULL,NULL,NULL,4,NULL,NULL,NULL,NULL,17,23,'17|23'),(186,NULL,NULL,NULL,NULL,8,NULL,NULL,NULL,NULL,17,24,'17|24'),(187,NULL,NULL,'001-BEERUS',NULL,NULL,NULL,NULL,NULL,NULL,17,27,'17|27'),(188,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,17,28,'default|17|28'),(189,'es',NULL,'Hoodie Beerus Dragon Ball Super | Saco Anime Negro',NULL,NULL,NULL,NULL,NULL,NULL,17,16,'es|17|16'),(190,'es',NULL,'beerus hoodie, saco dragon ball, hoodie anime, beerus dragon ball ropa, sudadera dragon ball, hoodie anime hombre',NULL,NULL,NULL,NULL,NULL,NULL,17,17,'es|17|17'),(191,'es',NULL,'Compra hoodie de Beerus Dragon Ball Super con diseño exclusivo anime. Saco negro cómodo y moderno para fans del anime y streetwear.',NULL,NULL,NULL,NULL,NULL,NULL,17,18,'es|17|18'),(192,NULL,NULL,NULL,NULL,NULL,120000.0000,NULL,NULL,NULL,17,11,'17|11'),(193,NULL,NULL,NULL,NULL,NULL,60000.0000,NULL,NULL,NULL,17,12,'17|12'),(194,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,17,13,'17|13'),(195,NULL,'default',NULL,NULL,NULL,NULL,NULL,NULL,NULL,17,14,'default|17|14'),(196,NULL,'default',NULL,NULL,NULL,NULL,NULL,NULL,NULL,17,15,'default|17|15'),(197,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,18,5,'18|5'),(198,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,18,6,'18|6'),(199,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,18,7,'18|7'),(200,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,18,8,'default|18|8'),(201,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,18,26,'18|26'),(202,'es',NULL,'<p>Camiseta gris con dise&ntilde;o exclusivo de <strong data-start=\"486\" data-end=\"544\">Beerus, el Dios de la Destrucci&oacute;n de Dragon Ball Super</strong>. Ideal para fans del anime que buscan una prenda c&oacute;moda con estilo urbano y gr&aacute;fico llamativo.</p>',NULL,NULL,NULL,NULL,NULL,NULL,18,9,'es|18|9'),(203,'es',NULL,'<p data-start=\"661\" data-end=\"923\">Esta camiseta presenta un dise&ntilde;o poderoso de <strong data-start=\"706\" data-end=\"724\">Beerus (Bills)</strong>, uno de los personajes m&aacute;s ic&oacute;nicos de <strong data-start=\"764\" data-end=\"785\">Dragon Ball Super</strong>. El arte en la parte trasera combina est&eacute;tica anime con un estilo streetwear moderno, resaltando la presencia del Dios de la Destrucci&oacute;n.</p>\r\n<p data-start=\"925\" data-end=\"1081\">Fabricada con tela c&oacute;moda y resistente, esta camiseta es perfecta para el uso diario, eventos de anime o simplemente para mostrar tu pasi&oacute;n por Dragon Ball.</p>\r\n<p data-start=\"1083\" data-end=\"1099\">Caracter&iacute;sticas:</p>\r\n<ul data-start=\"1101\" data-end=\"1322\">\r\n<li data-start=\"1101\" data-end=\"1145\">\r\n<p data-start=\"1103\" data-end=\"1145\">Dise&ntilde;o exclusivo de <strong data-start=\"1123\" data-end=\"1145\">Beerus Dragon Ball</strong></p>\r\n</li>\r\n<li data-start=\"1146\" data-end=\"1173\">\r\n<p data-start=\"1148\" data-end=\"1173\">Estampado de alta calidad</p>\r\n</li>\r\n<li data-start=\"1174\" data-end=\"1201\">\r\n<p data-start=\"1176\" data-end=\"1201\">Tela suave y transpirable</p>\r\n</li>\r\n<li data-start=\"1202\" data-end=\"1232\">\r\n<p data-start=\"1204\" data-end=\"1232\">Corte c&oacute;modo para uso diario</p>\r\n</li>\r\n<li data-start=\"1233\" data-end=\"1287\">\r\n<p data-start=\"1235\" data-end=\"1287\">Ideal para fans del anime, cultura geek y streetwear</p>\r\n</li>\r\n<li data-start=\"1288\" data-end=\"1322\">\r\n<p data-start=\"1290\" data-end=\"1322\">Dise&ntilde;o moderno con estilo urbano</p>\r\n</li>\r\n</ul>\r\n<p data-start=\"1324\" data-end=\"1415\">Una prenda imprescindible para cualquier fan de Dragon Ball que quiera destacar con estilo.</p>',NULL,NULL,NULL,NULL,NULL,NULL,18,10,'es|18|10'),(204,NULL,NULL,'30',NULL,NULL,NULL,NULL,NULL,NULL,18,19,'18|19'),(205,NULL,NULL,'25',NULL,NULL,NULL,NULL,NULL,NULL,18,20,'18|20'),(206,NULL,NULL,'3',NULL,NULL,NULL,NULL,NULL,NULL,18,21,'18|21'),(207,NULL,NULL,'0.3',NULL,NULL,NULL,NULL,NULL,NULL,18,22,'18|22'),(208,NULL,NULL,'DBZ-BEERUS-TSHIRT-002',NULL,NULL,NULL,NULL,NULL,NULL,18,1,'18|1'),(209,'es',NULL,'Camiseta Beerus Dragon Ball Super Power Anime',NULL,NULL,NULL,NULL,NULL,NULL,18,2,'es|18|2'),(210,'es',NULL,'camiseta-beerus-dragon-ball-super-power-anime',NULL,NULL,NULL,NULL,NULL,NULL,18,3,'es|18|3'),(211,NULL,'default',NULL,NULL,1,NULL,NULL,NULL,NULL,18,4,'default|18|4'),(212,NULL,NULL,NULL,NULL,5,NULL,NULL,NULL,NULL,18,23,'18|23'),(213,NULL,NULL,NULL,NULL,8,NULL,NULL,NULL,NULL,18,24,'18|24'),(214,NULL,NULL,'002-BEERUS',NULL,NULL,NULL,NULL,NULL,NULL,18,27,'18|27'),(215,NULL,'default',NULL,1,NULL,NULL,NULL,NULL,NULL,18,28,'default|18|28'),(216,'es',NULL,'Camiseta Beerus Dragon Ball Super | Camisa Anime',NULL,NULL,NULL,NULL,NULL,NULL,18,16,'es|18|16'),(217,'es',NULL,'camiseta beerus, camisa dragon ball, camiseta anime dragon ball, ropa dragon ball, beerus dragon ball camiseta, camisa anime hombre',NULL,NULL,NULL,NULL,NULL,NULL,18,17,'es|18|17'),(218,'es',NULL,'Compra camiseta de Beerus Dragon Ball Super con diseño anime exclusivo. Camisa cómoda y moderna para fans del anime y cultura geek.',NULL,NULL,NULL,NULL,NULL,NULL,18,18,'es|18|18'),(219,NULL,NULL,NULL,NULL,NULL,75000.0000,NULL,NULL,NULL,18,11,'18|11'),(220,NULL,NULL,NULL,NULL,NULL,30000.0000,NULL,NULL,NULL,18,12,'18|12'),(221,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,18,13,'18|13'),(222,NULL,'default',NULL,NULL,NULL,NULL,NULL,NULL,NULL,18,14,'default|18|14'),(223,NULL,'default',NULL,NULL,NULL,NULL,NULL,NULL,NULL,18,15,'default|18|15');
/*!40000 ALTER TABLE `product_attribute_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_bundle_option_products`
--

DROP TABLE IF EXISTS `product_bundle_option_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_bundle_option_products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `product_bundle_option_id` int unsigned NOT NULL,
  `qty` int NOT NULL DEFAULT '0',
  `is_user_defined` tinyint(1) NOT NULL DEFAULT '1',
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `bundle_option_products_product_id_bundle_option_id_unique` (`product_id`,`product_bundle_option_id`),
  KEY `product_bundle_option_products_product_bundle_option_id_foreign` (`product_bundle_option_id`),
  CONSTRAINT `product_bundle_option_products_product_bundle_option_id_foreign` FOREIGN KEY (`product_bundle_option_id`) REFERENCES `product_bundle_options` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_bundle_option_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_bundle_option_products`
--

LOCK TABLES `product_bundle_option_products` WRITE;
/*!40000 ALTER TABLE `product_bundle_option_products` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_bundle_option_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_bundle_option_translations`
--

DROP TABLE IF EXISTS `product_bundle_option_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_bundle_option_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `label` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_bundle_option_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_bundle_option_translations_option_id_locale_unique` (`product_bundle_option_id`,`locale`),
  UNIQUE KEY `bundle_option_translations_locale_label_bundle_option_id_unique` (`locale`,`label`,`product_bundle_option_id`),
  CONSTRAINT `product_bundle_option_translations_option_id_foreign` FOREIGN KEY (`product_bundle_option_id`) REFERENCES `product_bundle_options` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_bundle_option_translations`
--

LOCK TABLES `product_bundle_option_translations` WRITE;
/*!40000 ALTER TABLE `product_bundle_option_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_bundle_option_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_bundle_options`
--

DROP TABLE IF EXISTS `product_bundle_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_bundle_options` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `product_bundle_options_product_id_foreign` (`product_id`),
  CONSTRAINT `product_bundle_options_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_bundle_options`
--

LOCK TABLES `product_bundle_options` WRITE;
/*!40000 ALTER TABLE `product_bundle_options` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_bundle_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_categories`
--

DROP TABLE IF EXISTS `product_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_categories` (
  `product_id` int unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  UNIQUE KEY `product_categories_product_id_category_id_unique` (`product_id`,`category_id`),
  KEY `product_categories_category_id_foreign` (`category_id`),
  CONSTRAINT `product_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_categories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_categories`
--

LOCK TABLES `product_categories` WRITE;
/*!40000 ALTER TABLE `product_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_channels`
--

DROP TABLE IF EXISTS `product_channels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_channels` (
  `product_id` int unsigned NOT NULL,
  `channel_id` int unsigned NOT NULL,
  UNIQUE KEY `product_channels_product_id_channel_id_unique` (`product_id`,`channel_id`),
  KEY `product_channels_channel_id_foreign` (`channel_id`),
  CONSTRAINT `product_channels_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_channels_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_channels`
--

LOCK TABLES `product_channels` WRITE;
/*!40000 ALTER TABLE `product_channels` DISABLE KEYS */;
INSERT INTO `product_channels` VALUES (5,1),(12,1),(14,1),(15,1),(17,1),(18,1);
/*!40000 ALTER TABLE `product_channels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_cross_sells`
--

DROP TABLE IF EXISTS `product_cross_sells`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_cross_sells` (
  `parent_id` int unsigned NOT NULL,
  `child_id` int unsigned NOT NULL,
  UNIQUE KEY `product_cross_sells_parent_id_child_id_unique` (`parent_id`,`child_id`),
  KEY `product_cross_sells_child_id_foreign` (`child_id`),
  CONSTRAINT `product_cross_sells_child_id_foreign` FOREIGN KEY (`child_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_cross_sells_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_cross_sells`
--

LOCK TABLES `product_cross_sells` WRITE;
/*!40000 ALTER TABLE `product_cross_sells` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_cross_sells` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_customer_group_prices`
--

DROP TABLE IF EXISTS `product_customer_group_prices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_customer_group_prices` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `qty` int NOT NULL DEFAULT '0',
  `value_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `product_id` int unsigned NOT NULL,
  `customer_group_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `unique_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_customer_group_prices_unique_id_unique` (`unique_id`),
  KEY `product_customer_group_prices_product_id_foreign` (`product_id`),
  KEY `product_customer_group_prices_customer_group_id_foreign` (`customer_group_id`),
  CONSTRAINT `product_customer_group_prices_customer_group_id_foreign` FOREIGN KEY (`customer_group_id`) REFERENCES `customer_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_customer_group_prices_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_customer_group_prices`
--

LOCK TABLES `product_customer_group_prices` WRITE;
/*!40000 ALTER TABLE `product_customer_group_prices` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_customer_group_prices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_downloadable_link_translations`
--

DROP TABLE IF EXISTS `product_downloadable_link_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_downloadable_link_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_downloadable_link_id` int unsigned NOT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `link_translations_link_id_foreign` (`product_downloadable_link_id`),
  CONSTRAINT `link_translations_link_id_foreign` FOREIGN KEY (`product_downloadable_link_id`) REFERENCES `product_downloadable_links` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_downloadable_link_translations`
--

LOCK TABLES `product_downloadable_link_translations` WRITE;
/*!40000 ALTER TABLE `product_downloadable_link_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_downloadable_link_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_downloadable_links`
--

DROP TABLE IF EXISTS `product_downloadable_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_downloadable_links` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `sample_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sample_file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sample_file_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sample_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `downloads` int NOT NULL DEFAULT '0',
  `sort_order` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_downloadable_links_product_id_foreign` (`product_id`),
  CONSTRAINT `product_downloadable_links_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_downloadable_links`
--

LOCK TABLES `product_downloadable_links` WRITE;
/*!40000 ALTER TABLE `product_downloadable_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_downloadable_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_downloadable_sample_translations`
--

DROP TABLE IF EXISTS `product_downloadable_sample_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_downloadable_sample_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_downloadable_sample_id` int unsigned NOT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  KEY `sample_translations_sample_id_foreign` (`product_downloadable_sample_id`),
  CONSTRAINT `sample_translations_sample_id_foreign` FOREIGN KEY (`product_downloadable_sample_id`) REFERENCES `product_downloadable_samples` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_downloadable_sample_translations`
--

LOCK TABLES `product_downloadable_sample_translations` WRITE;
/*!40000 ALTER TABLE `product_downloadable_sample_translations` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_downloadable_sample_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_downloadable_samples`
--

DROP TABLE IF EXISTS `product_downloadable_samples`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_downloadable_samples` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_downloadable_samples_product_id_foreign` (`product_id`),
  CONSTRAINT `product_downloadable_samples_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_downloadable_samples`
--

LOCK TABLES `product_downloadable_samples` WRITE;
/*!40000 ALTER TABLE `product_downloadable_samples` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_downloadable_samples` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_flat`
--

DROP TABLE IF EXISTS `product_flat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_flat` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_number` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_description` text COLLATE utf8mb4_unicode_ci,
  `description` text COLLATE utf8mb4_unicode_ci,
  `url_key` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `new` tinyint(1) DEFAULT NULL,
  `featured` tinyint(1) DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `meta_title` text COLLATE utf8mb4_unicode_ci,
  `meta_keywords` text COLLATE utf8mb4_unicode_ci,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `price` decimal(12,4) DEFAULT NULL,
  `special_price` decimal(12,4) DEFAULT NULL,
  `special_price_from` date DEFAULT NULL,
  `special_price_to` date DEFAULT NULL,
  `weight` decimal(12,4) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attribute_family_id` int unsigned DEFAULT NULL,
  `product_id` int unsigned NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `parent_id` int unsigned DEFAULT NULL,
  `visible_individually` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_flat_unique_index` (`product_id`,`channel`,`locale`),
  KEY `product_flat_attribute_family_id_foreign` (`attribute_family_id`),
  KEY `product_flat_parent_id_foreign` (`parent_id`),
  CONSTRAINT `product_flat_attribute_family_id_foreign` FOREIGN KEY (`attribute_family_id`) REFERENCES `attribute_families` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `product_flat_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `product_flat` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_flat_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_flat`
--

LOCK TABLES `product_flat` WRITE;
/*!40000 ALTER TABLE `product_flat` DISABLE KEYS */;
INSERT INTO `product_flat` VALUES (5,'DB01','configurable','DB01-CMT-GOK','Camisa Esqueleto Beerus – Drop DB01','<p>Camisa esqueleto inspirada en Goku, dise&ntilde;ada para el Drop DB01.<br>Corte c&oacute;modo, tela suave y estampado de alta durabilidad.<br>Edici&oacute;n limitada para verdaderos fans del streetwear anime.</p>','<p>La energ&iacute;a del guerrero m&aacute;s ic&oacute;nico llega a tu outfit.</p>\r\n<p>Esta camisa esqueleto inspirada en Goku forma parte del Drop DB01,<br>una colecci&oacute;n limitada creada para quienes viven el streetwear con identidad.</p>\r\n<p>&bull; Tela ligera y transpirable &nbsp;<br>&bull; Estampado de alta resistencia al lavado &nbsp;<br>&bull; Corte moderno y c&oacute;modo para uso diario &nbsp;<br>&bull; Producci&oacute;n limitada por drop &nbsp;</p>\r\n<p>Una prenda pensada para destacar sin esfuerzo.<br>Cuando se agote, no vuelve en este drop.</p>','camisa-esqueleto-beerus-drop-db01',1,1,0,'Camisa Esqueleto Goku Drop DB01 | Streetwear Anime','camisa goku, ropa dragon ball, streetwear anime, camisa esqueleto anime, drop db01','Compra la camisa esqueleto de Goku del Drop DB01. Edición limitada, estilo streetwear anime y envío a todo Colombia.',NULL,NULL,NULL,NULL,NULL,'2026-02-18 22:11:46','es','default',1,5,'2026-02-18 22:42:37',NULL,1),(12,'DB01-variant-5-8','simple',NULL,'APP-DB01-CMT-GOK-NEG-M-V1','DB01-variant-5-8','DB01-variant-5-8','DB01-variant-5-8',NULL,NULL,1,NULL,NULL,NULL,65000.0000,NULL,NULL,NULL,1.0000,'2026-02-18 22:55:39','es','default',1,12,'2026-02-18 22:55:39',NULL,NULL),(14,'APP-DB01-CAM-GOK-NEG-M-V1','simple','DB01-CAM-GOK-NEG-M','Camisa Giren  Negra – Drop DB01','<p data-start=\"518\" data-end=\"648\">Camisa negra inspirada en Goku, parte del Drop DB01.<br data-start=\"570\" data-end=\"573\">Corte c&oacute;modo, tela suave y edici&oacute;n limitada para fans del streetwear anime.</p>','<p data-start=\"671\" data-end=\"768\">Eleva tu estilo con esta camisa negra inspirada en Goku, creada exclusivamente para el Drop DB01.</p>\r\n<p data-start=\"770\" data-end=\"940\">Dise&ntilde;ada para quienes viven el streetwear con identidad, esta prenda combina comodidad, resistencia y un estampado duradero que mantiene su intensidad lavado tras lavado.</p>\r\n<p data-start=\"942\" data-end=\"1068\">&bull; Tela suave y transpirable<br data-start=\"969\" data-end=\"972\">&bull; Corte moderno para uso diario<br data-start=\"1003\" data-end=\"1006\">&bull; Estampado de alta calidad<br data-start=\"1033\" data-end=\"1036\">&bull; Producci&oacute;n limitada por drop</p>\r\n<p data-start=\"1070\" data-end=\"1115\">Cuando se agote, no vuelve en esta colecci&oacute;n.</p>','camisa-giren-negra-drop-db01',1,1,1,'Camisa Goku Negra Drop DB01 | Streetwear Anime','camisa goku, ropa anime colombia, streetwear anime, camisa dragon ball negra, drop db01','Compra la camisa negra de Goku del Drop DB01. Edición limitada, estilo streetwear anime y envíos a todo Colombia.',89.0000,79.0000,'2026-02-22','2026-02-22',0.5000,'2026-02-20 00:23:45','es','default',1,14,'2026-02-20 00:36:10',NULL,1),(15,'APP-DB01-BUZ-JIR-NEG-M-V1','simple','DB01-BUZ-JIR-NEG-M','Buzo Jiren blanco – Drop DB01','<p>Buzo negro inspirado en Jiren, parte del Drop DB01.<br data-start=\"559\" data-end=\"562\">Comodidad premium, dise&ntilde;o streetwear y edici&oacute;n limitada.</p>','<p data-start=\"643\" data-end=\"709\">La fuerza silenciosa del guerrero m&aacute;s imponente llega a tu outfit.</p>\r\n<p data-start=\"711\" data-end=\"888\">Este buzo negro inspirado en Jiren fue creado para el Drop DB01, una colecci&oacute;n limitada pensada para quienes buscan presencia, comodidad y estilo streetwear con identidad anime.</p>\r\n<p data-start=\"890\" data-end=\"1049\">&bull; Tela gruesa y suave al tacto<br data-start=\"920\" data-end=\"923\">&bull; Interior c&aacute;lido ideal para clima fr&iacute;o o noches urbanas<br data-start=\"979\" data-end=\"982\">&bull; Estampado resistente al lavado<br data-start=\"1014\" data-end=\"1017\">&bull; Producci&oacute;n limitada por drop</p>\r\n<p data-start=\"1051\" data-end=\"1096\">Cuando se agote, no vuelve en esta colecci&oacute;n.</p>','buzo-jiren-blanco-drop-db01',1,1,1,'Buzo Jiren Negro Drop DB01 | Streetwear Anime','buzo jiren, ropa dragon ball, hoodie anime colombia, streetwear anime, drop db01','Compra el buzo negro de Jiren del Drop DB01. Edición limitada, estilo streetwear anime y envíos a todo Colombia.',149.0000,129.0000,'2026-02-22','2026-02-26',0.6000,'2026-02-20 00:44:45','es','default',1,15,'2026-02-20 00:59:33',NULL,1),(17,'DBZ-BEERUS-HOODIE-001','simple','001-BEERUS','Saco Hoodie Beerus Dragon Ball Super Power','<p>Hoodie negro inspirado en <strong data-start=\"535\" data-end=\"587\">Beerus, el Dios de la Destrucci&oacute;n de Dragon Ball</strong>. Dise&ntilde;ado con un estilo anime moderno y gr&aacute;fico de alta calidad en la parte trasera. Ideal para fans del anime que buscan estilo, comodidad y personalidad en una sola prenda.</p>','<p data-start=\"783\" data-end=\"1040\">Este hoodie exclusivo presenta un impresionante dise&ntilde;o de <strong data-start=\"841\" data-end=\"922\">Beerus (Bills), el Dios de la Destrucci&oacute;n del Universo 7 en Dragon Ball Super</strong>. Su dise&ntilde;o oscuro y poderoso resalta la esencia del personaje con un estilo urbano perfecto para fan&aacute;ticos del anime.</p>\r\n<p data-start=\"1042\" data-end=\"1252\">Fabricado con materiales c&oacute;modos y resistentes, este saco ofrece <strong data-start=\"1107\" data-end=\"1140\">calidez, durabilidad y estilo</strong> para uso diario. El estampado de alta calidad mantiene los colores vibrantes incluso despu&eacute;s de varios lavados.</p>\r\n<p data-start=\"1254\" data-end=\"1282\">Caracter&iacute;sticas principales:</p>\r\n<ul data-start=\"1284\" data-end=\"1496\">\r\n<li data-start=\"1284\" data-end=\"1328\">\r\n<p data-start=\"1286\" data-end=\"1328\">Dise&ntilde;o exclusivo de <strong data-start=\"1306\" data-end=\"1328\">Beerus Dragon Ball</strong></p>\r\n</li>\r\n<li data-start=\"1329\" data-end=\"1362\">\r\n<p data-start=\"1331\" data-end=\"1362\">Estampado anime de alta calidad</p>\r\n</li>\r\n<li data-start=\"1363\" data-end=\"1384\">\r\n<p data-start=\"1365\" data-end=\"1384\">Tela suave y c&oacute;moda</p>\r\n</li>\r\n<li data-start=\"1385\" data-end=\"1404\">\r\n<p data-start=\"1387\" data-end=\"1404\">Capucha ajustable</p>\r\n</li>\r\n<li data-start=\"1405\" data-end=\"1456\">\r\n<p data-start=\"1407\" data-end=\"1456\">Ideal para fans del anime, gamers y cultura otaku</p>\r\n</li>\r\n<li data-start=\"1457\" data-end=\"1496\">\r\n<p data-start=\"1459\" data-end=\"1496\">Perfecto para uso casual o streetwear</p>\r\n</li>\r\n</ul>\r\n<p data-start=\"1498\" data-end=\"1603\">Lleva contigo el poder del Dios de la Destrucci&oacute;n y destaca con un estilo &uacute;nico inspirado en Dragon Ball.</p>','saco-hoodie-beerus-dragon-ball-super-power',1,1,1,'Hoodie Beerus Dragon Ball Super | Saco Anime Negro','beerus hoodie, saco dragon ball, hoodie anime, beerus dragon ball ropa, sudadera dragon ball, hoodie anime hombre','Compra hoodie de Beerus Dragon Ball Super con diseño exclusivo anime. Saco negro cómodo y moderno para fans del anime y streetwear.',120000.0000,NULL,NULL,NULL,0.6000,'2026-03-04 07:00:25','es','default',1,17,'2026-03-04 07:05:50',NULL,1),(18,'DBZ-BEERUS-TSHIRT-002','simple','002-BEERUS','Camiseta Beerus Dragon Ball Super Power Anime','<p>Camiseta gris con dise&ntilde;o exclusivo de <strong data-start=\"486\" data-end=\"544\">Beerus, el Dios de la Destrucci&oacute;n de Dragon Ball Super</strong>. Ideal para fans del anime que buscan una prenda c&oacute;moda con estilo urbano y gr&aacute;fico llamativo.</p>','<p data-start=\"661\" data-end=\"923\">Esta camiseta presenta un dise&ntilde;o poderoso de <strong data-start=\"706\" data-end=\"724\">Beerus (Bills)</strong>, uno de los personajes m&aacute;s ic&oacute;nicos de <strong data-start=\"764\" data-end=\"785\">Dragon Ball Super</strong>. El arte en la parte trasera combina est&eacute;tica anime con un estilo streetwear moderno, resaltando la presencia del Dios de la Destrucci&oacute;n.</p>\r\n<p data-start=\"925\" data-end=\"1081\">Fabricada con tela c&oacute;moda y resistente, esta camiseta es perfecta para el uso diario, eventos de anime o simplemente para mostrar tu pasi&oacute;n por Dragon Ball.</p>\r\n<p data-start=\"1083\" data-end=\"1099\">Caracter&iacute;sticas:</p>\r\n<ul data-start=\"1101\" data-end=\"1322\">\r\n<li data-start=\"1101\" data-end=\"1145\">\r\n<p data-start=\"1103\" data-end=\"1145\">Dise&ntilde;o exclusivo de <strong data-start=\"1123\" data-end=\"1145\">Beerus Dragon Ball</strong></p>\r\n</li>\r\n<li data-start=\"1146\" data-end=\"1173\">\r\n<p data-start=\"1148\" data-end=\"1173\">Estampado de alta calidad</p>\r\n</li>\r\n<li data-start=\"1174\" data-end=\"1201\">\r\n<p data-start=\"1176\" data-end=\"1201\">Tela suave y transpirable</p>\r\n</li>\r\n<li data-start=\"1202\" data-end=\"1232\">\r\n<p data-start=\"1204\" data-end=\"1232\">Corte c&oacute;modo para uso diario</p>\r\n</li>\r\n<li data-start=\"1233\" data-end=\"1287\">\r\n<p data-start=\"1235\" data-end=\"1287\">Ideal para fans del anime, cultura geek y streetwear</p>\r\n</li>\r\n<li data-start=\"1288\" data-end=\"1322\">\r\n<p data-start=\"1290\" data-end=\"1322\">Dise&ntilde;o moderno con estilo urbano</p>\r\n</li>\r\n</ul>\r\n<p data-start=\"1324\" data-end=\"1415\">Una prenda imprescindible para cualquier fan de Dragon Ball que quiera destacar con estilo.</p>','camiseta-beerus-dragon-ball-super-power-anime',1,1,1,'Camiseta Beerus Dragon Ball Super | Camisa Anime','camiseta beerus, camisa dragon ball, camiseta anime dragon ball, ropa dragon ball, beerus dragon ball camiseta, camisa anime hombre','Compra camiseta de Beerus Dragon Ball Super con diseño anime exclusivo. Camisa cómoda y moderna para fans del anime y cultura geek.',75000.0000,NULL,NULL,NULL,0.3000,'2026-03-04 07:10:54','es','default',1,18,'2026-03-04 07:13:38',NULL,1);
/*!40000 ALTER TABLE `product_flat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_grouped_products`
--

DROP TABLE IF EXISTS `product_grouped_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_grouped_products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `associated_product_id` int unsigned NOT NULL,
  `qty` int NOT NULL DEFAULT '0',
  `sort_order` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_grouped_products_product_id_associated_product_id_unique` (`product_id`,`associated_product_id`),
  KEY `product_grouped_products_associated_product_id_foreign` (`associated_product_id`),
  CONSTRAINT `product_grouped_products_associated_product_id_foreign` FOREIGN KEY (`associated_product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_grouped_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_grouped_products`
--

LOCK TABLES `product_grouped_products` WRITE;
/*!40000 ALTER TABLE `product_grouped_products` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_grouped_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_images` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` int unsigned NOT NULL,
  `position` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `product_images_product_id_foreign` (`product_id`),
  CONSTRAINT `product_images_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_images`
--

LOCK TABLES `product_images` WRITE;
/*!40000 ALTER TABLE `product_images` DISABLE KEYS */;
INSERT INTO `product_images` VALUES (1,'images','product/5/b5VxcDfnjlhFOCLDS04hS6JmuWGPAw3bsRrN2IdE.webp',5,1),(2,'images','product/5/b2UJfcHPTo94GmXsxDzBNjr3cksRpgjD0oDAePdg.webp',5,2),(3,'images','product/12/gIrZSjVseR5DFy1JHWY3cdTMQhnHY3obnq1x5VQO.webp',12,1),(4,'images','product/14/z6ngtxop8QIDKUNMEjJZnGSvTFqUVY0XS82b7KU0.webp',14,1),(5,'images','product/14/9wKBXkONJVlo7HkJ4d4LuBMYtc1nkvLSs0CVZH7P.webp',14,2),(6,'images','product/15/4290AgsiCKPlWEoZ40lMAltGN9vAEgtLvHNRIKUw.webp',15,1),(7,'images','product/15/H8430Tb71qIOdJKMkPIT81R12FXXWKI7qhlq83Wy.webp',15,2),(8,'images','product/15/JCsYpkWxNmYr9WuOU3FDWZijnCWYaAu9WUos9epe.webp',15,3),(9,'images','product/17/s57tzuamKQHAuCRkZaM9hxfHPQAFZTMfueQhXLyS.webp',17,1),(10,'images','product/17/r59Q0XsyG516drNp8YYqRcetDoyO7MO5zAV5T1a0.webp',17,2),(11,'images','product/18/ny0FSXtrVrveJsNBkXc6equ3B81NNDRqVKkv45yg.webp',18,1),(12,'images','product/18/aqyzSXCH39y7m7zTYUwiMzvwCMVleUKDiw11EBwk.webp',18,2);
/*!40000 ALTER TABLE `product_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_inventories`
--

DROP TABLE IF EXISTS `product_inventories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_inventories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `qty` int NOT NULL DEFAULT '0',
  `product_id` int unsigned NOT NULL,
  `vendor_id` int NOT NULL DEFAULT '0',
  `inventory_source_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_source_vendor_index_unique` (`product_id`,`inventory_source_id`,`vendor_id`),
  KEY `product_inventories_inventory_source_id_foreign` (`inventory_source_id`),
  CONSTRAINT `product_inventories_inventory_source_id_foreign` FOREIGN KEY (`inventory_source_id`) REFERENCES `inventory_sources` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_inventories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_inventories`
--

LOCK TABLES `product_inventories` WRITE;
/*!40000 ALTER TABLE `product_inventories` DISABLE KEYS */;
INSERT INTO `product_inventories` VALUES (2,5,12,0,1),(3,30,14,0,1),(4,20,15,0,1),(5,50,17,0,1),(6,20,18,0,1);
/*!40000 ALTER TABLE `product_inventories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_inventory_indices`
--

DROP TABLE IF EXISTS `product_inventory_indices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_inventory_indices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `qty` int NOT NULL DEFAULT '0',
  `product_id` int unsigned NOT NULL,
  `channel_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_inventory_indices_product_id_channel_id_unique` (`product_id`,`channel_id`),
  KEY `product_inventory_indices_channel_id_foreign` (`channel_id`),
  CONSTRAINT `product_inventory_indices_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_inventory_indices_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_inventory_indices`
--

LOCK TABLES `product_inventory_indices` WRITE;
/*!40000 ALTER TABLE `product_inventory_indices` DISABLE KEYS */;
INSERT INTO `product_inventory_indices` VALUES (2,0,5,1,NULL,NULL),(3,5,12,1,NULL,NULL),(4,30,14,1,NULL,NULL),(5,20,15,1,NULL,NULL),(6,50,17,1,NULL,NULL),(7,20,18,1,NULL,NULL);
/*!40000 ALTER TABLE `product_inventory_indices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_ordered_inventories`
--

DROP TABLE IF EXISTS `product_ordered_inventories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_ordered_inventories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `qty` int NOT NULL DEFAULT '0',
  `product_id` int unsigned NOT NULL,
  `channel_id` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_ordered_inventories_product_id_channel_id_unique` (`product_id`,`channel_id`),
  KEY `product_ordered_inventories_channel_id_foreign` (`channel_id`),
  CONSTRAINT `product_ordered_inventories_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_ordered_inventories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_ordered_inventories`
--

LOCK TABLES `product_ordered_inventories` WRITE;
/*!40000 ALTER TABLE `product_ordered_inventories` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_ordered_inventories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_price_indices`
--

DROP TABLE IF EXISTS `product_price_indices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_price_indices` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `customer_group_id` int unsigned DEFAULT NULL,
  `channel_id` int unsigned NOT NULL DEFAULT '1',
  `min_price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `regular_min_price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `max_price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `regular_max_price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `price_indices_product_id_customer_group_id_channel_id_unique` (`product_id`,`customer_group_id`,`channel_id`),
  KEY `product_price_indices_channel_id_foreign` (`channel_id`),
  KEY `product_price_indices_customer_group_id_foreign` (`customer_group_id`),
  CONSTRAINT `product_price_indices_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_price_indices_customer_group_id_foreign` FOREIGN KEY (`customer_group_id`) REFERENCES `customer_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_price_indices_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_price_indices`
--

LOCK TABLES `product_price_indices` WRITE;
/*!40000 ALTER TABLE `product_price_indices` DISABLE KEYS */;
INSERT INTO `product_price_indices` VALUES (4,5,1,1,65000.0000,65000.0000,65000.0000,65000.0000,NULL,'2026-02-19 03:55:39'),(5,5,2,1,65000.0000,65000.0000,65000.0000,65000.0000,NULL,'2026-02-19 03:55:39'),(6,5,3,1,65000.0000,65000.0000,65000.0000,65000.0000,NULL,'2026-02-19 03:55:39'),(7,12,1,1,65000.0000,65000.0000,65000.0000,65000.0000,NULL,NULL),(8,12,2,1,65000.0000,65000.0000,65000.0000,65000.0000,NULL,NULL),(9,12,3,1,65000.0000,65000.0000,65000.0000,65000.0000,NULL,NULL),(10,14,1,1,89.0000,89.0000,89.0000,89.0000,NULL,NULL),(11,14,2,1,89.0000,89.0000,89.0000,89.0000,NULL,NULL),(12,14,3,1,89.0000,89.0000,89.0000,89.0000,NULL,NULL),(13,15,1,1,149.0000,149.0000,149.0000,149.0000,NULL,NULL),(14,15,2,1,149.0000,149.0000,149.0000,149.0000,NULL,NULL),(15,15,3,1,149.0000,149.0000,149.0000,149.0000,NULL,NULL),(16,17,1,1,120000.0000,120000.0000,120000.0000,120000.0000,NULL,NULL),(17,17,2,1,120000.0000,120000.0000,120000.0000,120000.0000,NULL,NULL),(18,17,3,1,120000.0000,120000.0000,120000.0000,120000.0000,NULL,NULL),(19,18,1,1,75000.0000,75000.0000,75000.0000,75000.0000,NULL,NULL),(20,18,2,1,75000.0000,75000.0000,75000.0000,75000.0000,NULL,NULL),(21,18,3,1,75000.0000,75000.0000,75000.0000,75000.0000,NULL,NULL);
/*!40000 ALTER TABLE `product_price_indices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_relations`
--

DROP TABLE IF EXISTS `product_relations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_relations` (
  `parent_id` int unsigned NOT NULL,
  `child_id` int unsigned NOT NULL,
  UNIQUE KEY `product_relations_parent_id_child_id_unique` (`parent_id`,`child_id`),
  KEY `product_relations_child_id_foreign` (`child_id`),
  CONSTRAINT `product_relations_child_id_foreign` FOREIGN KEY (`child_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_relations_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_relations`
--

LOCK TABLES `product_relations` WRITE;
/*!40000 ALTER TABLE `product_relations` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_relations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_review_attachments`
--

DROP TABLE IF EXISTS `product_review_attachments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_review_attachments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `review_id` int unsigned NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'image',
  `mime_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `product_review_images_review_id_foreign` (`review_id`),
  CONSTRAINT `product_review_images_review_id_foreign` FOREIGN KEY (`review_id`) REFERENCES `product_reviews` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_review_attachments`
--

LOCK TABLES `product_review_attachments` WRITE;
/*!40000 ALTER TABLE `product_review_attachments` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_review_attachments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_reviews`
--

DROP TABLE IF EXISTS `product_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_reviews` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` int NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_id` int unsigned NOT NULL,
  `customer_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_reviews_product_id_foreign` (`product_id`),
  CONSTRAINT `product_reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_reviews`
--

LOCK TABLES `product_reviews` WRITE;
/*!40000 ALTER TABLE `product_reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_super_attributes`
--

DROP TABLE IF EXISTS `product_super_attributes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_super_attributes` (
  `product_id` int unsigned NOT NULL,
  `attribute_id` int unsigned NOT NULL,
  UNIQUE KEY `product_super_attributes_product_id_attribute_id_unique` (`product_id`,`attribute_id`),
  KEY `product_super_attributes_attribute_id_foreign` (`attribute_id`),
  CONSTRAINT `product_super_attributes_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `product_super_attributes_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_super_attributes`
--

LOCK TABLES `product_super_attributes` WRITE;
/*!40000 ALTER TABLE `product_super_attributes` DISABLE KEYS */;
INSERT INTO `product_super_attributes` VALUES (5,23),(5,24);
/*!40000 ALTER TABLE `product_super_attributes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_up_sells`
--

DROP TABLE IF EXISTS `product_up_sells`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_up_sells` (
  `parent_id` int unsigned NOT NULL,
  `child_id` int unsigned NOT NULL,
  UNIQUE KEY `product_up_sells_parent_id_child_id_unique` (`parent_id`,`child_id`),
  KEY `product_up_sells_child_id_foreign` (`child_id`),
  CONSTRAINT `product_up_sells_child_id_foreign` FOREIGN KEY (`child_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  CONSTRAINT `product_up_sells_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_up_sells`
--

LOCK TABLES `product_up_sells` WRITE;
/*!40000 ALTER TABLE `product_up_sells` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_up_sells` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_videos`
--

DROP TABLE IF EXISTS `product_videos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_videos` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `product_videos_product_id_foreign` (`product_id`),
  CONSTRAINT `product_videos_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_videos`
--

LOCK TABLES `product_videos` WRITE;
/*!40000 ALTER TABLE `product_videos` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_videos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `parent_id` int unsigned DEFAULT NULL,
  `attribute_family_id` int unsigned DEFAULT NULL,
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_sku_unique` (`sku`),
  KEY `products_attribute_family_id_foreign` (`attribute_family_id`),
  KEY `products_parent_id_foreign` (`parent_id`),
  CONSTRAINT `products_attribute_family_id_foreign` FOREIGN KEY (`attribute_family_id`) REFERENCES `attribute_families` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `products_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (5,'DB01','configurable',NULL,1,NULL,'2026-02-19 03:11:46','2026-02-19 03:11:46'),(12,'DB01-variant-5-8','simple',5,1,NULL,'2026-02-19 03:55:39','2026-02-19 03:55:39'),(14,'APP-DB01-CAM-GOK-NEG-M-V1','simple',NULL,1,NULL,'2026-02-20 05:23:45','2026-02-20 05:36:09'),(15,'APP-DB01-BUZ-JIR-NEG-M-V1','simple',NULL,1,NULL,'2026-02-20 05:44:45','2026-02-20 05:49:59'),(17,'DBZ-BEERUS-HOODIE-001','simple',NULL,1,NULL,'2026-03-04 12:00:24','2026-03-04 12:05:50'),(18,'DBZ-BEERUS-TSHIRT-002','simple',NULL,1,NULL,'2026-03-04 12:10:54','2026-03-04 12:13:38');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refund_items`
--

DROP TABLE IF EXISTS `refund_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refund_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` int unsigned DEFAULT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `tax_amount` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount` decimal(12,4) DEFAULT '0.0000',
  `discount_percent` decimal(12,4) DEFAULT '0.0000',
  `discount_amount` decimal(12,4) DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `product_id` int unsigned DEFAULT NULL,
  `product_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_item_id` int unsigned DEFAULT NULL,
  `refund_id` int unsigned DEFAULT NULL,
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `refund_items_parent_id_foreign` (`parent_id`),
  KEY `refund_items_order_item_id_foreign` (`order_item_id`),
  KEY `refund_items_refund_id_foreign` (`refund_id`),
  CONSTRAINT `refund_items_order_item_id_foreign` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`) ON DELETE CASCADE,
  CONSTRAINT `refund_items_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `refund_items` (`id`) ON DELETE CASCADE,
  CONSTRAINT `refund_items_refund_id_foreign` FOREIGN KEY (`refund_id`) REFERENCES `refunds` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refund_items`
--

LOCK TABLES `refund_items` WRITE;
/*!40000 ALTER TABLE `refund_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `refund_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refunds`
--

DROP TABLE IF EXISTS `refunds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refunds` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `increment_id` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_sent` tinyint(1) NOT NULL DEFAULT '0',
  `total_qty` int DEFAULT NULL,
  `base_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `channel_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_currency_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `adjustment_refund` decimal(12,4) DEFAULT '0.0000',
  `base_adjustment_refund` decimal(12,4) DEFAULT '0.0000',
  `adjustment_fee` decimal(12,4) DEFAULT '0.0000',
  `base_adjustment_fee` decimal(12,4) DEFAULT '0.0000',
  `sub_total` decimal(12,4) DEFAULT '0.0000',
  `base_sub_total` decimal(12,4) DEFAULT '0.0000',
  `grand_total` decimal(12,4) DEFAULT '0.0000',
  `base_grand_total` decimal(12,4) DEFAULT '0.0000',
  `shipping_amount` decimal(12,4) DEFAULT '0.0000',
  `base_shipping_amount` decimal(12,4) DEFAULT '0.0000',
  `tax_amount` decimal(12,4) DEFAULT '0.0000',
  `base_tax_amount` decimal(12,4) DEFAULT '0.0000',
  `discount_percent` decimal(12,4) DEFAULT '0.0000',
  `discount_amount` decimal(12,4) DEFAULT '0.0000',
  `base_discount_amount` decimal(12,4) DEFAULT '0.0000',
  `shipping_tax_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_tax_amount` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `sub_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_sub_total_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `shipping_amount_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_shipping_amount_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `order_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `refunds_order_id_foreign` (`order_id`),
  CONSTRAINT `refunds_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refunds`
--

LOCK TABLES `refunds` WRITE;
/*!40000 ALTER TABLE `refunds` DISABLE KEYS */;
/*!40000 ALTER TABLE `refunds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permission_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `permissions` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Administrador','Los usuarios con este rol tendrán acceso a todo','all',NULL,NULL,NULL);
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `search_synonyms`
--

DROP TABLE IF EXISTS `search_synonyms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `search_synonyms` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `terms` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `search_synonyms`
--

LOCK TABLES `search_synonyms` WRITE;
/*!40000 ALTER TABLE `search_synonyms` DISABLE KEYS */;
/*!40000 ALTER TABLE `search_synonyms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `search_terms`
--

DROP TABLE IF EXISTS `search_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `search_terms` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `term` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `results` int NOT NULL DEFAULT '0',
  `uses` int NOT NULL DEFAULT '0',
  `redirect_url` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_in_suggested_terms` tinyint(1) NOT NULL DEFAULT '0',
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `channel_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `search_terms_channel_id_foreign` (`channel_id`),
  CONSTRAINT `search_terms_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `search_terms`
--

LOCK TABLES `search_terms` WRITE;
/*!40000 ALTER TABLE `search_terms` DISABLE KEYS */;
INSERT INTO `search_terms` VALUES (1,'resilient',1,3,NULL,0,'es',1,'2026-02-11 07:00:47','2026-02-11 07:02:38'),(2,'dragon ball',0,1,NULL,0,'es',1,'2026-02-19 07:27:32','2026-02-19 07:27:32'),(3,'jiren',1,1,NULL,0,'es',1,'2026-03-04 11:54:57','2026-03-04 11:54:57');
/*!40000 ALTER TABLE `search_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipment_items`
--

DROP TABLE IF EXISTS `shipment_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipment_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `weight` int DEFAULT NULL,
  `price` decimal(12,4) DEFAULT '0.0000',
  `base_price` decimal(12,4) DEFAULT '0.0000',
  `total` decimal(12,4) DEFAULT '0.0000',
  `base_total` decimal(12,4) DEFAULT '0.0000',
  `price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `base_price_incl_tax` decimal(12,4) NOT NULL DEFAULT '0.0000',
  `product_id` int unsigned DEFAULT NULL,
  `product_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_item_id` int unsigned DEFAULT NULL,
  `shipment_id` int unsigned NOT NULL,
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `shipment_items_shipment_id_foreign` (`shipment_id`),
  CONSTRAINT `shipment_items_shipment_id_foreign` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipment_items`
--

LOCK TABLES `shipment_items` WRITE;
/*!40000 ALTER TABLE `shipment_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `shipment_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipments`
--

DROP TABLE IF EXISTS `shipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shipments` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_qty` int DEFAULT NULL,
  `total_weight` int DEFAULT NULL,
  `carrier_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `carrier_title` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `track_number` text COLLATE utf8mb4_unicode_ci,
  `email_sent` tinyint(1) NOT NULL DEFAULT '0',
  `customer_id` int unsigned DEFAULT NULL,
  `customer_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_id` int unsigned NOT NULL,
  `order_address_id` int unsigned DEFAULT NULL,
  `inventory_source_id` int unsigned DEFAULT NULL,
  `inventory_source_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `shipments_order_id_foreign` (`order_id`),
  KEY `shipments_inventory_source_id_foreign` (`inventory_source_id`),
  CONSTRAINT `shipments_inventory_source_id_foreign` FOREIGN KEY (`inventory_source_id`) REFERENCES `inventory_sources` (`id`) ON DELETE SET NULL,
  CONSTRAINT `shipments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipments`
--

LOCK TABLES `shipments` WRITE;
/*!40000 ALTER TABLE `shipments` DISABLE KEYS */;
/*!40000 ALTER TABLE `shipments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sitemaps`
--

DROP TABLE IF EXISTS `sitemaps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sitemaps` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `file_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `generated_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sitemaps`
--

LOCK TABLES `sitemaps` WRITE;
/*!40000 ALTER TABLE `sitemaps` DISABLE KEYS */;
/*!40000 ALTER TABLE `sitemaps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subscribers_list`
--

DROP TABLE IF EXISTS `subscribers_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subscribers_list` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_subscribed` tinyint(1) NOT NULL DEFAULT '0',
  `token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_id` int unsigned DEFAULT NULL,
  `channel_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `subscribers_list_customer_id_foreign` (`customer_id`),
  KEY `subscribers_list_channel_id_foreign` (`channel_id`),
  CONSTRAINT `subscribers_list_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `subscribers_list_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subscribers_list`
--

LOCK TABLES `subscribers_list` WRITE;
/*!40000 ALTER TABLE `subscribers_list` DISABLE KEYS */;
/*!40000 ALTER TABLE `subscribers_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tax_categories`
--

DROP TABLE IF EXISTS `tax_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tax_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tax_categories_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tax_categories`
--

LOCK TABLES `tax_categories` WRITE;
/*!40000 ALTER TABLE `tax_categories` DISABLE KEYS */;
INSERT INTO `tax_categories` VALUES (1,'Iva-Nac','IVA','impuestos colombia','2026-02-20 05:58:27','2026-02-20 05:58:27');
/*!40000 ALTER TABLE `tax_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tax_categories_tax_rates`
--

DROP TABLE IF EXISTS `tax_categories_tax_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tax_categories_tax_rates` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tax_category_id` int unsigned NOT NULL,
  `tax_rate_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tax_map_index_unique` (`tax_category_id`,`tax_rate_id`),
  KEY `tax_categories_tax_rates_tax_rate_id_foreign` (`tax_rate_id`),
  CONSTRAINT `tax_categories_tax_rates_tax_category_id_foreign` FOREIGN KEY (`tax_category_id`) REFERENCES `tax_categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tax_categories_tax_rates_tax_rate_id_foreign` FOREIGN KEY (`tax_rate_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tax_categories_tax_rates`
--

LOCK TABLES `tax_categories_tax_rates` WRITE;
/*!40000 ALTER TABLE `tax_categories_tax_rates` DISABLE KEYS */;
INSERT INTO `tax_categories_tax_rates` VALUES (1,1,1,NULL,NULL);
/*!40000 ALTER TABLE `tax_categories_tax_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tax_rates`
--

DROP TABLE IF EXISTS `tax_rates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tax_rates` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `identifier` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_zip` tinyint(1) NOT NULL DEFAULT '0',
  `zip_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_from` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip_to` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `country` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tax_rate` decimal(12,4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tax_rates_identifier_unique` (`identifier`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tax_rates`
--

LOCK TABLES `tax_rates` WRITE;
/*!40000 ALTER TABLE `tax_rates` DISABLE KEYS */;
INSERT INTO `tax_rates` VALUES (1,'IVA',0,'',NULL,NULL,'','CO',19.0000,'2026-02-20 05:57:40','2026-02-20 05:57:40');
/*!40000 ALTER TABLE `tax_rates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `theme_customization_translations`
--

DROP TABLE IF EXISTS `theme_customization_translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `theme_customization_translations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `theme_customization_id` int unsigned NOT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` json NOT NULL,
  PRIMARY KEY (`id`),
  KEY `theme_customization_translations_theme_customization_id_foreign` (`theme_customization_id`),
  CONSTRAINT `theme_customization_translations_theme_customization_id_foreign` FOREIGN KEY (`theme_customization_id`) REFERENCES `theme_customizations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `theme_customization_translations`
--

LOCK TABLES `theme_customization_translations` WRITE;
/*!40000 ALTER TABLE `theme_customization_translations` DISABLE KEYS */;
INSERT INTO `theme_customization_translations` VALUES (1,1,'es','{\"images\": [{\"link\": \"\", \"image\": \"storage/theme/1/o8CS5WpqHK6bYhaAgBz9A8wjdrbITbQPhUrMBEr6.webp\", \"title\": \"Hero2\"}, {\"link\": \"\", \"image\": \"storage/theme/1/hqb8HaMylgFxMsyXY4eTcTJtW7C7MfO1xarnN7Jh.webp\", \"title\": \"Hero3\"}, {\"link\": \"\", \"image\": \"storage/theme/1/cSwPFa11qseOWIOIfrhDYrPywiy36pZoiwl7OAwg.webp\", \"title\": \"Hero1\"}]}'),(3,3,'es','{\"filters\": {\"sort\": \"asc\", \"limit\": 10, \"parent_id\": 1}}'),(4,4,'es','{\"title\": \"Nuevos Productos\", \"filters\": {\"new\": 1, \"sort\": \"asc\", \"limit\": 10}}'),(5,5,'es','{\"css\": \"/* ============================= */\\r\\n/* Section Base */\\r\\n/* ============================= */\\r\\n\\r\\n.top-collection {\\r\\n  padding: 140px 24px;\\r\\n  background: #ffffff;\\r\\n}\\r\\n\\r\\n.container {\\r\\n  max-width: 1280px;\\r\\n  margin: 0 auto;\\r\\n}\\r\\n\\r\\n/* ============================= */\\r\\n/* Header */\\r\\n/* ============================= */\\r\\n\\r\\n.top-collection-header {\\r\\n  display: flex;\\r\\n  align-items: flex-end;\\r\\n  justify-content: space-between;\\r\\n  gap: 40px;\\r\\n  margin-bottom: 80px;\\r\\n}\\r\\n\\r\\n.eyebrow {\\r\\n  font-size: 12px;\\r\\n  letter-spacing: 0.14em;\\r\\n  text-transform: uppercase;\\r\\n  color: #86868b;\\r\\n  font-weight: 500;\\r\\n  margin-bottom: 18px;\\r\\n}\\r\\n\\r\\n.top-collection-headline h2 {\\r\\n  font-size: 52px;\\r\\n  line-height: 1.05;\\r\\n  font-weight: 600;\\r\\n  letter-spacing: -0.025em;\\r\\n  color: #1d1d1f;\\r\\n  margin-bottom: 18px;\\r\\n}\\r\\n\\r\\n.subhead {\\r\\n  font-size: 20px;\\r\\n  line-height: 1.6;\\r\\n  color: #424245;\\r\\n  max-width: 600px;\\r\\n}\\r\\n\\r\\n.link-cta {\\r\\n  font-size: 16px;\\r\\n  font-weight: 500;\\r\\n  color: #1d1d1f;\\r\\n  text-decoration: none;\\r\\n  transition: opacity 0.2s ease;\\r\\n  white-space: nowrap;\\r\\n}\\r\\n\\r\\n.link-cta:hover {\\r\\n  opacity: 0.6;\\r\\n}\\r\\n\\r\\n/* ============================= */\\r\\n/* Grid */\\r\\n/* ============================= */\\r\\n\\r\\n.top-collection-grid {\\r\\n  display: grid;\\r\\n  grid-template-columns: repeat(3, 1fr);\\r\\n  gap: 48px 40px;\\r\\n}\\r\\n\\r\\n/* ============================= */\\r\\n/* Cards */\\r\\n/* ============================= */\\r\\n\\r\\n.collection-card {\\r\\n  text-decoration: none;\\r\\n  color: inherit;\\r\\n  transition: transform 0.3s ease;\\r\\n}\\r\\n\\r\\n.collection-card:hover {\\r\\n  transform: translateY(-6px);\\r\\n}\\r\\n\\r\\n.collection-media {\\r\\n  margin: 0 0 20px 0;\\r\\n  overflow: hidden;\\r\\n  border-radius: 24px;\\r\\n  background: #f5f5f7;\\r\\n}\\r\\n\\r\\n.collection-media img {\\r\\n  width: 100%;\\r\\n  height: auto;\\r\\n  display: block;\\r\\n  transition: transform 0.5s ease;\\r\\n}\\r\\n\\r\\n.collection-card:hover .collection-media img {\\r\\n  transform: scale(1.04);\\r\\n}\\r\\n\\r\\n/* ============================= */\\r\\n/* Meta */\\r\\n/* ============================= */\\r\\n\\r\\n.collection-meta h3 {\\r\\n  font-size: 20px;\\r\\n  font-weight: 600;\\r\\n  color: #1d1d1f;\\r\\n  margin-bottom: 6px;\\r\\n}\\r\\n\\r\\n.collection-meta p {\\r\\n  font-size: 16px;\\r\\n  color: #6e6e73;\\r\\n  line-height: 1.5;\\r\\n}\\r\\n\\r\\n/* ============================= */\\r\\n/* Responsive */\\r\\n/* ============================= */\\r\\n\\r\\n@media (max-width: 1100px) {\\r\\n  .top-collection-grid {\\r\\n    grid-template-columns: repeat(2, 1fr);\\r\\n  }\\r\\n\\r\\n  .top-collection-headline h2 {\\r\\n    font-size: 42px;\\r\\n  }\\r\\n}\\r\\n\\r\\n@media (max-width: 768px) {\\r\\n  .top-collection-header {\\r\\n    flex-direction: column;\\r\\n    align-items: flex-start;\\r\\n    gap: 24px;\\r\\n  }\\r\\n\\r\\n  .top-collection-grid {\\r\\n    grid-template-columns: 1fr;\\r\\n    gap: 40px;\\r\\n  }\\r\\n\\r\\n  .top-collection {\\r\\n    padding: 100px 20px;\\r\\n  }\\r\\n\\r\\n  .top-collection-headline h2 {\\r\\n    font-size: 34px;\\r\\n  }\\r\\n\\r\\n  .subhead {\\r\\n    font-size: 18px;\\r\\n  }\\r\\n}\", \"html\": \"<section class=\\\"top-collection\\\" aria-labelledby=\\\"top-collection-title\\\">\\r\\n  \\r\\n  <div class=\\\"container\\\">\\r\\n    \\r\\n    <!-- Header -->\\r\\n    <header class=\\\"top-collection-header\\\">\\r\\n      \\r\\n      <p class=\\\"eyebrow\\\">Colecciones</p>\\r\\n\\r\\n      <div class=\\\"top-collection-headline\\\">\\r\\n        <h2 id=\\\"top-collection-title\\\">\\r\\n          Diseñadas para entrenar sin límites.\\r\\n        </h2>\\r\\n        <p class=\\\"subhead\\\">\\r\\n          Elige tu enfoque. Cada línea responde a una forma distinta de disciplina.\\r\\n        </p>\\r\\n      </div>\\r\\n\\r\\n      <a class=\\\"link-cta\\\" href=\\\"/collections\\\" aria-label=\\\"Ver todas las colecciones\\\">\\r\\n        Ver todo →\\r\\n      </a>\\r\\n\\r\\n    </header>\\r\\n\\r\\n    <!-- Grid -->\\r\\n    <div class=\\\"top-collection-grid\\\" role=\\\"list\\\">\\r\\n\\r\\n      <a class=\\\"collection-card\\\" href=\\\"/collections/performance\\\" role=\\\"listitem\\\">\\r\\n        <figure class=\\\"collection-media\\\">\\r\\n          <img src=\\\"storage/theme/5/D1.png\\\" alt=\\\"Performance\\\" loading=\\\"lazy\\\" />\\r\\n        </figure>\\r\\n        <div class=\\\"collection-meta\\\">\\r\\n          <h3>Performance</h3>\\r\\n          <p>Ritmo constante.</p>\\r\\n        </div>\\r\\n      </a>\\r\\n\\r\\n      <a class=\\\"collection-card\\\" href=\\\"/collections/strength\\\" role=\\\"listitem\\\">\\r\\n        <figure class=\\\"collection-media\\\">\\r\\n          <img src=\\\"storage/theme/5/D2.png\\\" alt=\\\"Strength\\\" loading=\\\"lazy\\\" />\\r\\n        </figure>\\r\\n        <div class=\\\"collection-meta\\\">\\r\\n          <h3>Strength</h3>\\r\\n          <p>Fuerza esencial.</p>\\r\\n        </div>\\r\\n      </a>\\r\\n\\r\\n      <a class=\\\"collection-card\\\" href=\\\"/collections/elite\\\" role=\\\"listitem\\\">\\r\\n        <figure class=\\\"collection-media\\\">\\r\\n          <img src=\\\"storage/theme/5/D3.png\\\" alt=\\\"Elite\\\" loading=\\\"lazy\\\" />\\r\\n        </figure>\\r\\n        <div class=\\\"collection-meta\\\">\\r\\n          <h3>Elite</h3>\\r\\n          <p>Precisión absoluta.</p>\\r\\n        </div>\\r\\n      </a>\\r\\n\\r\\n      <a class=\\\"collection-card\\\" href=\\\"/collections/minimal\\\" role=\\\"listitem\\\">\\r\\n        <figure class=\\\"collection-media\\\">\\r\\n          <img src=\\\"storage/theme/5/D4.png\\\" alt=\\\"Minimal\\\" loading=\\\"lazy\\\" />\\r\\n        </figure>\\r\\n        <div class=\\\"collection-meta\\\">\\r\\n          <h3>Minimal</h3>\\r\\n          <p>Menos distracción.</p>\\r\\n        </div>\\r\\n      </a>\\r\\n\\r\\n      <a class=\\\"collection-card\\\" href=\\\"/collections/core\\\" role=\\\"listitem\\\">\\r\\n        <figure class=\\\"collection-media\\\">\\r\\n          <img src=\\\"storage/theme/5/D5.png\\\" alt=\\\"Core\\\" loading=\\\"lazy\\\" />\\r\\n        </figure>\\r\\n        <div class=\\\"collection-meta\\\">\\r\\n          <h3>Core</h3>\\r\\n          <p>Base sólida.</p>\\r\\n        </div>\\r\\n      </a>\\r\\n\\r\\n      <a class=\\\"collection-card\\\" href=\\\"/collections/limited\\\" role=\\\"listitem\\\">\\r\\n        <figure class=\\\"collection-media\\\">\\r\\n          <img src=\\\"storage/theme/5/D6.png\\\" alt=\\\"Limited\\\" loading=\\\"lazy\\\" />\\r\\n        </figure>\\r\\n        <div class=\\\"collection-meta\\\">\\r\\n          <h3>Limited</h3>\\r\\n          <p>Ediciones selectas.</p>\\r\\n        </div>\\r\\n      </a>\\r\\n\\r\\n    </div>\\r\\n\\r\\n  </div>\\r\\n\\r\\n</section>\"}'),(6,6,'es','{\"css\": \"/* ===== Base ===== */\\r\\n\\r\\n.section-hero {\\r\\n  padding: 120px 24px;\\r\\n  background: #ffffff;\\r\\n}\\r\\n\\r\\n.container {\\r\\n  max-width: 1200px;\\r\\n  margin: 0 auto;\\r\\n}\\r\\n\\r\\n/* ===== Grid Layout ===== */\\r\\n\\r\\n.hero-grid {\\r\\n  display: grid;\\r\\n  grid-template-columns: 1.1fr 1fr;\\r\\n  align-items: center;\\r\\n  gap: 80px;\\r\\n}\\r\\n\\r\\n/* ===== Media ===== */\\r\\n\\r\\n.hero-media img {\\r\\n  width: 100%;\\r\\n  height: auto;\\r\\n  display: block;\\r\\n  border-radius: 24px;\\r\\n  object-fit: cover;\\r\\n}\\r\\n\\r\\n/* ===== Content ===== */\\r\\n\\r\\n.hero-content {\\r\\n  max-width: 520px;\\r\\n}\\r\\n\\r\\n.eyebrow {\\r\\n  font-size: 13px;\\r\\n  letter-spacing: 0.12em;\\r\\n  text-transform: uppercase;\\r\\n  color: #6e6e73;\\r\\n  margin-bottom: 20px;\\r\\n  font-weight: 500;\\r\\n}\\r\\n\\r\\n.hero-title {\\r\\n  font-size: 48px;\\r\\n  line-height: 1.1;\\r\\n  font-weight: 600;\\r\\n  letter-spacing: -0.02em;\\r\\n  color: #1d1d1f;\\r\\n  margin-bottom: 24px;\\r\\n}\\r\\n\\r\\n.hero-title .strong {\\r\\n  font-weight: 700;\\r\\n}\\r\\n\\r\\n.hero-description {\\r\\n  font-size: 18px;\\r\\n  line-height: 1.6;\\r\\n  color: #424245;\\r\\n  margin-bottom: 40px;\\r\\n  max-width: 440px;\\r\\n}\\r\\n\\r\\n/* ===== Actions ===== */\\r\\n\\r\\n.hero-actions {\\r\\n  display: flex;\\r\\n  align-items: center;\\r\\n  gap: 32px;\\r\\n}\\r\\n\\r\\n.btn-primary {\\r\\n  display: inline-block;\\r\\n  padding: 14px 28px;\\r\\n  border-radius: 999px;\\r\\n  background: #1d1d1f;\\r\\n  color: #ffffff;\\r\\n  font-size: 16px;\\r\\n  font-weight: 500;\\r\\n  text-decoration: none;\\r\\n  transition: all 0.25s ease;\\r\\n}\\r\\n\\r\\n.btn-primary:hover {\\r\\n  background: #000000;\\r\\n  transform: translateY(-2px);\\r\\n}\\r\\n\\r\\n.btn-link {\\r\\n  font-size: 16px;\\r\\n  color: #1d1d1f;\\r\\n  text-decoration: none;\\r\\n  font-weight: 500;\\r\\n  position: relative;\\r\\n  transition: opacity 0.2s ease;\\r\\n}\\r\\n\\r\\n.btn-link:hover {\\r\\n  opacity: 0.6;\\r\\n}\\r\\n\\r\\n/* ===== Responsive ===== */\\r\\n\\r\\n@media (max-width: 1024px) {\\r\\n  .hero-grid {\\r\\n    grid-template-columns: 1fr;\\r\\n    gap: 60px;\\r\\n  }\\r\\n\\r\\n  .hero-content {\\r\\n    max-width: 100%;\\r\\n  }\\r\\n\\r\\n  .hero-title {\\r\\n    font-size: 38px;\\r\\n  }\\r\\n}\\r\\n\\r\\n@media (max-width: 640px) {\\r\\n  .section-hero {\\r\\n    padding: 80px 20px;\\r\\n  }\\r\\n\\r\\n  .hero-title {\\r\\n    font-size: 32px;\\r\\n  }\\r\\n\\r\\n  .hero-description {\\r\\n    font-size: 16px;\\r\\n  }\\r\\n\\r\\n  .hero-actions {\\r\\n    flex-direction: column;\\r\\n    align-items: flex-start;\\r\\n    gap: 20px;\\r\\n  }\\r\\n}\", \"html\": \"<section class=\\\"section-hero\\\">\\r\\n  <div class=\\\"container hero-grid\\\">\\r\\n    \\r\\n    <!-- Imagen -->\\r\\n    <div class=\\\"hero-media\\\">\\r\\n      <img \\r\\n        src=\\\"storage/theme/6/E1.png\\\" \\r\\n        alt=\\\"Atleta entrenando en gimnasio industrial\\\"\\r\\n        loading=\\\"lazy\\\"\\r\\n        decoding=\\\"async\\\"\\r\\n      />\\r\\n    </div>\\r\\n\\r\\n    <!-- Contenido -->\\r\\n    <div class=\\\"hero-content\\\">\\r\\n      \\r\\n      <p class=\\\"eyebrow\\\">Nueva colección</p>\\r\\n      \\r\\n      <h2 class=\\\"hero-title\\\">\\r\\n        El cambio no se anuncia.<br>\\r\\n        <span class=\\\"strong\\\">Se entrena.</span>\\r\\n      </h2>\\r\\n      \\r\\n      <p class=\\\"hero-description\\\">\\r\\n        Diseñada para el momento antes del esfuerzo. \\r\\n        Menos ruido. Más enfoque.\\r\\n      </p>\\r\\n\\r\\n      <div class=\\\"hero-actions\\\">\\r\\n        <a href=\\\"/collections\\\" class=\\\"btn-primary\\\">Explorar</a>\\r\\n        <a href=\\\"/collections#fases\\\" class=\\\"btn-link\\\">\\r\\n          Ver evolución →\\r\\n        </a>\\r\\n      </div>\\r\\n\\r\\n    </div>\\r\\n  </div>\\r\\n</section>\"}'),(7,7,'es','{\"title\": \"Productos Destacados\", \"filters\": {\"sort\": \"desc\", \"limit\": 10, \"featured\": 1}}'),(8,8,'es','{\"css\": \"/* ===== Section Game ===== */\\r\\n\\r\\n.section-game{\\r\\n  padding-block: clamp(70px, 8vw, 120px);\\r\\n}\\r\\n\\r\\n.section-header{\\r\\n  max-width: 800px;\\r\\n  margin-bottom: clamp(32px, 4vw, 60px);\\r\\n}\\r\\n\\r\\n.section-title{\\r\\n  font-size: clamp(32px, 4vw, 56px);\\r\\n  line-height: 1.05;\\r\\n  font-weight: 800;\\r\\n  letter-spacing: -0.03em;\\r\\n}\\r\\n\\r\\n.section-title span{\\r\\n  display:block;\\r\\n  opacity:.7;\\r\\n  font-weight:600;\\r\\n  margin-top:6px;\\r\\n}\\r\\n\\r\\n.collection-card-wrapper{\\r\\n  display:grid;\\r\\n  grid-template-columns: repeat(2, 1fr);\\r\\n  gap: clamp(18px, 3vw, 32px);\\r\\n}\\r\\n\\r\\n/* Card */\\r\\n\\r\\n.single-collection-card{\\r\\n  position:relative;\\r\\n  border-radius: 20px;\\r\\n  overflow:hidden;\\r\\n  text-decoration:none;\\r\\n  display:block;\\r\\n  background: rgba(255,255,255,.04);\\r\\n  border: 1px solid rgba(255,255,255,.08);\\r\\n  transition: transform .35s ease, border-color .35s ease;\\r\\n}\\r\\n\\r\\n.card-media{\\r\\n  position:relative;\\r\\n  aspect-ratio: 1 / 1;\\r\\n  overflow:hidden;\\r\\n}\\r\\n\\r\\n.card-media img{\\r\\n  width:100%;\\r\\n  height:100%;\\r\\n  object-fit:cover;\\r\\n  transition: transform .6s ease;\\r\\n}\\r\\n\\r\\n.card-overlay{\\r\\n  position:absolute;\\r\\n  inset:0;\\r\\n  background: linear-gradient(\\r\\n    180deg,\\r\\n    rgba(0,0,0,.05) 0%,\\r\\n    rgba(0,0,0,.45) 65%,\\r\\n    rgba(0,0,0,.8) 100%\\r\\n  );\\r\\n  pointer-events:none;\\r\\n}\\r\\n\\r\\n.card-content{\\r\\n  position:absolute;\\r\\n  bottom:24px;\\r\\n  left:24px;\\r\\n  z-index:2;\\r\\n}\\r\\n\\r\\n.card-title{\\r\\n  font-size: clamp(22px, 2.2vw, 28px);\\r\\n  font-weight: 700;\\r\\n  letter-spacing:-0.02em;\\r\\n}\\r\\n\\r\\n.card-sub{\\r\\n  margin-top:4px;\\r\\n  font-size:14px;\\r\\n  opacity:.75;\\r\\n}\\r\\n\\r\\n/* Hover solo si aplica */\\r\\n@media (hover:hover) and (pointer:fine){\\r\\n  .single-collection-card:hover{\\r\\n    transform: translateY(-6px);\\r\\n    border-color: rgba(255,255,255,.18);\\r\\n  }\\r\\n\\r\\n  .single-collection-card:hover img{\\r\\n    transform: scale(1.08);\\r\\n  }\\r\\n}\\r\\n\\r\\n/* Responsive */\\r\\n@media (max-width: 900px){\\r\\n  .collection-card-wrapper{\\r\\n    grid-template-columns: 1fr;\\r\\n  }\\r\\n}\", \"html\": \"<div class=\\\"section-game\\\">\\r\\n  \\r\\n  <div class=\\\"container\\\">\\r\\n    \\r\\n    <div class=\\\"section-header\\\">\\r\\n      <div class=\\\"eyebrow\\\">Explora</div>\\r\\n      <h2 class=\\\"section-title\\\">\\r\\n        El progreso no es un juego.\\r\\n        <span>Es una decisión diaria.</span>\\r\\n      </h2>\\r\\n    </div>\\r\\n\\r\\n    <div class=\\\"collection-card-wrapper\\\">\\r\\n\\r\\n      <!-- Card 1 -->\\r\\n      <a href=\\\"/collections/performance\\\" class=\\\"single-collection-card\\\">\\r\\n        <div class=\\\"card-media\\\">\\r\\n          <img \\r\\n            src=\\\"storage/theme/8/F2.png\\\"\\r\\n            loading=\\\"lazy\\\"\\r\\n            decoding=\\\"async\\\"\\r\\n            width=\\\"615\\\"\\r\\n            height=\\\"600\\\"\\r\\n            alt=\\\"Colección Performance - diseño inspirado en disciplina y progreso\\\"\\r\\n          >\\r\\n          <div class=\\\"card-overlay\\\"></div>\\r\\n        </div>\\r\\n        <div class=\\\"card-content\\\">\\r\\n          <div class=\\\"card-title\\\">Performance</div>\\r\\n          <div class=\\\"card-sub\\\">Fase 01 · Resistencia</div>\\r\\n        </div>\\r\\n      </a>\\r\\n\\r\\n      <!-- Card 2 -->\\r\\n      <a href=\\\"/collections/strength\\\" class=\\\"single-collection-card\\\">\\r\\n        <div class=\\\"card-media\\\">\\r\\n          <img \\r\\n            src=\\\"storage/theme/8/F1.png\\\"\\r\\n            loading=\\\"lazy\\\"\\r\\n            decoding=\\\"async\\\"\\r\\n            width=\\\"615\\\"\\r\\n            height=\\\"600\\\"\\r\\n            alt=\\\"Colección Strength - enfoque en fuerza y determinación\\\"\\r\\n          >\\r\\n          <div class=\\\"card-overlay\\\"></div>\\r\\n        </div>\\r\\n        <div class=\\\"card-content\\\">\\r\\n          <div class=\\\"card-title\\\">Strength</div>\\r\\n          <div class=\\\"card-sub\\\">Fase 02 · Intensidad</div>\\r\\n        </div>\\r\\n      </a>\\r\\n\\r\\n    </div>\\r\\n\\r\\n  </div>\\r\\n</div>\"}'),(9,9,'es','{\"title\": \"Todos los Productos\", \"filters\": {\"sort\": \"desc\", \"limit\": 10}}'),(10,10,'es','{\"css\": \"/* ===== Section Variant (Alt) ===== */\\r\\n\\r\\n.section-hero.alt {\\r\\n  padding: 140px 24px;\\r\\n  background: #f5f5f7; /* Apple-style soft gray */\\r\\n}\\r\\n\\r\\n.container {\\r\\n  max-width: 1200px;\\r\\n  margin: 0 auto;\\r\\n}\\r\\n\\r\\n/* ===== Grid ===== */\\r\\n\\r\\n.hero-grid {\\r\\n  display: grid;\\r\\n  grid-template-columns: 1fr 1.1fr;\\r\\n  align-items: center;\\r\\n  gap: 100px;\\r\\n}\\r\\n\\r\\n.hero-grid.reversed {\\r\\n  grid-template-columns: 1fr 1.1fr;\\r\\n}\\r\\n\\r\\n/* ===== Content ===== */\\r\\n\\r\\n.hero-content {\\r\\n  max-width: 520px;\\r\\n}\\r\\n\\r\\n.eyebrow {\\r\\n  font-size: 12px;\\r\\n  letter-spacing: 0.14em;\\r\\n  text-transform: uppercase;\\r\\n  color: #86868b;\\r\\n  font-weight: 500;\\r\\n  margin-bottom: 24px;\\r\\n}\\r\\n\\r\\n.hero-title {\\r\\n  font-size: 52px;\\r\\n  line-height: 1.05;\\r\\n  font-weight: 600;\\r\\n  letter-spacing: -0.025em;\\r\\n  color: #1d1d1f;\\r\\n  margin-bottom: 28px;\\r\\n}\\r\\n\\r\\n.hero-title .strong {\\r\\n  font-weight: 700;\\r\\n}\\r\\n\\r\\n.hero-description {\\r\\n  font-size: 19px;\\r\\n  line-height: 1.6;\\r\\n  color: #424245;\\r\\n  margin-bottom: 48px;\\r\\n  max-width: 460px;\\r\\n}\\r\\n\\r\\n/* ===== Buttons ===== */\\r\\n\\r\\n.hero-actions {\\r\\n  display: flex;\\r\\n  align-items: center;\\r\\n  gap: 36px;\\r\\n}\\r\\n\\r\\n.btn-primary {\\r\\n  padding: 15px 30px;\\r\\n  border-radius: 999px;\\r\\n  background: #1d1d1f;\\r\\n  color: #ffffff;\\r\\n  font-size: 16px;\\r\\n  font-weight: 500;\\r\\n  text-decoration: none;\\r\\n  transition: all 0.25s ease;\\r\\n}\\r\\n\\r\\n.btn-primary:hover {\\r\\n  background: #000;\\r\\n  transform: translateY(-2px);\\r\\n}\\r\\n\\r\\n.btn-link {\\r\\n  font-size: 16px;\\r\\n  font-weight: 500;\\r\\n  color: #1d1d1f;\\r\\n  text-decoration: none;\\r\\n  transition: opacity 0.2s ease;\\r\\n}\\r\\n\\r\\n.btn-link:hover {\\r\\n  opacity: 0.6;\\r\\n}\\r\\n\\r\\n/* ===== Image ===== */\\r\\n\\r\\n.hero-media img {\\r\\n  width: 100%;\\r\\n  height: auto;\\r\\n  display: block;\\r\\n  border-radius: 28px;\\r\\n  object-fit: cover;\\r\\n}\\r\\n\\r\\n/* ===== Responsive ===== */\\r\\n\\r\\n@media (max-width: 1100px) {\\r\\n  .hero-grid {\\r\\n    grid-template-columns: 1fr;\\r\\n    gap: 70px;\\r\\n  }\\r\\n\\r\\n  .hero-title {\\r\\n    font-size: 42px;\\r\\n  }\\r\\n}\\r\\n\\r\\n@media (max-width: 640px) {\\r\\n  .section-hero.alt {\\r\\n    padding: 100px 20px;\\r\\n  }\\r\\n\\r\\n  .hero-title {\\r\\n    font-size: 34px;\\r\\n  }\\r\\n\\r\\n  .hero-description {\\r\\n    font-size: 17px;\\r\\n  }\\r\\n\\r\\n  .hero-actions {\\r\\n    flex-direction: column;\\r\\n    align-items: flex-start;\\r\\n    gap: 20px;\\r\\n  }\\r\\n}\", \"html\": \"<section class=\\\"section-hero alt\\\">\\r\\n  <div class=\\\"container hero-grid reversed\\\">\\r\\n    \\r\\n    <!-- Contenido -->\\r\\n    <div class=\\\"hero-content\\\">\\r\\n      \\r\\n      <p class=\\\"eyebrow\\\">Nueva fase</p>\\r\\n      \\r\\n      <h2 class=\\\"hero-title\\\">\\r\\n        No esperes motivación.<br>\\r\\n        <span class=\\\"strong\\\">Construye disciplina.</span>\\r\\n      </h2>\\r\\n      \\r\\n      <p class=\\\"hero-description\\\">\\r\\n        Diseñada para los momentos que no se publican.\\r\\n        Duda. Fatiga. Constancia.\\r\\n      </p>\\r\\n\\r\\n      <div class=\\\"hero-actions\\\">\\r\\n        <a href=\\\"/collections\\\" class=\\\"btn-primary\\\">Explorar</a>\\r\\n        <a href=\\\"/collections#fases\\\" class=\\\"btn-link\\\">\\r\\n          Ver evolución →\\r\\n        </a>\\r\\n      </div>\\r\\n\\r\\n    </div>\\r\\n\\r\\n    <!-- Imagen -->\\r\\n    <div class=\\\"hero-media\\\">\\r\\n      <img \\r\\n        src=\\\"storage/theme/10/G2.png\\\"\\r\\n        alt=\\\"Atleta en el momento previo al entrenamiento\\\"\\r\\n        loading=\\\"lazy\\\"\\r\\n        decoding=\\\"async\\\"\\r\\n      />\\r\\n    </div>\\r\\n\\r\\n  </div>\\r\\n</section>\"}'),(11,11,'es','{\"column_1\": [{\"url\": \"http://localhost/page/about-us\", \"title\": \"Acerca de Nosotros\", \"sort_order\": 1}, {\"url\": \"http://localhost/contact-us\", \"title\": \"Contáctenos\", \"sort_order\": 2}, {\"url\": \"http://localhost/page/customer-service\", \"title\": \"Servicio al Cliente\", \"sort_order\": 3}, {\"url\": \"http://localhost/page/whats-new\", \"title\": \"Novedades\", \"sort_order\": 4}, {\"url\": \"http://localhost/page/terms-of-use\", \"title\": \"Términos de Uso\", \"sort_order\": 5}, {\"url\": \"http://localhost/page/terms-conditions\", \"title\": \"Términos y Condiciones\", \"sort_order\": 6}], \"column_2\": [{\"url\": \"http://localhost/page/privacy-policy\", \"title\": \"Política de Privacidad\", \"sort_order\": 1}, {\"url\": \"http://localhost/page/payment-policy\", \"title\": \"Política de Pago\", \"sort_order\": 2}, {\"url\": \"http://localhost/page/shipping-policy\", \"title\": \"Política de Envío\", \"sort_order\": 3}, {\"url\": \"http://localhost/page/refund-policy\", \"title\": \"Política de Devolución\", \"sort_order\": 4}, {\"url\": \"http://localhost/page/return-policy\", \"title\": \"Política de Retorno\", \"sort_order\": 5}]}'),(14,14,'es','{\"css\": \".value-props{\\r\\n  background:#fff;\\r\\n  color:#1d1d1f;\\r\\n  padding:80px 20px;\\r\\n}\\r\\n\\r\\n.value-props__wrap{\\r\\n  max-width:1100px;\\r\\n  margin:0 auto;\\r\\n  text-align:center;\\r\\n}\\r\\n\\r\\n.value-props__eyebrow{\\r\\n  font-size:12px;\\r\\n  letter-spacing:2px;\\r\\n  text-transform:uppercase;\\r\\n  color:#6e6e73;\\r\\n  margin:0 0 14px 0;\\r\\n}\\r\\n\\r\\n.value-props__title{\\r\\n  font-size:34px;\\r\\n  font-weight:650;\\r\\n  letter-spacing:-0.8px;\\r\\n  line-height:1.15;\\r\\n  margin:0 0 36px 0;\\r\\n}\\r\\n\\r\\n.value-props__grid{\\r\\n  display:grid;\\r\\n  grid-template-columns:repeat(4, 1fr);\\r\\n  gap:18px;\\r\\n}\\r\\n\\r\\n.value-card{\\r\\n  background:#fff;\\r\\n  border:1px solid rgba(0,0,0,.08);\\r\\n  border-radius:20px;\\r\\n  padding:22px 18px;\\r\\n  text-align:left;\\r\\n  box-shadow:0 18px 40px rgba(0,0,0,.05);\\r\\n  transition:transform .25s ease, box-shadow .25s ease, border-color .25s ease;\\r\\n}\\r\\n\\r\\n.value-card:hover{\\r\\n  transform:translateY(-4px);\\r\\n  box-shadow:0 26px 60px rgba(0,0,0,.07);\\r\\n  border-color:rgba(0,0,0,.14);\\r\\n}\\r\\n\\r\\n.value-card__icon{\\r\\n  width:38px;\\r\\n  height:38px;\\r\\n  border-radius:12px;\\r\\n  display:grid;\\r\\n  place-items:center;\\r\\n  background:#f5f5f7;\\r\\n  color:#1d1d1f;\\r\\n  margin-bottom:14px;\\r\\n}\\r\\n\\r\\n.value-card__icon svg{\\r\\n  width:22px;\\r\\n  height:22px;\\r\\n}\\r\\n\\r\\n.value-card__title{\\r\\n  font-size:16px;\\r\\n  font-weight:600;\\r\\n  letter-spacing:-0.2px;\\r\\n  margin:0 0 8px 0;\\r\\n}\\r\\n\\r\\n.value-card__text{\\r\\n  font-size:14px;\\r\\n  line-height:1.5;\\r\\n  color:#6e6e73;\\r\\n  margin:0;\\r\\n}\\r\\n\\r\\n/* Responsive */\\r\\n@media (max-width: 980px){\\r\\n  .value-props__grid{ grid-template-columns:repeat(2, 1fr); }\\r\\n}\\r\\n\\r\\n@media (max-width: 520px){\\r\\n  .value-props{ padding:60px 16px; }\\r\\n  .value-props__title{ font-size:28px; }\\r\\n  .value-props__grid{ grid-template-columns:1fr; }\\r\\n  .value-card{ text-align:left; }\\r\\n}\", \"html\": \"<section class=\\\"value-props\\\" aria-label=\\\"Razones para elegir RESILIENT\\\">\\r\\n  <div class=\\\"value-props__wrap\\\">\\r\\n    <p class=\\\"value-props__eyebrow\\\">Por qué RESILIENT</p>\\r\\n    <h2 class=\\\"value-props__title\\\">Diseñado para rendir. Hecho para durar.</h2>\\r\\n\\r\\n    <div class=\\\"value-props__grid\\\">\\r\\n      <article class=\\\"value-card\\\">\\r\\n        <div class=\\\"value-card__icon\\\" aria-hidden=\\\"true\\\">\\r\\n          <!-- Premium cut -->\\r\\n          <svg viewBox=\\\"0 0 24 24\\\" fill=\\\"none\\\">\\r\\n            <path d=\\\"M7 6h10M7 18h10M9 6v12M15 6v12\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linecap=\\\"round\\\"/>\\r\\n            <path d=\\\"M6.5 9.5h11M6.5 14.5h11\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linecap=\\\"round\\\" opacity=\\\".6\\\"/>\\r\\n          </svg>\\r\\n        </div>\\r\\n        <h3 class=\\\"value-card__title\\\">Corte premium</h3>\\r\\n        <p class=\\\"value-card__text\\\">Ajuste limpio que favorece y se mantiene.</p>\\r\\n      </article>\\r\\n\\r\\n      <article class=\\\"value-card\\\">\\r\\n        <div class=\\\"value-card__icon\\\" aria-hidden=\\\"true\\\">\\r\\n          <!-- Technical fabric -->\\r\\n          <svg viewBox=\\\"0 0 24 24\\\" fill=\\\"none\\\">\\r\\n            <path d=\\\"M7 7c3 3 7 3 10 0M7 17c3-3 7-3 10 0\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linecap=\\\"round\\\"/>\\r\\n            <path d=\\\"M6 12h12\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linecap=\\\"round\\\" opacity=\\\".6\\\"/>\\r\\n            <path d=\\\"M10 10.2l1.2 1.2L10 12.6m4-2.4l-1.2 1.2 1.2 1.2\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linecap=\\\"round\\\" stroke-linejoin=\\\"round\\\"/>\\r\\n          </svg>\\r\\n        </div>\\r\\n        <h3 class=\\\"value-card__title\\\">Tela técnica</h3>\\r\\n        <p class=\\\"value-card__text\\\">Comodidad y rendimiento para entrenar diario.</p>\\r\\n      </article>\\r\\n\\r\\n      <article class=\\\"value-card\\\">\\r\\n        <div class=\\\"value-card__icon\\\" aria-hidden=\\\"true\\\">\\r\\n          <!-- Limited editions -->\\r\\n          <svg viewBox=\\\"0 0 24 24\\\" fill=\\\"none\\\">\\r\\n            <path d=\\\"M6 8h12v10H6V8Z\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linejoin=\\\"round\\\"/>\\r\\n            <path d=\\\"M9 8V6h6v2\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linecap=\\\"round\\\"/>\\r\\n            <path d=\\\"M9.2 13.2l1.8 1.8 3.8-3.8\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linecap=\\\"round\\\" stroke-linejoin=\\\"round\\\"/>\\r\\n          </svg>\\r\\n        </div>\\r\\n        <h3 class=\\\"value-card__title\\\">Ediciones limitadas</h3>\\r\\n        <p class=\\\"value-card__text\\\">Drops con unidades controladas. Sin exceso.</p>\\r\\n      </article>\\r\\n\\r\\n      <article class=\\\"value-card\\\">\\r\\n        <div class=\\\"value-card__icon\\\" aria-hidden=\\\"true\\\">\\r\\n          <!-- Fast shipping -->\\r\\n          <svg viewBox=\\\"0 0 24 24\\\" fill=\\\"none\\\">\\r\\n            <path d=\\\"M4 15V7h10v8H4Z\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linejoin=\\\"round\\\"/>\\r\\n            <path d=\\\"M14 10h3l3 3v2h-6v-5Z\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linejoin=\\\"round\\\"/>\\r\\n            <path d=\\\"M7.5 17.5a1.5 1.5 0 1 0 0-3 1.5 1.5 0 0 0 0 3Zm10 0a1.5 1.5 0 1 0 0-3 1.5 1.5 0 0 0 0 3Z\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\"/>\\r\\n            <path d=\\\"M6 10h5\\\" stroke=\\\"currentColor\\\" stroke-width=\\\"1.5\\\" stroke-linecap=\\\"round\\\" opacity=\\\".6\\\"/>\\r\\n          </svg>\\r\\n        </div>\\r\\n        <h3 class=\\\"value-card__title\\\">Envíos rápidos</h3>\\r\\n        <p class=\\\"value-card__text\\\">Entrega ágil con seguimiento en cada pedido.</p>\\r\\n      </article>\\r\\n    </div>\\r\\n  </div>\\r\\n</section>\"}');
/*!40000 ALTER TABLE `theme_customization_translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `theme_customizations`
--

DROP TABLE IF EXISTS `theme_customizations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `theme_customizations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `theme_code` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT 'default',
  `type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `channel_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `theme_customizations_channel_id_foreign` (`channel_id`),
  CONSTRAINT `theme_customizations_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `theme_customizations`
--

LOCK TABLES `theme_customizations` WRITE;
/*!40000 ALTER TABLE `theme_customizations` DISABLE KEYS */;
INSERT INTO `theme_customizations` VALUES (1,'default','image_carousel','Carrusel de Imágenes',1,1,1,'2026-02-08 11:44:21','2026-03-04 11:55:55'),(3,'default','category_carousel','Colecciones de Categorías',3,1,1,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(4,'default','product_carousel','Nuevos Productos',4,1,1,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(5,'default','static_content','Mejores Colecciones',5,1,1,'2026-02-08 11:44:21','2026-02-25 15:04:55'),(6,'default','static_content','Colecciones Audaces',6,1,1,'2026-02-08 11:44:21','2026-02-25 15:00:54'),(7,'default','product_carousel','Colecciones Destacadas',7,1,1,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(8,'default','static_content','Contenedor de Juegos',8,1,1,'2026-02-08 11:44:21','2026-02-24 14:15:08'),(9,'default','product_carousel','Todos los Productos',9,1,1,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(10,'default','static_content','Colecciones Audaces',10,1,1,'2026-02-08 11:44:21','2026-02-25 15:03:09'),(11,'default','footer_links','Enlaces del Pie de Página',11,1,1,'2026-02-08 11:44:21','2026-02-08 11:44:21'),(14,'default','static_content','Value Proposition',12,1,1,'2026-02-19 07:04:48','2026-02-25 15:07:37');
/*!40000 ALTER TABLE `theme_customizations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `url_rewrites`
--

DROP TABLE IF EXISTS `url_rewrites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `url_rewrites` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `entity_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_path` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `redirect_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `locale` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `url_rewrites`
--

LOCK TABLES `url_rewrites` WRITE;
/*!40000 ALTER TABLE `url_rewrites` DISABLE KEYS */;
/*!40000 ALTER TABLE `url_rewrites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visits`
--

DROP TABLE IF EXISTS `visits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visits` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `method` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request` mediumtext COLLATE utf8mb4_unicode_ci,
  `url` mediumtext COLLATE utf8mb4_unicode_ci,
  `referer` mediumtext COLLATE utf8mb4_unicode_ci,
  `languages` text COLLATE utf8mb4_unicode_ci,
  `useragent` text COLLATE utf8mb4_unicode_ci,
  `headers` text COLLATE utf8mb4_unicode_ci,
  `device` text COLLATE utf8mb4_unicode_ci,
  `platform` text COLLATE utf8mb4_unicode_ci,
  `browser` text COLLATE utf8mb4_unicode_ci,
  `ip` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `visitable_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `visitable_id` bigint unsigned DEFAULT NULL,
  `visitor_type` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `visitor_id` bigint unsigned DEFAULT NULL,
  `channel_id` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `visits_visitable_type_visitable_id_index` (`visitable_type`,`visitable_id`),
  KEY `visits_visitor_type_visitor_id_index` (`visitor_type`,`visitor_id`),
  KEY `visits_channel_id_foreign` (`channel_id`),
  CONSTRAINT `visits_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visits`
--

LOCK TABLES `visits` WRITE;
/*!40000 ALTER TABLE `visits` DISABLE KEYS */;
INSERT INTO `visits` VALUES (1,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IktRRnc3dkgwU3VHamVIcXJiMjdlaXc9PSIsInZhbHVlIjoiU2MxWFZqR3hLbTVEWm1Ka3F2V2JEMlBwS1ZVT0U4UWJwZFRXZWJNK0cvV002djdpZVdxSnFvTkdTbTI5Q3lnMjByMmNuWE04MkpjOFJER2trKzU4ZXdDMXlZdE9XREVReWovZGFYbjUzaWhHd1BxeEFRdmdvc2pDRk9xbEFFL3AiLCJtYWMiOiJhYjMzM2VkOWNhMWE2OTE5NjdkNTA0YWUxODBiMGQ3MzlmZjk2NzZiMTFhMDc2MTZkZDQ3ZWFjZWEwOGE4OGFkIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6ImVteTQwM1NNVnk2TCtuYnlqdEFYNUE9PSIsInZhbHVlIjoiUmUzeUNJV0w4bzRxbWptUWh6U1U4SUdldmFUYVFzWlVZNnNCdi83ajJvN0lqY3N3azZpcGJGMUI0UVd1K0tVelEzRGZyOGJlaHJodURHWnNmSGNpWVcwQmhoZ2tPQ2twMkJ6OG1NK3ozb1pocFlaa0hDdUtjYXlWMkVMWEZRdXMiLCJtYWMiOiI4YjRlN2EwNTZkYzFlYTBlNDgzYzhiYjA0MmU3MmViMGNmMTY3NjE1NDIyNmJlNWI0N2UwMGEyYTk1YzkzY2MxIiwidGFnIjoiIn0%3D; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-08 11:44:39','2026-02-08 11:44:39'),(2,'GET','[]','http://127.0.0.1:8001',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8001\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"bagisto_session=eyJpdiI6IlByajVLRkh4TVROckJPam9qMU1HK0E9PSIsInZhbHVlIjoicGNnZjErUkdZYjJ2MDFPT21DVzhBem01NHE0MSthNTZob3NKN0pDN0VJUDUrYVhtZk5zN01rZFdJaFRpVzF1dlhqeDhJM3M1dFpMVkthdHdTRlNSMjJYKzh6cnRpL1hXdk5GcFNIWHlTSnRqZzJKMjQ3S2l1c1IwdFQycC9yQVgiLCJtYWMiOiI0MWE3ZDMwZjE0MTU1ZTExOGYwMTljMzM5MWQ5ZDNjYTQzZmM3NmNmOTU4Nzg5YjA4M2VkMTk1Y2RkY2JhYTVjIiwidGFnIjoiIn0%3D; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-09 09:39:43','2026-02-09 09:39:43'),(4,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IlJxLzZIMnhUVWd6WG5nOW5GVlBMdUE9PSIsInZhbHVlIjoiM3lTT1ZrL1o1ZmtqRGczV1pESVQrMStmSUpoaExHMzFLT3hEeXc3eDVuVTdielcyMGgzaE5hR1Y2VHhzQXdCMmswSHQ2RURHbitRLzMzcFRzaUJ6VnVTcGJuUXVNTGZuVnJrcHM4eXBuQ1BGSWxHRVhrbVFkSGFuVWtuS2NzVHIiLCJtYWMiOiJhMmRiMjVlNmQ5MWU4Y2VkNzY0NDJiYTkwY2VkN2M4NDVhN2VhYjE5YTQ3YTE5MjgzMzM1MWUxZDFlZjg5ZTJmIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6InVwZjlkT2t2amFOQnJOYk1iMW9RVVE9PSIsInZhbHVlIjoiYXBadzdRdlE4Ny9Danllcmd5NVpRY3ozVCs4a3VoajhMTTcxSW5jbUJ2NHdmRWErWmtaQWhUdUM4WEt2bVIxcWoyNlpsQzZscWd6ZEdYRVluVFBZK1BPdmhpTTdSdDNDcERsbnlraUNvQmUwRTczSENVVjdzYjZiS0pVbTVUbU4iLCJtYWMiOiI4YWUzMzVmNzMxMmEzOWFkZGI0MjdhMTQxNTJhNmRkZDc0NGQwMDhkZDZmMDU5YjM3NjRkMDBlNzAzMGFmYTdkIiwidGFnIjoiIn0%3D; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-09 12:34:06','2026-02-09 12:34:06'),(5,'GET','[]','http://127.0.0.1:8000/apple-touch-icon-precomposed.png',NULL,'[\"es-419\",\"es\"]','com.apple.WebKit.Networking/20621.3.11.11.3 Network/4277.140.33 macOS/15.6.1','{\"host\":[\"127.0.0.1:8000\"],\"user-agent\":[\"com.apple.WebKit.Networking\\/20621.3.11.11.3 Network\\/4277.140.33 macOS\\/15.6.1\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=3, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IkpDNkg1d0ZjdWdRZ1dDd05vOEZvNmc9PSIsInZhbHVlIjoiQWc2NlVoK1k4UHJqQ01rUXdmcXMwcjZqbXJKbEV4MHpnRFAwQ3B2M2NjOCt1aWp5KzNEVml6NmU0Y29WY29sY09lNldQaEhMQTZmeG03QWtBRkRWVWdFQUlYUzhla0ttQ0hmbDhseHdQc0NldDFQdmRZb3I5dGpwdndsY09kenEiLCJtYWMiOiI1NDk4NjlkZTZiMWQ5NmVhZTAwOWJkMTJlN2E5NmJlODJlN2MwMzY4NTdhNDAwZDMzZDZiMTVkZGJhOGQ2ODY1IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6InE1WmNMWFF3ZUJDSVRNbDJUN1gzNHc9PSIsInZhbHVlIjoidVdqTnJ1M21yUmJnNGh6SGlsSzNLeHowblZXMHdzMmkyMmlxTzhXS1l2aitQdjdQZ2JObjRYZWEvVk1OZ05JVHI4UzJxTG5MZTkrQnRPUXpnVG1GejFYU3JRazdlaTVLL0V6YzhkbGNveFdkLzVPSHZ5UnYwL3M2aEpYT2pQKzYiLCJtYWMiOiI0MTA0ODI3MzFjNTdlZmI0ZTQ1ZWNiN2FkMGRhZGQ0MzI5NTY2ZjRiODk2YzI2MWFlNzRiNzcyNWVkYWEzYjllIiwidGFnIjoiIn0%3D; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','','','','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-09 12:37:09','2026-02-09 12:37:09'),(6,'GET','[]','http://127.0.0.1:8000/apple-touch-icon.png',NULL,'[\"es-419\",\"es\"]','com.apple.WebKit.Networking/20621.3.11.11.3 Network/4277.140.33 macOS/15.6.1','{\"host\":[\"127.0.0.1:8000\"],\"user-agent\":[\"com.apple.WebKit.Networking\\/20621.3.11.11.3 Network\\/4277.140.33 macOS\\/15.6.1\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=3, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IkpDNkg1d0ZjdWdRZ1dDd05vOEZvNmc9PSIsInZhbHVlIjoiQWc2NlVoK1k4UHJqQ01rUXdmcXMwcjZqbXJKbEV4MHpnRFAwQ3B2M2NjOCt1aWp5KzNEVml6NmU0Y29WY29sY09lNldQaEhMQTZmeG03QWtBRkRWVWdFQUlYUzhla0ttQ0hmbDhseHdQc0NldDFQdmRZb3I5dGpwdndsY09kenEiLCJtYWMiOiI1NDk4NjlkZTZiMWQ5NmVhZTAwOWJkMTJlN2E5NmJlODJlN2MwMzY4NTdhNDAwZDMzZDZiMTVkZGJhOGQ2ODY1IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6InE1WmNMWFF3ZUJDSVRNbDJUN1gzNHc9PSIsInZhbHVlIjoidVdqTnJ1M21yUmJnNGh6SGlsSzNLeHowblZXMHdzMmkyMmlxTzhXS1l2aitQdjdQZ2JObjRYZWEvVk1OZ05JVHI4UzJxTG5MZTkrQnRPUXpnVG1GejFYU3JRazdlaTVLL0V6YzhkbGNveFdkLzVPSHZ5UnYwL3M2aEpYT2pQKzYiLCJtYWMiOiI0MTA0ODI3MzFjNTdlZmI0ZTQ1ZWNiN2FkMGRhZGQ0MzI5NTY2ZjRiODk2YzI2MWFlNzRiNzcyNWVkYWEzYjllIiwidGFnIjoiIn0%3D; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','','','','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-09 12:37:09','2026-02-09 12:37:09'),(7,'GET','[]','http://127.0.0.1:8000/storage/theme/1/rZdPznTNS0ZlnvHVUcy709oO0dXuh5z7qihQjhrq.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IlEwWHdyeVgzeWI3SXdWV3BHM1V2YWc9PSIsInZhbHVlIjoiSTAxYm41WlRPUXRsWWxCbTlHQm5Yd3hLZkhuZFZScjR5ZjZzcS81OVRPeXhzajFYTXZkSWE1YW5pVWFrYUxzdnlGYVRkZ0p3RHpkV21STHhCaVVFWUpPVEpldzNPSDZ3SmEwanM0RVRUYU8xTHV1dHhEZ0dwMGFFaFp6K1J4MEsiLCJtYWMiOiJiMTk0OTFmNzI0MzgwMzZhNjFkODJiZjk2MGYyYjlhODA0YmM1NjllNTFhNDM1ZjI2MWZhZjZiYmU5Yjk2ZTYzIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IkFidTB5TUF4bWpIcjlxS3VwZWVOMFE9PSIsInZhbHVlIjoidUZqTmZUbDY1Nko0enR2UUExVDNka0szN2hXSldRZ1R5UFZUeENUNGlJUzQyc2o1VTI0Z2ZhR1VxY2FCU0FzMmM1QXlJN0IyQUk0Q1AyK05aenkzVnpSNDZVaW5TbUlXUXlBSHFkVDRQTnpXc2ZkZGo0cGdQTDdUTStFTXA1elYiLCJtYWMiOiI1MjkyZjI2Yzc2NmY3YTljYjVkMGJhMzY2MjU0MGUwMmJiNjA0YWMxNjdiYjM5YjQ2NDZjNjU3MzgxNjY5NWJiIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-09 15:04:47','2026-02-09 15:04:47'),(8,'GET','[]','http://127.0.0.1:8000/storage/theme/1/pVq7CTBq4XEdWUAh7xNFZGsQCNktSyZZWFkux7qd.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IlEwWHdyeVgzeWI3SXdWV3BHM1V2YWc9PSIsInZhbHVlIjoiSTAxYm41WlRPUXRsWWxCbTlHQm5Yd3hLZkhuZFZScjR5ZjZzcS81OVRPeXhzajFYTXZkSWE1YW5pVWFrYUxzdnlGYVRkZ0p3RHpkV21STHhCaVVFWUpPVEpldzNPSDZ3SmEwanM0RVRUYU8xTHV1dHhEZ0dwMGFFaFp6K1J4MEsiLCJtYWMiOiJiMTk0OTFmNzI0MzgwMzZhNjFkODJiZjk2MGYyYjlhODA0YmM1NjllNTFhNDM1ZjI2MWZhZjZiYmU5Yjk2ZTYzIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IkFidTB5TUF4bWpIcjlxS3VwZWVOMFE9PSIsInZhbHVlIjoidUZqTmZUbDY1Nko0enR2UUExVDNka0szN2hXSldRZ1R5UFZUeENUNGlJUzQyc2o1VTI0Z2ZhR1VxY2FCU0FzMmM1QXlJN0IyQUk0Q1AyK05aenkzVnpSNDZVaW5TbUlXUXlBSHFkVDRQTnpXc2ZkZGo0cGdQTDdUTStFTXA1elYiLCJtYWMiOiI1MjkyZjI2Yzc2NmY3YTljYjVkMGJhMzY2MjU0MGUwMmJiNjA0YWMxNjdiYjM5YjQ2NDZjNjU3MzgxNjY5NWJiIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-09 15:04:47','2026-02-09 15:04:47'),(9,'GET','[]','http://127.0.0.1:8000/storage/theme/1/DR9Gfl58aShVxfHlwawXWGWVNivrd45PXKIj25CZ.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IkVramxRV3hjRmp3NTNQQzRJaG9ra3c9PSIsInZhbHVlIjoiT3czeUZydmY2NWlqY1JzRnVjdDNUUTN2WnBqUjBrcWhMZGdNY25TN01DSlZINXRVaEdXaElERno2b3hUckk5SC9HMnBaQmNrRTF3aXI2ak4zZy9kK0pOUG1QUWJsRzNqOUFidzdGMDJXMzBWNFRONWhlcWJiQTVDMVI1QkRRcnkiLCJtYWMiOiI1MzUyNTQ0NjI2OWMxYzBmNGU4ZGY0NjhmZjU5MjJjNDY4YzdhYmI3MmEzMmU4MjRjYmVmMjE4NWFkY2M2ZTMyIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6Ijcra0xyZEJXRk1Bc05DdXNBcnJYcHc9PSIsInZhbHVlIjoicW1OcGE3OVZ6RmtMOG14K2oxc2d3ZGtEbm81ZjBLMFlhTjlWNEE3azRpdHVuVzdKc1BKL3lpMEVhWDBhNVZwa1U4bGhhR01TU1ZqcWlVbDdrYTdHaDNjNGV0aG9GWWVsRWZUM3owRjM5bWNMVGpsL3RLWjJKMk1rSG9hR2h0UGQiLCJtYWMiOiJjMDY5NjI5ZWZjZDBiODc3MTc4YWJhYjBkMDgzZjdlYzYzMWIyMDQ2YjRjYTA3YzU4NDc5YjgzYmEyYmQ0YzhmIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-09 15:04:47','2026-02-09 15:04:47'),(10,'GET','[]','http://127.0.0.1:8000/storage/theme/1/d0BWGwWRW2hCSVY6njCd9MYf14RRJhMJioixqdss.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6Ii9tbnNHVUZ6OWxWZ1dHUE1yN0RkMEE9PSIsInZhbHVlIjoiOHJHZVVYWnZNbmtDMUltMG5acnNFcVJXelZMdk5PaEVLQWh0ZVo3aUI2SEhsU0xrTWRFZGNyaEpzcWdjVXFsellsK2FJYW9hZk41WjBQR0lSNWR1TmU5NU1kK21PcXB0ZjYxRnlwMmd5ejloNjVMb2VUWmg1ZnBYc1QvUFBRbXoiLCJtYWMiOiIzYjFjNDc0NDI3OWFhMTEwOWY0ODAwMjNmNmM2YTQzNDI2Y2FkMWYwYjE2ZjE5MmQyZDVhY2VkMmY4MDE2NWRmIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IjV5aHlVdHg3UG9PcUVvdXkveEdhWmc9PSIsInZhbHVlIjoid0JzWVNYUUVnTHBod1NpQ0x1SWw4ZThBVk5DU0N6Q1ZaT1Bnb3l5YTNuUDYxZjVOUnhuQytKNlRQbnFYcTV4UmVaN1VqV1NSaE4xcVBLKzNhR3FNdUl2Ly9RUlFjcTJzckxEZ3FULy9vS2hyRXdreWNRSXd6T0pQN1JiSnZkYzQiLCJtYWMiOiIwOGUyMTFiNDJkNjBiMmEzMWU2NGMzNjllNDQ4ZjIzMTZiMmI1MjNkZmIyYjNjMzBhM2I5MmNmMDgyMWE4YTc1IiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-09 15:04:47','2026-02-09 15:04:47'),(11,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"bagisto_session=eyJpdiI6IitrcFpmVTdDUGlaTE0zZ3Urc3Zlemc9PSIsInZhbHVlIjoiZVhiR1h6Ym5lZVpqc0N1VjJtNUc3WHpmSVhJMUlkOHd4VitzTitDOGY4Q1labTJzcEtQMnFITTFPdDAzZ0ROY2VQUmtYbEQxTFAyR0RheHdBdFU1QjhLNDhqZkllN0NTaGhpYzhiL3BuY0FlWW1JNmRENWVaTG5MdUVBVExzWisiLCJtYWMiOiI1M2UyMmQwZDViOWQ4Yzc2MGRhZDlmOTYyMjIwMWUyOTBhMDNhNWY5OTM5MDVjZGI5ZTU0YzM2YTE5MzBlNWZjIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-11 06:29:30','2026-02-11 06:29:30'),(12,'GET','[]','http://127.0.0.1:8000/apple-touch-icon-precomposed.png',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Safari','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"connection\":[\"keep-alive\"],\"accept-encoding\":[\"gzip, deflate\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Safari\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-11 06:29:32','2026-02-11 06:29:32'),(13,'GET','[]','http://127.0.0.1:8000/apple-touch-icon.png',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Safari','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"*\\/*\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6Ik5CeDF0eFVxL09lZjIxdkRhamh4Y3c9PSIsInZhbHVlIjoiaXE1ZUNKRHlHZkZZS0w3SWkrRFQ4WWhiMmJ1VTJwdGZSZTdQUCtnTkVCT0RiSTBFZVdWTWhVM2hWRDJjVGRGNDQ0cUdvbDNZcVBDeU9RT0Vua0dsMzhWOVpmSko1RWdlN0FQRFF6N285MWx3UzBDQ1hIRDFZWmhJenVCU1UzMzQiLCJtYWMiOiIxYzIwN2I2OTkwMWQxYzA4OWE3NGE4ZWRhYjM0NTJmMzI3MGY5NmI1ODZhYjIxMDc1ZmJhZDdmNWRlMWFlYTAwIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6Im9LTm1xdEthK0dkU2JRMURnZFNXREE9PSIsInZhbHVlIjoic096bC9ES3I5ZnczK3RWb2JzNDNKSWRZWkM1VTQzM0RDL2hoS20vTjByUjFNbTF2NUxUQXdTMlJOY1FNais3c1MweGNsa2hnbWZESWNXU0dnUDVZTWlHOVlGYy91V3V5Q0kzWnZhOWFNdDFsRkVweEo0UERKOWFSZWtVWjNQbVIiLCJtYWMiOiJhZjhjODE0ODIxMDJlYTdmZTJiOWNlOWEyYTI2MTFhMmYwZDE4NWVhMDIyNWJhN2I2YWFkMzliNGM2MWM0ZWVmIiwidGFnIjoiIn0%3D\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Safari\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"accept-encoding\":[\"gzip, deflate\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-11 06:29:32','2026-02-11 06:29:32'),(14,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-18 12:31:45','2026-02-18 12:31:45'),(15,'GET','[]','http://127.0.0.1:8000/apple-touch-icon-precomposed.png',NULL,'[\"es-419\",\"es\"]','com.apple.WebKit.Networking/20621.3.11.11.3 Network/4277.140.33 macOS/15.6.1','{\"host\":[\"127.0.0.1:8000\"],\"user-agent\":[\"com.apple.WebKit.Networking\\/20621.3.11.11.3 Network\\/4277.140.33 macOS\\/15.6.1\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=7, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"connection\":[\"keep-alive\"]}','','','','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-18 12:31:47','2026-02-18 12:31:47'),(16,'GET','[]','http://127.0.0.1:8000/apple-touch-icon.png',NULL,'[\"es-419\",\"es\"]','com.apple.WebKit.Networking/20621.3.11.11.3 Network/4277.140.33 macOS/15.6.1','{\"host\":[\"127.0.0.1:8000\"],\"user-agent\":[\"com.apple.WebKit.Networking\\/20621.3.11.11.3 Network\\/4277.140.33 macOS\\/15.6.1\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=7, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"connection\":[\"keep-alive\"]}','','','','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-18 12:31:47','2026-02-18 12:31:47'),(17,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IitWZEYrWFlBaUJJcVlJNTN6STl6Q1E9PSIsInZhbHVlIjoiWFQ1RDlpNGVZK0IzUU04eUxiNW9tYVdSNFUzckFodmh0QnIwcUtWZ3NHWlozaWlTNWc0V1ZESVpNNnRqbjJuaVJnbzdSTXFuM1FRc3lNM1dyVU11TTlYNE16MXVzQUpONWFYVkduZmRjMk15TjFmc1FsWlUrelhlR05OUlFSVU4iLCJtYWMiOiJkOGU0NGMwZjRjYWI3M2EzMjRmMWFhODc4OTgzMTlhYjYzMjIwNzBkNTI5ZWE4YTQ0ODYyMzFiY2UxZTAzOTM1IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IjBFL29FQUxuMnN5UjAzSlFhU3NUVlE9PSIsInZhbHVlIjoiNmtXNjFWek5oaldUbnlmaG1pVmpOQ3Jqa1ByTWdleEFiS2QwbTB1elR6eUJjRVlUZkF5ZnZCbjJNdU1tL0J3NUI2amI3QVViZytJKzREOXlzZkRzZ1U1R1ZGSDlIL1h3cm9GZ0JPKzZGQktqaXF3WmdSb3cyMkhzTTIzSzAzcjEiLCJtYWMiOiJhOTE1Njc2ZGYyY2U1MTg5NzE0NWNhOWE5ZDYxNWYyMDE2YjM1NTVhMmFhMTcwMDhhOTkyY2JiZTM4MDJmOGMwIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-19 05:31:46','2026-02-19 05:31:46'),(18,'GET','[]','http://127.0.0.1:8000/storage/theme/1/VQPAI13PuJpYYnbyr6cT0BTcTRiSVi2OGXruHU30.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6Ik9tOVFWUlQrb1hBVzNiY0pIZDRGYmc9PSIsInZhbHVlIjoiL2dMUm9vSEFyc3Z0K09nNDhUQ2tIMVlrSERjMzZKRmZadGZFaEZkWE1jK1lmVjBUZE9KSnFEcGVSVEdWSzhCTGUyV1N4djVLa3BuRFNKM0wwYWdoOTh6Q3dTVkN3U2JGOG9VTVQ0TytmSkNxK2hyemo1WnQrTzY4VGhPRjJHOWciLCJtYWMiOiJhMDk1M2Y0NDY4OWRhNTA1MzFiNDkzMmFjODk5ZDc5MzBmNmEyZTIwZDNjOGZkOGUzZTliMGI1MGYzNDU2MjgzIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IjJxdWQ4R25GRGFiUWxJUCthUUhiUUE9PSIsInZhbHVlIjoidk1vdG1FYWR2TFZiYzN5cWRGRDVSMno0Ni85bkUycG5VNVJvMVRaZmR0ZnA2eHR2cERkbk04VmFjZHU3NTA5aUlOeWtWSUFLNDRsZlF4YlJ3SDl5Yi9IYWtLdVlMTmNOMm5ic0VucWdWM08wWEw2dGhyU0g2alRIdTFVR09XWDIiLCJtYWMiOiJhYjJlYzVmNDhhZmZkODk2MWVlYmE0MjBlODM3YTc5N2U2YTlhYTAwNmM4NTcyMjQ0MTUzN2ZiOTNkZDAwYzA0IiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-19 05:48:55','2026-02-19 05:48:55'),(19,'GET','[]','http://127.0.0.1:8000/storage/theme/1/2XNeeDVjgVyiUyLZU1FQgOhONB2F0VQbYQqB9yfh.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IlI1YmQ0c0w4MHJRL1dMV2tubXBhZXc9PSIsInZhbHVlIjoiQkVncC9LMmEyQ253SGVZWHZOTHA5c2FqODNzN3FFUlpPNGVidXJUd1F3clZJcjVKNGNrME1ZQndFcDBEUFZjalFoRWNiRFVPMmNjU0s1dXk3THVva1lHcW10Rzloc1FTcmZiQzBJNHVPR0o5amRjbVpJS1pONXgzSC9NNjJOdkMiLCJtYWMiOiI1YjBlMWMyYzJiMzdkOTc1OTg2ZjFiMDBlM2Q5MDhkZGMwZDc0YTgwZjA2MDc5NWZiZTgzZmYwYjMwMjA4YzAxIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IkVYaWp6RkJPNE5xeEg4eXhJYjI3MGc9PSIsInZhbHVlIjoiZFFNOHE4cHF1blN0MHBneC9xb3FMcFJnWnUzR1hKV1hncXdMNEpSYWtsdkNJR3owTDFJd01KNzd3Q2l0VFo4YThTRGN4TTErM0lHWkxkY2YxK2w2UnFPSlpKVGZXN1ltdVZQRm12TEJBN1FtTjJvRmZBVHA3Z3o3U0ZHYmV2ajYiLCJtYWMiOiJiN2E0MWU2MmVkN2Y1NThkNjdiNGEzNGY0M2Q2MTJiNjJkYzQ5MzYyMmU2Njk2ODYwNTkxZWIxM2Q5NWM2ZDU3IiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-19 05:59:16','2026-02-19 05:59:16'),(20,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-20 05:18:45','2026-02-20 05:18:45'),(21,'GET','[]','http://127.0.0.1:8000/apple-touch-icon-precomposed.png',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Safari','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"connection\":[\"keep-alive\"],\"accept-encoding\":[\"gzip, deflate\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Safari\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-20 05:18:46','2026-02-20 05:18:46'),(22,'GET','[]','http://127.0.0.1:8000/apple-touch-icon.png',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Safari','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"*\\/*\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IjZWRkdBMVpKV250dWZDblBuNkRKY1E9PSIsInZhbHVlIjoiUkkxTzJDY2FsSlA1UitrbG1FSnJSbGxtSHNtbWZ2ZzhsM1BvRC8yVGFKUFpDSVVwbW5wckZyK2cvVE9KSTExMER5NzNiMy9nZ1NXTUo2Y0VXbEtSYWJDRTh5NU4zcitzQTB1cjMyRVh4RENPRE1BRHVEN1N1Tk94T21Jc0tBSWEiLCJtYWMiOiI2MWExYjgxNWVjNmMyM2YyYTkwM2E0NWUzNmU1ZTc3Y2I2ZDBjYmVhZjZhMWRlMmEwZWViYzM5M2M1ZmIyMDUyIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6ImRGYVg1VDYvWEVJRzVWTlE5SVRBQWc9PSIsInZhbHVlIjoiSEJFY05adkY5KzFCZ3dXTHBqQ09oeDYwZUgrZFhhRFNwZW1DQ25qNVJXZWZlSkNvdjZjL056VVR0U3U2UVpJSzI3eFRyU0tCSFRzbFdTWlFwMUlWNjF1N3VrZ1JFNXJiaGFETElWbHBVNjgrY21WZUtUMDMwYldsS1NRU2gwcTAiLCJtYWMiOiIwNDE0YTllMWViOTdkYTI0MjBjMWE1MzViYzkwYzVlNGJlNTIzYjMwMDY1NzE5MjlmMGUxMTlkYmRkNzMyMmE3IiwidGFnIjoiIn0%3D\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Safari\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"accept-encoding\":[\"gzip, deflate\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-20 05:18:46','2026-02-20 05:18:46'),(23,'GET','[]','http://127.0.0.1:8000/buzo-jiren-blanco-drop-db01','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"same-origin\"],\"upgrade-insecure-requests\":[\"1\"],\"sec-fetch-mode\":[\"navigate\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-dest\":[\"document\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6InprZmQ4dGovZ0d4bWhYSXdIQnpGZ3c9PSIsInZhbHVlIjoid3JuQld1ZkRZMXM4amtndzMySkEyV1dFVmwyZVVpUW9Fa2lMeUNVM29mV2toSWVGMTc1WkVLOW4yMlJXaWxoYzZmcS9aR09vb3l3alhEUkR3bUEwNEFCY2tKM01HandBQzlmNytId0lWWk1OVVZSODlnSktKbnRvdDNHSCtLZmciLCJtYWMiOiI4YTQyZmU5ZDQ3NjRkNGRmZWE1NmFlZWVkN2U0NDlhNWEzZTQ4MjllZTA0NjUwZDkxYWNlMjBlOTcyNjIzM2IwIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6ImppcDN6aml0V0llbzFrdmJ5TWZldHc9PSIsInZhbHVlIjoiWXNWYXJXVTIwd2xveGdsWXQrMzJSMDJUcENPMHhKOHNLcFpHb0V0ZEVJUmowR3ZKZWJPcEl5V09MRHNpVGNYTGR4OVpKalVjc2xxc1M0eDY3ZlNkRmtzd3FjK2RmNXNxOWlTUHlYY3dBSTZ3RGhCNHptYVhTQW5kR1FNYjZTS1IiLCJtYWMiOiI0YWFkMWJhMjY4NDgyMmI2ZjYwOTAyNTZkOWRmMDY3MmNmZDYyYmVmNzUwNzY1NTUzZDhhOTIyZWRmMDJjNTM2IiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1','Webkul\\Product\\Models\\Product',15,NULL,NULL,1,'2026-02-20 05:50:17','2026-02-20 05:50:17'),(24,'GET','[]','http://127.0.0.1:8000/camisa-giren-negra-drop-db01','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"same-origin\"],\"upgrade-insecure-requests\":[\"1\"],\"sec-fetch-mode\":[\"navigate\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-dest\":[\"document\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6ImNrMzRnQldKbDAydVVGdHJkaThTUHc9PSIsInZhbHVlIjoiZVdzN0N2K29RNFl6M3hsM1lTbFlhSDk3K25wWktNSE1qN2pKYTNJQ1Q4WWEyaEVwcVZLYWZoRkxqVHV2Y2loZUsraUlHcVRMclY0NnBFZndrRHhUQmFMendzUFAva2Nmdi9uVUFLampWNm9ycXVpQjhxR3hyakF1VmlVNTJSUzQiLCJtYWMiOiIyOGZjYzA2ZWI4NGFiMWQ5MzU0ZmMwZjYyMzU4MzU3MmQyMzAwMjZhMjQzOWMyN2Y5NzczN2Y2NmIxZjVkODg2IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IkYybmN0dU5DYlR3Z0o5YnVnWG5jZlE9PSIsInZhbHVlIjoiV1JaQ2NCK0Z0dngrYjk0U1hiOW1YdlhMQnRHLzk2bmxzQUYxY2tTakUvbGNtL1BMQ3VtNWx4V2I3N09mbFFCaE96NU9YVFZHQU1oalVrZ3QwT3Ayb3lrUVozSHBobjZQcVl0aXpuaER5eU41a1RKak9kQWhUUEhrTmtMamxpTkYiLCJtYWMiOiI3MDZjMjE2NGYwMjBhMWE4OGMxMGY3OWI2NGQ2NzQwYmUwNDQ5NmEyYWFjOTZjNGMxMTc3MjdlNDZlOWY4NTFjIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1','Webkul\\Product\\Models\\Product',14,NULL,NULL,1,'2026-02-20 07:05:58','2026-02-20 07:05:58'),(25,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-24 10:23:30','2026-02-24 10:23:30'),(26,'GET','[]','http://127.0.0.1:8000/apple-touch-icon-precomposed.png',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Safari','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"connection\":[\"keep-alive\"],\"accept-encoding\":[\"gzip, deflate\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Safari\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-24 10:23:31','2026-02-24 10:23:31'),(27,'GET','[]','http://127.0.0.1:8000/apple-touch-icon.png',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Safari','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"*\\/*\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IncyL3ZUNkxVU01ZdmZyam1jUnhLVHc9PSIsInZhbHVlIjoiY0JpOHB5T1lPS1BZL2ZuYzFSV1JqY2pBMFNLaEFBNjEwMWV1Q3RSYndFZHRCb3VId3hteWNNckdxV1RhK0xCazRzWk8rU3k4dVVtYzliejN2S09PcXFhTnpvVDl5TnRsVWk3SzlsSjZPVThucUtNK1JRSmtqSFlackhhc1BtOXEiLCJtYWMiOiIxNTgzNGNkMDhhMGNiZDRmODkyOGRkYmExMTliZjE3YWUxMzZjNjM3M2MyMGQ4NGQ1M2I1YWQ2ODcwOWVkYmY2IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IndlaUFseVJyYVVhSW91QXE3bFRjMFE9PSIsInZhbHVlIjoicVU0OWdBcUVYaG9yY292dVlaMHpQQ2tBaHU4OS9CNEdTa0lvM3dtbFNGaHUzdlZNVTdqUC8yVFVQVTEzNVFpZXNrKzRqdHkySXZTRThBeCtqMXlaNXpYTmkxR2xxUWt6eFY1a3ZRVDVZeXJmcTE5MEt0S1VRMFo4c3ZpdzFldUQiLCJtYWMiOiI3Y2M4YWZkYzg1YWIwNzhmY2I1YWYwNjJmZjEyMDE1NzBjNDJjODQzMzZjZjQxY2I4NmU2OWEyNzdjN2Y1MTY3IiwidGFnIjoiIn0%3D\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Safari\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"accept-encoding\":[\"gzip, deflate\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-24 10:23:32','2026-02-24 10:23:32'),(28,'GET','[]','http://127.0.0.1:8000/.well-known/appspecific/com.chrome.devtools.json',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36','{\"host\":[\"127.0.0.1:8000\"],\"connection\":[\"keep-alive\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"sec-fetch-dest\":[\"empty\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/145.0.0.0 Safari\\/537.36\"],\"accept-encoding\":[\"gzip, deflate, br, zstd\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IjM2RVFrMXYyQ2xRcTMxNjRYTGpuSFE9PSIsInZhbHVlIjoicjVaZU5jeVgxVjNEaE9pQmxkMkJ5MG1TWjNjdGs5WkZ5QTNIK2sxRDhJdVJlYkFkb0t6SVRCQ094QUt2aHpBY2w1SjM1NHZ0QVI1blFSVXBIV1ZKeS9tWmFGVVM0Q2ZOL00vUWx6VFZlWUdiQm9xdUpDTkRJTFZvNE51S2kyTzgiLCJtYWMiOiI5YjNmMGIwMTM5OWE5YmQyNjI2NzQxYjAxZWQ0NGI1MTk0MTU5MTE1ZDRhNmEzOTUzYzgwOGM3MjEyNzNkMGNmIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IjAwY0dVS1BCT3ZEaVNpbE12NmsyQ3c9PSIsInZhbHVlIjoidHpJNmNkdUdST1pobHRmVDVpMWdSNHVINEhNWEsxUkJjQTV1VUNYNThHTTZacTZhQ0g5WHBUejZxY0ltK096ZkV6dnZCMU91cG9BemI2eERxbnc0QzJuM21LYURQWVFPZW5wSUd1c0htQWdpUW9GQWhLYkRtbDU4ZktkYzdITHYiLCJtYWMiOiJhZWJhYmY5YjhlNjY1MGY0ZjIyNjgzNWM4MWVmNTRlZGFlZjNkN2NiNjYwNzQ5YTM2OTY1MzJiNzNhYTJkZjE1IiwidGFnIjoiIn0%3D\"]}','Macintosh','OS X','Chrome','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-24 13:48:58','2026-02-24 13:48:58'),(29,'GET','[]','http://127.0.0.1:8000/admin/settings/themes/edit/storage/theme/6/E1@2x.webp','http://127.0.0.1:8000/admin/settings/themes/edit/6','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/admin\\/settings\\/themes\\/edit\\/6\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=7, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6Ik9lZnMyUWFpY1czNlhOM2tiTlBRZEE9PSIsInZhbHVlIjoiallyeDJWL21KZzZDaU9jRC9jbW5LSGRCWWJQK2lHUFB2cjNoRUUrY3YyVm1zT3pNbjJFb0FSWnVyc1JhcDZoaVdQL04wZVM5TVk2ZW1QU3Y5M3YyOFdMbmxINVRLazFCL3AxaTlYNGxGYkVsR3NYdGtJLzZQNkdTZDZTRmc4YWUiLCJtYWMiOiI0MWIwZDBhNTZhNTY0M2NiOWIzNTlkYjMyODEwOTk4MDg0Y2M5ZjczMTgyZDJkOTZjMjlmNjFkZmViZmIyYmFlIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IjkvMUR0T1k4dmM5eVdXQ1VSVEdzMVE9PSIsInZhbHVlIjoibjNFTkNyRTkyOEVMODdJbHpmdS80NkthMjlWLzVmbEluMlhZSFY4VUx5b0srSGxubzBjY3dpbm9qS2NiYldqYTVGSFBTdWVHcXVYemUvU3VlcllSL3BBMWJEZ2VhK0NuaHVrbGNNNndXR2UybnlxRTRWYjcva2RlSUVORTM5VFUiLCJtYWMiOiI5ZTFkODc0MjM2YTZmM2FiZjc4NjJlOTFiODJjZWQxMzk3NDEzNmJiM2M4M2UwZjhiMWVhY2IwZjc0ZmRiMmFiIiwidGFnIjoiIn0%3D; dark_mode=1; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-24 14:00:17','2026-02-24 14:00:17'),(30,'GET','[]','http://127.0.0.1:8000/admin/settings/themes/edit/storage/theme/6/E1.png','http://127.0.0.1:8000/admin/settings/themes/edit/6','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/admin\\/settings\\/themes\\/edit\\/6\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=7, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6ImZ1QkMyV01NTkM5L1U4Q2hwVzhPWVE9PSIsInZhbHVlIjoiaUxRbVZSRzhjbnR2RjBaMG1tRDFtUW1RWVRqQ2RHQ1l1bTczZlpDVHp3SVo5Mnlkei9JR2dwQzE4YlJNWkhYR0pyeGh2Y1RDWUlCVVZyUXh6MVZPSzFQVE5nT1lId2w1Zk80TlJpa2J0enhhRjh1aHpMbGpUMUwrSzU1YW83a3MiLCJtYWMiOiI5ZjY2NmM3ZDliNTRlYjdlMDQ5NzhiNjJkNWRjYzJlZDliZGE1N2FjNjRiNzc5ZmMwZDVhN2Y1YzdmZTViYzhkIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IjBwM3R5UHZTTjlIbjU1MmovRWFVdHc9PSIsInZhbHVlIjoiVGY2Y2ROcG0rTWRiZWR3ZTE3dGJxdlg1YjR2UUVMN1dkMC82ME5SSmFuMitIRlFDSEZ5bnZyM3JETjhrS2hJRkpBbFhVa0ZSZ0dwVFhLdFFQQ3VOS2tmMS81bURQSkg4cUF4ZStMNjFqcjRqSzl6QkcyUkhjbEpHR1VZYTM3K2oiLCJtYWMiOiI2NjYwZjYzNjRmNjIxNTFiYTcxYmM2MDI1NGUwZGM0NTY2ZGE3ZTIzOTAxZjkzMzExZGNhMTkwOWEyODFlNTdjIiwidGFnIjoiIn0%3D; dark_mode=1; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-24 14:00:58','2026-02-24 14:00:58'),(31,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IjRSeWZJK25ncDdwU3l4bUJMUkZ6bWc9PSIsInZhbHVlIjoiUU0zc3BZVjlxUVIvMVY1SUdhRlREcTBvUXF4ZWNZb01OV2ZvZE44cVpmQ0xyRVQ4eUoxQjJabzhZcFk5UEtvUEtHRXc1Vm1NTkI1QWxyNHBnWjczMVQrc2JLc0JzSEN2TjFlY3pwcTlKNW9xK0I3WFlmN1k5amdXdHliMmVWcXgiLCJtYWMiOiI2OGQzYjAxM2VlMTlkYmE3N2RlOTQyYWRiYjFiNDgzNTQ4ZmQ2YjU5NTI1NmQ0N2UzODA2MDE0YzEwMTQ0MjUzIiwidGFnIjoiIn0%3D; infinity_session=eyJpdiI6IjhkOWZYWHdWTVpJVFVNczhIN21mSnc9PSIsInZhbHVlIjoiZWN6TE51NFhoelRDRHZiQ2tsU3g3bFN5Q2NBcWpWMDFKa3lxYm9VU2VuL24xQ0Vnek1NS05vZFdiOHZkL1gwcDcrQVpXZUcvL0o4ZHRsZnZnMzJhdlpHaGlrRXlKTDdqWXBxMHVMZzltOWJUNXFGdTFic3IwT1JYSXZSOGZwRWciLCJtYWMiOiI1M2VmOWE1N2JlMzFhMTQ1Njc4Nzc0ZGY4YzUzNTc3MjQzMzM5M2MwNjc4NGVmN2ZkNGQ4YjdlYWE2ZGUwMWNhIiwidGFnIjoiIn0%3D; dark_mode=0; bagisto_session=eyJpdiI6IklLZHFsLytHNHZ5SlVBbysxazdFY2c9PSIsInZhbHVlIjoibmZJVnBKWk9yTzQ4UStyejltQUZGT2U0anNVZmtQVlJxYmlPQ1Z5WmU5YjRMTHBLbWtLaEhEazE1d3d0TTdaQm56a21NTzNVSU4vclpRV1o2T1hUcVBubkdIcVZOa0NMSE1ZdjdTVlNuRUk5UlprNCtkR2hibEJLb2k3dktHaFAiLCJtYWMiOiI3ODQzZmFlM2U2NWM4NTJmZDU4YmJlOTc2NzEwNjQzNzhjMmU2MzRlNTQ4YzJkZDY4OTQwNjQ4ZWEzMzcyZTIxIiwidGFnIjoiIn0%3D; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:05','2026-02-25 14:56:05'),(32,'GET','[]','http://127.0.0.1:8000/themes/shop/default/build/assets/bagisto-shop-BHAKyv0r.woff','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"font\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"*\\/*\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=3, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6Ikt1Zm4vMnhGWVV1Y1M4aGtGTlFaOFE9PSIsInZhbHVlIjoiQ3Q0azN5dVVIRC83VUFUdmdWbSt6REpFWmdGWnFIZkF2Zk54MEJsOFRZV0JZTHBsVzdOeWZOQW5WemdyWnQzNkE4WFB5ZjRnRDZsMFRIUGNCSWI4MkJFdENYdmgzSmw4ZnBCeWNXYTlmdU9Zd014WnF6OXR0aG9MbDY4eHU3WmEiLCJtYWMiOiI5OGJkNzk4YTMzMWY4MjlmZjU5NWZiZmEyY2RmZGMyYjY3NDBkMjE2ZGUzZjk0YzBkZTg3ZDVkNGE0ODI5NGIwIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IlJSWGp5SmFNNUtuVVpKblJCZGc5UHc9PSIsInZhbHVlIjoiT2h4dDhqM1doRnoyRXJIejVxSmFkMDN6ZlBKbUo0NmNZTVFkY0MzTVA5dndWaEwrY1NrL2hkWHlOd1h4TXNwSWNsSzdKT1d2RGhPbUxDaXYrcFhsaVVPTTB3cS93UHpiK3YveVpjbTVGbHh2VUFsSWdpTFljMHg4dUdZNHA5MmoiLCJtYWMiOiJjYzdlNDA1OGQ1MmM2OGEzODgyMThmYzA3YmRkZTFkMzM1YWU1YmZjMWVlYTI5ZWFiYjY1Zjk5YjY2NjE5YTk3IiwidGFnIjoiIn0%3D; infinity_session=eyJpdiI6IjhkOWZYWHdWTVpJVFVNczhIN21mSnc9PSIsInZhbHVlIjoiZWN6TE51NFhoelRDRHZiQ2tsU3g3bFN5Q2NBcWpWMDFKa3lxYm9VU2VuL24xQ0Vnek1NS05vZFdiOHZkL1gwcDcrQVpXZUcvL0o4ZHRsZnZnMzJhdlpHaGlrRXlKTDdqWXBxMHVMZzltOWJUNXFGdTFic3IwT1JYSXZSOGZwRWciLCJtYWMiOiI1M2VmOWE1N2JlMzFhMTQ1Njc4Nzc0ZGY4YzUzNTc3MjQzMzM5M2MwNjc4NGVmN2ZkNGQ4YjdlYWE2ZGUwMWNhIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:05','2026-02-25 14:56:05'),(33,'GET','[]','http://127.0.0.1:8000/themes/shop/default/build/assets/thank-you-mhMpuEVL.png','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6Ikt1Zm4vMnhGWVV1Y1M4aGtGTlFaOFE9PSIsInZhbHVlIjoiQ3Q0azN5dVVIRC83VUFUdmdWbSt6REpFWmdGWnFIZkF2Zk54MEJsOFRZV0JZTHBsVzdOeWZOQW5WemdyWnQzNkE4WFB5ZjRnRDZsMFRIUGNCSWI4MkJFdENYdmgzSmw4ZnBCeWNXYTlmdU9Zd014WnF6OXR0aG9MbDY4eHU3WmEiLCJtYWMiOiI5OGJkNzk4YTMzMWY4MjlmZjU5NWZiZmEyY2RmZGMyYjY3NDBkMjE2ZGUzZjk0YzBkZTg3ZDVkNGE0ODI5NGIwIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IlJSWGp5SmFNNUtuVVpKblJCZGc5UHc9PSIsInZhbHVlIjoiT2h4dDhqM1doRnoyRXJIejVxSmFkMDN6ZlBKbUo0NmNZTVFkY0MzTVA5dndWaEwrY1NrL2hkWHlOd1h4TXNwSWNsSzdKT1d2RGhPbUxDaXYrcFhsaVVPTTB3cS93UHpiK3YveVpjbTVGbHh2VUFsSWdpTFljMHg4dUdZNHA5MmoiLCJtYWMiOiJjYzdlNDA1OGQ1MmM2OGEzODgyMThmYzA3YmRkZTFkMzM1YWU1YmZjMWVlYTI5ZWFiYjY1Zjk5YjY2NjE5YTk3IiwidGFnIjoiIn0%3D; infinity_session=eyJpdiI6IjhkOWZYWHdWTVpJVFVNczhIN21mSnc9PSIsInZhbHVlIjoiZWN6TE51NFhoelRDRHZiQ2tsU3g3bFN5Q2NBcWpWMDFKa3lxYm9VU2VuL24xQ0Vnek1NS05vZFdiOHZkL1gwcDcrQVpXZUcvL0o4ZHRsZnZnMzJhdlpHaGlrRXlKTDdqWXBxMHVMZzltOWJUNXFGdTFic3IwT1JYSXZSOGZwRWciLCJtYWMiOiI1M2VmOWE1N2JlMzFhMTQ1Njc4Nzc0ZGY4YzUzNTc3MjQzMzM5M2MwNjc4NGVmN2ZkNGQ4YjdlYWE2ZGUwMWNhIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:05','2026-02-25 14:56:05'),(34,'GET','[]','http://localhost:8000/storage/channel/1/5H0CFgfczt1p1iJGGw3Oi0MEgYbI9gp0cR8PBmux.png','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"localhost:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"cross-site\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:05','2026-02-25 14:56:05'),(35,'GET','[]','http://localhost:8000/storage/channel/1/e4CvjxSUmbXAChxTWsxIGI3NXPSsmvvVu25KglZk.png','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"localhost:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"*\\/*\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"cross-site\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=3, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:05','2026-02-25 14:56:05'),(36,'GET','[]','http://127.0.0.1:8000/storage/theme/1/svPbVMqDp9j9oTbIfeqFM8tGKXeV9H0qPDUNJnCl.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6ImZOb20zRjBNeHBsaWFVclBrSWlBM1E9PSIsInZhbHVlIjoiRXZ0Y2V4OUJCUjR3WHRLejk2L2w3WklrOW1HTlYrRmV3aWU5a3l4TGxLNnhnYmgvakJIYkJKK3Bic2dSM3BEaWpFK0t1VmMxaHdQcVBRVnc5NjJjTHhGREl1c1pzd0xWSHZOWC9ablZ5bHlsejg4SzlXTWtIVXJqOU5tVncySVkiLCJtYWMiOiIyODdiNTU5ZTUwNjRjMzQzMDhmNTNmN2IwZDFlYmE5MmRmM2Q4ZTczYjBkNmZhZWUzZGNjNWE2YTZiMmRkNDQ4IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6Imp1ZkZSZ05haHVNSUdjUTdjV0tQbmc9PSIsInZhbHVlIjoiWVp4QXBHMUhGb0QzRys1S3p1NXRkVU5WNnJzWk9MekkyZmhGWm9MWStLMlE1bXVkQk10SjY5c2Z1UFJpZGhDNXJsTWlIaUk1cGFva2FPRlp3SzQrU0xubXdiOEdPbTRBOWFXeDNXcGhNQnVpaTU5TURyUTB3UEo0VlVxdDlINDUiLCJtYWMiOiJjMzc3MTY0NGI0Mzc4NzIxMjBlZjMzNGI0OGI1MGUzMzIyYWVjZTU5MzU1YTdmYmIxNDUwZWY5NDY4ODA4MWEwIiwidGFnIjoiIn0%3D; infinity_session=eyJpdiI6IjhkOWZYWHdWTVpJVFVNczhIN21mSnc9PSIsInZhbHVlIjoiZWN6TE51NFhoelRDRHZiQ2tsU3g3bFN5Q2NBcWpWMDFKa3lxYm9VU2VuL24xQ0Vnek1NS05vZFdiOHZkL1gwcDcrQVpXZUcvL0o4ZHRsZnZnMzJhdlpHaGlrRXlKTDdqWXBxMHVMZzltOWJUNXFGdTFic3IwT1JYSXZSOGZwRWciLCJtYWMiOiI1M2VmOWE1N2JlMzFhMTQ1Njc4Nzc0ZGY4YzUzNTc3MjQzMzM5M2MwNjc4NGVmN2ZkNGQ4YjdlYWE2ZGUwMWNhIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:06','2026-02-25 14:56:06'),(37,'GET','[]','http://127.0.0.1:8000/storage/theme/1/TmoZ3dJeiC0Pswaug0yWLQbexMTbRhGHlM5PBpVI.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6ImZOb20zRjBNeHBsaWFVclBrSWlBM1E9PSIsInZhbHVlIjoiRXZ0Y2V4OUJCUjR3WHRLejk2L2w3WklrOW1HTlYrRmV3aWU5a3l4TGxLNnhnYmgvakJIYkJKK3Bic2dSM3BEaWpFK0t1VmMxaHdQcVBRVnc5NjJjTHhGREl1c1pzd0xWSHZOWC9ablZ5bHlsejg4SzlXTWtIVXJqOU5tVncySVkiLCJtYWMiOiIyODdiNTU5ZTUwNjRjMzQzMDhmNTNmN2IwZDFlYmE5MmRmM2Q4ZTczYjBkNmZhZWUzZGNjNWE2YTZiMmRkNDQ4IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6Imp1ZkZSZ05haHVNSUdjUTdjV0tQbmc9PSIsInZhbHVlIjoiWVp4QXBHMUhGb0QzRys1S3p1NXRkVU5WNnJzWk9MekkyZmhGWm9MWStLMlE1bXVkQk10SjY5c2Z1UFJpZGhDNXJsTWlIaUk1cGFva2FPRlp3SzQrU0xubXdiOEdPbTRBOWFXeDNXcGhNQnVpaTU5TURyUTB3UEo0VlVxdDlINDUiLCJtYWMiOiJjMzc3MTY0NGI0Mzc4NzIxMjBlZjMzNGI0OGI1MGUzMzIyYWVjZTU5MzU1YTdmYmIxNDUwZWY5NDY4ODA4MWEwIiwidGFnIjoiIn0%3D; infinity_session=eyJpdiI6IjhkOWZYWHdWTVpJVFVNczhIN21mSnc9PSIsInZhbHVlIjoiZWN6TE51NFhoelRDRHZiQ2tsU3g3bFN5Q2NBcWpWMDFKa3lxYm9VU2VuL24xQ0Vnek1NS05vZFdiOHZkL1gwcDcrQVpXZUcvL0o4ZHRsZnZnMzJhdlpHaGlrRXlKTDdqWXBxMHVMZzltOWJUNXFGdTFic3IwT1JYSXZSOGZwRWciLCJtYWMiOiI1M2VmOWE1N2JlMzFhMTQ1Njc4Nzc0ZGY4YzUzNTc3MjQzMzM5M2MwNjc4NGVmN2ZkNGQ4YjdlYWE2ZGUwMWNhIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:06','2026-02-25 14:56:06'),(38,'GET','[]','http://127.0.0.1:8000/apple-touch-icon-precomposed.png',NULL,'[\"es-419\",\"es\"]','com.apple.WebKit.Networking/20621.3.11.11.3 Network/4277.140.33 macOS/15.6.1','{\"host\":[\"127.0.0.1:8000\"],\"user-agent\":[\"com.apple.WebKit.Networking\\/20621.3.11.11.3 Network\\/4277.140.33 macOS\\/15.6.1\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=3, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IlRIOUdQZFZXSDIwWXNYTE1jdzRWR1E9PSIsInZhbHVlIjoiZktzUnF5RmU3cGpRYm5DRmlQTHErWENQY2ZBdlhORmlNdzY1UTFDQnFmeFh4SjlZYVRWZHF0V3BVa3R0ejF5Zm9oZXJJT0poek9hYnptOVZneXQyZUJwQnlzc0pPbTF6Z3ovTkdqRW94M3J2QmVwRlhCSEVxRVZTQTRHZ05PRUMiLCJtYWMiOiJhOTk4NDdlMTg1NTFhYWExYTNhYWQyNzZlMmRkOGRlNzgzZGRlYmNjYmIwNjJiMjkyOTc1YTAzNzk5MWU2OGFkIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6ImdSWG5mQTBGdytjaFphTlpmODdTeFE9PSIsInZhbHVlIjoiKytlb0tRVWdCdC9VVkc3Wmp2VldwU1ZiL2FQczRDY2NtUWhTeFp3d1cyd2JLMjFqWFc2VWpYUm5ORk53OUMxR1JYenRqYTF6c1R3RTQ2WmJYeG9YSkdTVjVpUWhtRzUzUjhncW9oaVJnS056LytvRWJUTWphOWlvbXlBdHlzR1IiLCJtYWMiOiJmNzlmM2FmZTI2N2VjNGIxOWZhMzE2OWY2NTU3ZWNiNzgyZTA5MmEwYjlkZmY4ZTRmNGU1Zjk0ODFjNjk0ZTc5IiwidGFnIjoiIn0%3D; infinity_session=eyJpdiI6IjhkOWZYWHdWTVpJVFVNczhIN21mSnc9PSIsInZhbHVlIjoiZWN6TE51NFhoelRDRHZiQ2tsU3g3bFN5Q2NBcWpWMDFKa3lxYm9VU2VuL24xQ0Vnek1NS05vZFdiOHZkL1gwcDcrQVpXZUcvL0o4ZHRsZnZnMzJhdlpHaGlrRXlKTDdqWXBxMHVMZzltOWJUNXFGdTFic3IwT1JYSXZSOGZwRWciLCJtYWMiOiI1M2VmOWE1N2JlMzFhMTQ1Njc4Nzc0ZGY4YzUzNTc3MjQzMzM5M2MwNjc4NGVmN2ZkNGQ4YjdlYWE2ZGUwMWNhIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','','','','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:21','2026-02-25 14:56:21'),(39,'GET','[]','http://127.0.0.1:8000/apple-touch-icon.png',NULL,'[\"es-419\",\"es\"]','com.apple.WebKit.Networking/20621.3.11.11.3 Network/4277.140.33 macOS/15.6.1','{\"host\":[\"127.0.0.1:8000\"],\"user-agent\":[\"com.apple.WebKit.Networking\\/20621.3.11.11.3 Network\\/4277.140.33 macOS\\/15.6.1\"],\"accept\":[\"*\\/*\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=3, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6IlRIOUdQZFZXSDIwWXNYTE1jdzRWR1E9PSIsInZhbHVlIjoiZktzUnF5RmU3cGpRYm5DRmlQTHErWENQY2ZBdlhORmlNdzY1UTFDQnFmeFh4SjlZYVRWZHF0V3BVa3R0ejF5Zm9oZXJJT0poek9hYnptOVZneXQyZUJwQnlzc0pPbTF6Z3ovTkdqRW94M3J2QmVwRlhCSEVxRVZTQTRHZ05PRUMiLCJtYWMiOiJhOTk4NDdlMTg1NTFhYWExYTNhYWQyNzZlMmRkOGRlNzgzZGRlYmNjYmIwNjJiMjkyOTc1YTAzNzk5MWU2OGFkIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6ImdSWG5mQTBGdytjaFphTlpmODdTeFE9PSIsInZhbHVlIjoiKytlb0tRVWdCdC9VVkc3Wmp2VldwU1ZiL2FQczRDY2NtUWhTeFp3d1cyd2JLMjFqWFc2VWpYUm5ORk53OUMxR1JYenRqYTF6c1R3RTQ2WmJYeG9YSkdTVjVpUWhtRzUzUjhncW9oaVJnS056LytvRWJUTWphOWlvbXlBdHlzR1IiLCJtYWMiOiJmNzlmM2FmZTI2N2VjNGIxOWZhMzE2OWY2NTU3ZWNiNzgyZTA5MmEwYjlkZmY4ZTRmNGU1Zjk0ODFjNjk0ZTc5IiwidGFnIjoiIn0%3D; infinity_session=eyJpdiI6IjhkOWZYWHdWTVpJVFVNczhIN21mSnc9PSIsInZhbHVlIjoiZWN6TE51NFhoelRDRHZiQ2tsU3g3bFN5Q2NBcWpWMDFKa3lxYm9VU2VuL24xQ0Vnek1NS05vZFdiOHZkL1gwcDcrQVpXZUcvL0o4ZHRsZnZnMzJhdlpHaGlrRXlKTDdqWXBxMHVMZzltOWJUNXFGdTFic3IwT1JYSXZSOGZwRWciLCJtYWMiOiI1M2VmOWE1N2JlMzFhMTQ1Njc4Nzc0ZGY4YzUzNTc3MjQzMzM5M2MwNjc4NGVmN2ZkNGQ4YjdlYWE2ZGUwMWNhIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','','','','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-25 14:56:21','2026-02-25 14:56:21'),(40,'GET','[]','http://127.0.0.1:8000/buzo-jiren-blanco-drop-db01','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"same-origin\"],\"upgrade-insecure-requests\":[\"1\"],\"sec-fetch-mode\":[\"navigate\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-dest\":[\"document\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6ImJ0MzlpMEY1WEJaajBGbVZob0JtRWc9PSIsInZhbHVlIjoiZzNzeC93aG42Qi9MbTNFN0JiM1JhVnM1ZVlWL2svbzFQTXFjYmJCZnlKN3NKUnQ3dDYwN2dMQk41NGpPUkU2QTNRUDgvKzIwdk5BZTdyNTdXNmNuQ3JMOGpyL2tDU0U1YUttT3l2K0NsUHJoUUVmd3VkZVdnN3RDNjNpUFhibUQiLCJtYWMiOiI1MGE4OTk1NjE0NDA0YWJhYjczMDU0ZWZmMWY3ZDRlOGE0MzNkYTJjN2YxYzBmMTg5NDc2YjJjMzE3MzA5M2U1IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6InJaaXFZM3pGWG5hM2J3L0FETUVjNlE9PSIsInZhbHVlIjoiYXVRQkpPLzRobTA4NXpJU0FpU0d4aXRqcVpoelJNSTNjZVJqOVdYMGNGbmVNdkJGYmtDZ2s1WHZwb1hSWS81OEQ0RGg1M0p4UW1zeXZGcXJXNzl1Z29zcmFURUF6U1ZiOHoxMmZiazh2RjJlYVZZTzM3THQzZkhnWlRzL1ovYUkiLCJtYWMiOiI4OTllYjg0ZjUyMzMxMTY0OTE5NWIwODZlMmFhMDdlYWY4NDMxNzQ5OTA3YWE4YzQ3ZTE0ZTU4YTYzOTM4NTNmIiwidGFnIjoiIn0%3D; infinity_session=eyJpdiI6IjhkOWZYWHdWTVpJVFVNczhIN21mSnc9PSIsInZhbHVlIjoiZWN6TE51NFhoelRDRHZiQ2tsU3g3bFN5Q2NBcWpWMDFKa3lxYm9VU2VuL24xQ0Vnek1NS05vZFdiOHZkL1gwcDcrQVpXZUcvL0o4ZHRsZnZnMzJhdlpHaGlrRXlKTDdqWXBxMHVMZzltOWJUNXFGdTFic3IwT1JYSXZSOGZwRWciLCJtYWMiOiI1M2VmOWE1N2JlMzFhMTQ1Njc4Nzc0ZGY4YzUzNTc3MjQzMzM5M2MwNjc4NGVmN2ZkNGQ4YjdlYWE2ZGUwMWNhIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1','Webkul\\Product\\Models\\Product',15,NULL,NULL,1,'2026-02-25 15:10:12','2026-02-25 15:10:12'),(41,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-02-28 10:05:59','2026-02-28 10:05:59'),(42,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6Ik84d2NuRGtsZmt0Y1RXK2xrWGZpb1E9PSIsInZhbHVlIjoiM09GaDRVZldkcjkyc1ZIdFZyTXZvVWhpbHI5VFhvd0hrd3NBZ2hvQzR1RGhGb1A5bEZDTEM5UDYvbFN5QUdwRmFzZmRBdzZWalVhRmhldWxaSTBSWTVLOFlOWmlvTjVuREhQamtNTFZJSitnSG1oUk9rTktRVEhvMmhMQXVxMUsiLCJtYWMiOiJhZDVlNDE3MDMyMzhiMGUyZTczY2FhNTQ3YWZmMDlmY2VmODExNTcwZjQ4ODQ5MzIwMzgxNjUzMTE5OGE2ZjA4IiwidGFnIjoiIn0%3D; laravel-session=eyJpdiI6ImlwMzFiZkdXbUFvTXgwZHVUK3ZYeXc9PSIsInZhbHVlIjoidTAzTENmYnIyWk8wTXdTZ21UWWQwMTRoMGl0NjFkTi8wLzQ0cjNncVVsc05UcW1qZTh5eXZwNmNxN1pxYWVXcWNuTUlKQzdZcUVCeWZLNHNGVTJ1bTkyTjMzZkRjTU10WUorS3E4QjF5ZGdWOWJNdTJHLzA5S2dTNE96NVh6TTgiLCJtYWMiOiIzZDljNDFmOWJjNTY3NDgxNjcwOTgxZjg4ZmQzMjdmNDQ4MjZhNDExYWE2MWI4M2Y2ZGUyNzk0M2IxY2QyZjg0IiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-03-03 08:47:03','2026-03-03 08:47:03'),(43,'GET','[]','http://127.0.0.1:8000',NULL,'[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"document\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"upgrade-insecure-requests\":[\"1\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"none\"],\"sec-fetch-mode\":[\"navigate\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"bagisto_session=eyJpdiI6InNiM2JaYytjWlgzZGNLbTVZMCtpK3c9PSIsInZhbHVlIjoiK2lHbVpyQ0R1NE1XZ1VnSGx0eDVFc0lHM0RHMUFBdXYyWEVDK0tva0U0b2hpTTFkaFZKZUtsUDNtbmRJSUhWbUVBUEtyM20zc1oyMnFoTU1XblJ1UHZMVlJGNGhid1daa3lsckJWZzZabmM0eFdQdWlDZEp5WllENXdwKzIwQVIiLCJtYWMiOiI2NDRhYjM3ZmYxYjg5MzlmYjM4MDc4N2U5MDFiOGNiMmIzNTBlN2UwMmRjN2U0OGVjYzAxNTE4ZTIzMWJiOWJhIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-03-04 11:40:31','2026-03-04 11:40:31'),(44,'GET','[]','http://127.0.0.1:8000/storage/theme/1/qkYtg1En2xQ5f2PcTnljXdm2d0kungU2q0zDmJtF.webp','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"sec-fetch-dest\":[\"image\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"accept\":[\"image\\/webp,image\\/avif,image\\/jxl,image\\/heic,image\\/heic-sequence,video\\/*;q=0.8,image\\/png,image\\/svg+xml,image\\/*;q=0.8,*\\/*;q=0.5\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-site\":[\"same-origin\"],\"sec-fetch-mode\":[\"no-cors\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=5, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6InA3SDFHd01CSjBHb0ErbUdkVlRHenc9PSIsInZhbHVlIjoiNzZNV3RabE40OUZZWm44YmFxbU1HRlVxMlZVZlZCdWhVNkVGL012UDlrUW45NFRSTnBnZ0xLYktmZFlUR0QzRUNNZGpLUzJLRU9sTFB3NVkySFNMK3RaRjMxRUcvaFFheVc1M04xL1ZMMTZ2bTJiaExoZitoSDdvbUd5bmNNWjQiLCJtYWMiOiI4ODI0MTdlNzkxZjBlYWFhMWViNDQwYzFhNmJlNTI5N2Q0ZDQ2Yjg4OWFlNzEyNmU0ZTRjZjM5N2JmY2U5YjQwIiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6IkhoRXA2Yy9rNWpKQmNUbm5zUGZJMmc9PSIsInZhbHVlIjoiMUJubzg1U2R3NUJxQlZTN0RaV0xHN0ltdWtPQW9ZOW1aMHFVeFRJb3hubFlvNC9zZFlldEdPY0dWOWdaMnR5ZU5Fd3NNSVQyeG5odHFadldGUVJTMW9LbldncHJESWdYK2RQQ2oxWUdQS2lxRTlzQUtKNkpRWmRlMW1ocmNkZXAiLCJtYWMiOiJlMzRlOTBkMTc1NjhhNWExYTY4N2U1YjUwM2E1OWU0MzE3NmM3NDFiNzk0OTgzYWZlOGM1ODUzYjc0Y2Q5MjkwIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1',NULL,NULL,NULL,NULL,1,'2026-03-04 11:46:34','2026-03-04 11:46:34'),(45,'GET','[]','http://127.0.0.1:8000/saco-hoodie-beerus-dragon-ball-super-power','http://127.0.0.1:8000/','[\"es-419\",\"es\"]','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15','{\"host\":[\"127.0.0.1:8000\"],\"accept\":[\"text\\/html,application\\/xhtml+xml,application\\/xml;q=0.9,*\\/*;q=0.8\"],\"sec-fetch-site\":[\"same-origin\"],\"upgrade-insecure-requests\":[\"1\"],\"sec-fetch-mode\":[\"navigate\"],\"user-agent\":[\"Mozilla\\/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit\\/605.1.15 (KHTML, like Gecko) Version\\/18.6 Safari\\/605.1.15\"],\"referer\":[\"http:\\/\\/127.0.0.1:8000\\/\"],\"sec-fetch-dest\":[\"document\"],\"accept-language\":[\"es-419,es;q=0.9\"],\"priority\":[\"u=0, i\"],\"accept-encoding\":[\"gzip, deflate\"],\"cookie\":[\"XSRF-TOKEN=eyJpdiI6Ik9LQXlWL0ZJU3lRZ05HUS9JNzFPUGc9PSIsInZhbHVlIjoiOW5Iall3SUtTSDNCUlBYbU43a1lUSlJUVEk1aTZ3N1UrVEhMbVR1c3paTXd3MWdjN0ZTN0dGTnNJSkl3Um54ZXF4NTdqeGc4SEx3UklRMGVsMWhxUkJ6UTduZ0Y0THVNODNKVU1PbU5ZclpsREhId09Gc2FXMXBsV2I2Z2hjQTIiLCJtYWMiOiI5YjlkYTExOWExMWYxODg1OTY1MTkzYWNmYzNlZmRlZDM0ZWVjNDA1ZDEyYTI0MTM2MTMyYjYxMTllMmEyNGM3IiwidGFnIjoiIn0%3D; bagisto_session=eyJpdiI6InBvclJWOFFRYUcwdjZ0R0hFQ0FxV2c9PSIsInZhbHVlIjoiaGJNS283bDIrV2t5N1FiWUZidU8vVC9OS1ZSVlg3YkdJeUZOcTNUSUtNeUVKaVc5QlVzTGNXQzlCcHRWbmpza1lad3BESnNHVnpLcVk0SjQrNE96cnVydHVacDRZZmtDQlB3WFhtd2o2QjNyMWU3ajlnSDVXMER5bHdUUjhLankiLCJtYWMiOiIwMjUzMWMyNzQxYjQxYTAyMzg1NTU2YzJiMTA5NWRjYjMxNzg5ZDc3YWY2OTE2MmRiYmFmOTdlMmM4NDNhYWQwIiwidGFnIjoiIn0%3D; dark_mode=0; _ga_XXXXXXXXXX=GS2.1.s1749436064$o2$g0$t1749436064$j60$l0$h0; _ga=GA1.1.2047581091.1749433255\"],\"connection\":[\"keep-alive\"]}','Macintosh','OS X','Safari','127.0.0.1','Webkul\\Product\\Models\\Product',17,NULL,NULL,1,'2026-03-04 12:06:48','2026-03-04 12:06:48');
/*!40000 ALTER TABLE `visits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist`
--

DROP TABLE IF EXISTS `wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `channel_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `customer_id` int unsigned NOT NULL,
  `item_options` json DEFAULT NULL,
  `moved_to_cart` date DEFAULT NULL,
  `shared` tinyint(1) DEFAULT NULL,
  `time_of_moving` date DEFAULT NULL,
  `additional` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `wishlist_channel_id_foreign` (`channel_id`),
  KEY `wishlist_product_id_foreign` (`product_id`),
  KEY `wishlist_customer_id_foreign` (`customer_id`),
  CONSTRAINT `wishlist_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `wishlist_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `wishlist_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist`
--

LOCK TABLES `wishlist` WRITE;
/*!40000 ALTER TABLE `wishlist` DISABLE KEYS */;
/*!40000 ALTER TABLE `wishlist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist_items`
--

DROP TABLE IF EXISTS `wishlist_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlist_items` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `channel_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `customer_id` int unsigned NOT NULL,
  `additional` json DEFAULT NULL,
  `moved_to_cart` date DEFAULT NULL,
  `shared` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `wishlist_items_channel_id_foreign` (`channel_id`),
  KEY `wishlist_items_product_id_foreign` (`product_id`),
  KEY `wishlist_items_customer_id_foreign` (`customer_id`),
  CONSTRAINT `wishlist_items_channel_id_foreign` FOREIGN KEY (`channel_id`) REFERENCES `channels` (`id`) ON DELETE CASCADE,
  CONSTRAINT `wishlist_items_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE,
  CONSTRAINT `wishlist_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist_items`
--

LOCK TABLES `wishlist_items` WRITE;
/*!40000 ALTER TABLE `wishlist_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `wishlist_items` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-10 23:37:04
