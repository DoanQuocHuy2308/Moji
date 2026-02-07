-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: web
-- ------------------------------------------------------
-- Server version	9.6.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '3234c103-031b-11f1-ad27-b48c9d8e705e:1-82';

--
-- Table structure for table `ct_danhmuc`
--

DROP TABLE IF EXISTS `ct_danhmuc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ct_danhmuc` (
  `ma_CTDM` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `maDM` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `tenCTDM` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`ma_CTDM`),
  KEY `maDM` (`maDM`),
  CONSTRAINT `ct_danhmuc_ibfk_1` FOREIGN KEY (`maDM`) REFERENCES `danhmuc` (`maDM`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ct_danhmuc`
--

LOCK TABLES `ct_danhmuc` WRITE;
/*!40000 ALTER TABLE `ct_danhmuc` DISABLE KEYS */;
INSERT INTO `ct_danhmuc` VALUES ('773fa3d3-034a-11f1-9de6-b48c9d8e705e','773db221-034a-11f1-9de6-b48c9d8e705e','Gấu Teddy','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773fe10f-034a-11f1-9de6-b48c9d8e705e','773db221-034a-11f1-9de6-b48c9d8e705e','Gấu idol','2026-02-06 10:56:18','2026-02-06 10:56:18'),('77402109-034a-11f1-9de6-b48c9d8e705e','773dee2e-034a-11f1-9de6-b48c9d8e705e','Đồ chơi xếp hình','2026-02-06 10:56:18','2026-02-06 10:56:18'),('77405bd6-034a-11f1-9de6-b48c9d8e705e','773e2a7b-034a-11f1-9de6-b48c9d8e705e','Đồ chơi giáo dục','2026-02-06 10:56:18','2026-02-06 10:56:18'),('77409a27-034a-11f1-9de6-b48c9d8e705e','773e6883-034a-11f1-9de6-b48c9d8e705e','Set quà gấu bông','2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `ct_danhmuc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ct_hoadonban`
--

DROP TABLE IF EXISTS `ct_hoadonban`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ct_hoadonban` (
  `ma_CTHDB` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `maHDB` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `maSP` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `soLuong` int NOT NULL,
  `donGia` double NOT NULL,
  `thanhTien` double NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`ma_CTHDB`),
  KEY `maHDB` (`maHDB`),
  KEY `maSP` (`maSP`),
  CONSTRAINT `ct_hoadonban_ibfk_1` FOREIGN KEY (`maHDB`) REFERENCES `hoadonban` (`maHDB`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ct_hoadonban_ibfk_2` FOREIGN KEY (`maSP`) REFERENCES `sanpham` (`maSP`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ct_hoadonban`
--

LOCK TABLES `ct_hoadonban` WRITE;
/*!40000 ALTER TABLE `ct_hoadonban` DISABLE KEYS */;
INSERT INTO `ct_hoadonban` VALUES ('7749e1a2-034a-11f1-9de6-b48c9d8e705e','7747c572-034a-11f1-9de6-b48c9d8e705e','77436651-034a-11f1-9de6-b48c9d8e705e',1,450000,450000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('7749e825-034a-11f1-9de6-b48c9d8e705e','7747fcae-034a-11f1-9de6-b48c9d8e705e','77439a00-034a-11f1-9de6-b48c9d8e705e',1,350000,350000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('7749ead0-034a-11f1-9de6-b48c9d8e705e','7748340a-034a-11f1-9de6-b48c9d8e705e','7743cac8-034a-11f1-9de6-b48c9d8e705e',2,299000,598000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('7749ed23-034a-11f1-9de6-b48c9d8e705e','77486a58-034a-11f1-9de6-b48c9d8e705e','774405a1-034a-11f1-9de6-b48c9d8e705e',1,520000,520000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('7749ef9b-034a-11f1-9de6-b48c9d8e705e','77489c1d-034a-11f1-9de6-b48c9d8e705e','77444f2b-034a-11f1-9de6-b48c9d8e705e',1,650000,650000,'2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `ct_hoadonban` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ct_hoadonnhap`
--

DROP TABLE IF EXISTS `ct_hoadonnhap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ct_hoadonnhap` (
  `ma_CTHDN` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `maHDN` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `maSP` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `soLuong` int NOT NULL,
  `donGia` double NOT NULL,
  `thanhTien` double NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`ma_CTHDN`),
  KEY `maHDN` (`maHDN`),
  KEY `maSP` (`maSP`),
  CONSTRAINT `ct_hoadonnhap_ibfk_1` FOREIGN KEY (`maHDN`) REFERENCES `hoadonnhap` (`maHDN`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ct_hoadonnhap_ibfk_2` FOREIGN KEY (`maSP`) REFERENCES `sanpham` (`maSP`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ct_hoadonnhap`
--

LOCK TABLES `ct_hoadonnhap` WRITE;
/*!40000 ALTER TABLE `ct_hoadonnhap` DISABLE KEYS */;
INSERT INTO `ct_hoadonnhap` VALUES ('7747340d-034a-11f1-9de6-b48c9d8e705e','77452c43-034a-11f1-9de6-b48c9d8e705e','77436651-034a-11f1-9de6-b48c9d8e705e',50,300000,15000000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('77473a00-034a-11f1-9de6-b48c9d8e705e','77456631-034a-11f1-9de6-b48c9d8e705e','77439a00-034a-11f1-9de6-b48c9d8e705e',40,250000,10000000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('77473bf7-034a-11f1-9de6-b48c9d8e705e','7745a142-034a-11f1-9de6-b48c9d8e705e','7743cac8-034a-11f1-9de6-b48c9d8e705e',30,200000,6000000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('77473d63-034a-11f1-9de6-b48c9d8e705e','7745d98f-034a-11f1-9de6-b48c9d8e705e','774405a1-034a-11f1-9de6-b48c9d8e705e',20,400000,8000000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('77473e90-034a-11f1-9de6-b48c9d8e705e','77460d67-034a-11f1-9de6-b48c9d8e705e','77444f2b-034a-11f1-9de6-b48c9d8e705e',25,500000,12500000,'2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `ct_hoadonnhap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `danhmuc`
--

DROP TABLE IF EXISTS `danhmuc`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `danhmuc` (
  `maDM` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `tenDM` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`maDM`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `danhmuc`
--

LOCK TABLES `danhmuc` WRITE;
/*!40000 ALTER TABLE `danhmuc` DISABLE KEYS */;
INSERT INTO `danhmuc` VALUES ('773db221-034a-11f1-9de6-b48c9d8e705e','Gấu bông','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773dee2e-034a-11f1-9de6-b48c9d8e705e','Đồ chơi trẻ em','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773e2a7b-034a-11f1-9de6-b48c9d8e705e','Đồ chơi trí tuệ','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773e6883-034a-11f1-9de6-b48c9d8e705e','Quà tặng','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773ea75b-034a-11f1-9de6-b48c9d8e705e','Trang trí','2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `danhmuc` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoadonban`
--

DROP TABLE IF EXISTS `hoadonban`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoadonban` (
  `maHDB` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `ngayBan` datetime NOT NULL,
  `trangThai` varchar(255) NOT NULL,
  `giamGia` double DEFAULT NULL,
  `tongTien` double NOT NULL,
  `phuongThuc` varchar(255) NOT NULL,
  `maND` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `ghiChu` varchar(255) DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`maHDB`),
  KEY `maND` (`maND`),
  CONSTRAINT `hoadonban_ibfk_1` FOREIGN KEY (`maND`) REFERENCES `nguoidung` (`maND`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoadonban`
--

LOCK TABLES `hoadonban` WRITE;
/*!40000 ALTER TABLE `hoadonban` DISABLE KEYS */;
INSERT INTO `hoadonban` VALUES ('7747c572-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','Đã duyệt',0,450000,'COD','773beaf5-034a-11f1-9de6-b48c9d8e705e','','2026-02-06 10:56:18','2026-02-06 11:00:59'),('7747fcae-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','Hoàn thành',0,350000,'COD','773c1f18-034a-11f1-9de6-b48c9d8e705e','','2026-02-06 10:56:18','2026-02-06 10:56:18'),('7748340a-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','Đang giao',0,598000,'CK','773beaf5-034a-11f1-9de6-b48c9d8e705e','','2026-02-06 10:56:18','2026-02-06 10:56:18'),('77486a58-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','Hoàn thành',0,520000,'COD','773c1f18-034a-11f1-9de6-b48c9d8e705e','','2026-02-06 10:56:18','2026-02-06 10:56:18'),('77489c1d-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','Hủy',0,650000,'CK','773beaf5-034a-11f1-9de6-b48c9d8e705e','','2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `hoadonban` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoadonnhap`
--

DROP TABLE IF EXISTS `hoadonnhap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hoadonnhap` (
  `maHDN` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `ngayNhap` datetime NOT NULL,
  `giamGia` double DEFAULT NULL,
  `tongTien` double NOT NULL,
  `phuongThuc` varchar(255) NOT NULL,
  `maND` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `maNCC` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`maHDN`),
  KEY `maND` (`maND`),
  KEY `maNCC` (`maNCC`),
  CONSTRAINT `hoadonnhap_ibfk_1` FOREIGN KEY (`maND`) REFERENCES `nguoidung` (`maND`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `hoadonnhap_ibfk_2` FOREIGN KEY (`maNCC`) REFERENCES `nhacungcap` (`maNCC`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoadonnhap`
--

LOCK TABLES `hoadonnhap` WRITE;
/*!40000 ALTER TABLE `hoadonnhap` DISABLE KEYS */;
INSERT INTO `hoadonnhap` VALUES ('77452c43-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18',0,15000000,'Tiền mặt','773c5368-034a-11f1-9de6-b48c9d8e705e','7741818c-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','2026-02-06 10:56:18'),('77456631-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18',0,10000000,'Chuyển khoản','773c5368-034a-11f1-9de6-b48c9d8e705e','7741bd06-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','2026-02-06 10:56:18'),('7745a142-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18',0,6000000,'Tiền mặt','773c5368-034a-11f1-9de6-b48c9d8e705e','774216f0-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','2026-02-06 10:56:18'),('7745d98f-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18',0,8000000,'Chuyển khoản','773c5368-034a-11f1-9de6-b48c9d8e705e','7742552b-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','2026-02-06 10:56:18'),('77460d67-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18',0,12500000,'Tiền mặt','773c5368-034a-11f1-9de6-b48c9d8e705e','77428df3-034a-11f1-9de6-b48c9d8e705e','2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `hoadonnhap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoidung`
--

DROP TABLE IF EXISTS `nguoidung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nguoidung` (
  `maND` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `tenND` varchar(255) NOT NULL,
  `diaChi` varchar(255) NOT NULL,
  `ngaySinh` date NOT NULL,
  `sdt` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `taiKhoan` varchar(255) NOT NULL,
  `matKhau` varchar(255) NOT NULL,
  `anhThe` text,
  `maVT` varchar(255) NOT NULL DEFAULT 'U11',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`maND`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `taiKhoan` (`taiKhoan`),
  KEY `maVT` (`maVT`),
  CONSTRAINT `nguoidung_ibfk_1` FOREIGN KEY (`maVT`) REFERENCES `vaitro` (`maVT`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoidung`
--

LOCK TABLES `nguoidung` WRITE;
/*!40000 ALTER TABLE `nguoidung` DISABLE KEYS */;
INSERT INTO `nguoidung` VALUES ('773bb0bc-034a-11f1-9de6-b48c9d8e705e','Admin Shop','Hà Nội','1990-01-01','0900000001','admin@gau.com','admin','e10adc3949ba59abbe56e057f20f883e','[]','A00','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773beaf5-034a-11f1-9de6-b48c9d8e705e','Nguyễn An','TP HCM','1999-02-02','0900000002','an@gau.com','user1','e10adc3949ba59abbe56e057f20f883e','[]','U11','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773c1f18-034a-11f1-9de6-b48c9d8e705e','Trần Bình','Đà Nẵng','2000-03-03','0900000003','binh@gau.com','user2','e10adc3949ba59abbe56e057f20f883e','[]','U11','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773c5368-034a-11f1-9de6-b48c9d8e705e','Lê Kho','Hà Nội','1995-04-04','0900000004','kho@gau.com','staff','e10adc3949ba59abbe56e057f20f883e','[]','S01','2026-02-06 10:56:18','2026-02-06 10:56:18'),('773c8bf4-034a-11f1-9de6-b48c9d8e705e','Phạm Quản','Cần Thơ','1992-05-05','0900000005','quan@gau.com','manager','e10adc3949ba59abbe56e057f20f883e','[]','M01','2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `nguoidung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nhacungcap`
--

DROP TABLE IF EXISTS `nhacungcap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nhacungcap` (
  `maNCC` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `tenNCC` varchar(255) NOT NULL,
  `diaChi` varchar(255) NOT NULL,
  `sdt` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`maNCC`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nhacungcap`
--

LOCK TABLES `nhacungcap` WRITE;
/*!40000 ALTER TABLE `nhacungcap` DISABLE KEYS */;
INSERT INTO `nhacungcap` VALUES ('7741818c-034a-11f1-9de6-b48c9d8e705e','Gấu Việt','Hà Nội','0901111111','gauviet@gmail.com','2026-02-06 10:56:18','2026-02-06 10:56:18'),('7741bd06-034a-11f1-9de6-b48c9d8e705e','ToyLand','TP HCM','0902222222','toyland@gmail.com','2026-02-06 10:56:18','2026-02-06 10:56:18'),('774216f0-034a-11f1-9de6-b48c9d8e705e','Kids World','Đà Nẵng','0903333333','kids@gmail.com','2026-02-06 10:56:18','2026-02-06 10:56:18'),('7742552b-034a-11f1-9de6-b48c9d8e705e','Happy Toy','Cần Thơ','0904444444','happy@gmail.com','2026-02-06 10:56:18','2026-02-06 10:56:18'),('77428df3-034a-11f1-9de6-b48c9d8e705e','Bear Shop','Bình Dương','0905555555','bear@gmail.com','2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `nhacungcap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sanpham`
--

DROP TABLE IF EXISTS `sanpham`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sanpham` (
  `maSP` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `ma_CTDM` char(36) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `tenSP` varchar(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `mauSP` varchar(255) DEFAULT NULL,
  `anhSP` text,
  `moTa` text,
  `soLuong` int NOT NULL DEFAULT '0',
  `giaTien` double NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`maSP`),
  KEY `ma_CTDM` (`ma_CTDM`),
  CONSTRAINT `sanpham_ibfk_1` FOREIGN KEY (`ma_CTDM`) REFERENCES `ct_danhmuc` (`ma_CTDM`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sanpham`
--

LOCK TABLES `sanpham` WRITE;
/*!40000 ALTER TABLE `sanpham` DISABLE KEYS */;
INSERT INTO `sanpham` VALUES ('77436651-034a-11f1-9de6-b48c9d8e705e','773fa3d3-034a-11f1-9de6-b48c9d8e705e','Gấu Teddy 1m','SP01','Nâu','[]','Gấu bông cao cấp',50,450000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('77439a00-034a-11f1-9de6-b48c9d8e705e','773fe10f-034a-11f1-9de6-b48c9d8e705e','Gấu Brown','SP02','Nâu','[]','Gấu bông dễ thương',40,350000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('7743cac8-034a-11f1-9de6-b48c9d8e705e','77402109-034a-11f1-9de6-b48c9d8e705e','Bộ xếp hình Lego','SP03','Nhiều màu','[]','Đồ chơi trí tuệ',30,299000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('774405a1-034a-11f1-9de6-b48c9d8e705e','77409a27-034a-11f1-9de6-b48c9d8e705e','Set quà yêu thương','SP04','Hồng','[]','Quà tặng gấu bông',20,520000,'2026-02-06 10:56:18','2026-02-06 10:56:18'),('77444f2b-034a-11f1-9de6-b48c9d8e705e','773fe10f-034a-11f1-9de6-b48c9d8e705e','Gấu idol BTS','SP05','Tím','[]','Gấu idol KPOP',25,650000,'2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `sanpham` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vaitro`
--

DROP TABLE IF EXISTS `vaitro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vaitro` (
  `maVT` varchar(255) NOT NULL,
  `tenVT` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`maVT`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vaitro`
--

LOCK TABLES `vaitro` WRITE;
/*!40000 ALTER TABLE `vaitro` DISABLE KEYS */;
INSERT INTO `vaitro` VALUES ('A00','Admin','2026-02-06 10:56:18','2026-02-06 10:56:18'),('G01','Guest','2026-02-06 10:56:18','2026-02-06 10:56:18'),('M01','Manager','2026-02-06 10:56:18','2026-02-06 10:56:18'),('S01','Staff','2026-02-06 10:56:18','2026-02-06 10:56:18'),('U11','User','2026-02-06 10:56:18','2026-02-06 10:56:18');
/*!40000 ALTER TABLE `vaitro` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-06 18:02:19
