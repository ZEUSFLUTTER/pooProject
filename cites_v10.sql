/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 50714
 Source Host           : localhost:3306
 Source Schema         : cites

 Target Server Type    : MySQL
 Target Server Version : 50714
 File Encoding         : 65001

 Date: 20/10/2023 19:28:09
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin_menu
-- ----------------------------
DROP TABLE IF EXISTS `admin_menu`;
CREATE TABLE `admin_menu`  (
  `menuId` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `icon` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `menuDesc` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `active` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`menuId`) USING BTREE,
  UNIQUE INDEX `code`(`code`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 7 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_menu
-- ----------------------------
INSERT INTO `admin_menu` VALUES (1, 'param', 'fa fa-file', 'PERMIS', 'actif');
INSERT INTO `admin_menu` VALUES (2, 'permis', 'fa fa-file', 'PARAMETRE', 'actif');
INSERT INTO `admin_menu` VALUES (3, 'certificat', 'fa fa-file', 'CERTIFICAT', 'actif');

-- ----------------------------
-- Table structure for admin_profil
-- ----------------------------
DROP TABLE IF EXISTS `admin_profil`;
CREATE TABLE `admin_profil`  (
  `profilId` int(11) NOT NULL AUTO_INCREMENT,
  `active` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `profilDesc` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`profilId`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for admin_profilitem
-- ----------------------------
DROP TABLE IF EXISTS `admin_profilitem`;
CREATE TABLE `admin_profilitem`  (
  `profilitemid` int(11) NOT NULL AUTO_INCREMENT,
  `active` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `droit` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `menuItemId` int(11) DEFAULT NULL,
  `profilId` int(11) DEFAULT NULL,
  PRIMARY KEY (`profilitemid`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for admin_sousmenu
-- ----------------------------
DROP TABLE IF EXISTS `admin_sousmenu`;
CREATE TABLE `admin_sousmenu`  (
  `menuItemId` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateCreation` datetime(0) DEFAULT NULL,
  `menuItemDesc` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `active` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numOrdre` int(11) DEFAULT NULL,
  `menuId` int(11) DEFAULT NULL,
  PRIMARY KEY (`menuItemId`) USING BTREE,
  UNIQUE INDEX `code`(`code`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 10 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_sousmenu
-- ----------------------------
INSERT INTO `admin_sousmenu` VALUES (1, 'param_profil', '2023-09-29 18:47:08', 'Profil', NULL, 'actif', 1, 1);
INSERT INTO `admin_sousmenu` VALUES (2, 'param_user', '2023-09-29 18:47:08', 'Utilisateur', NULL, 'actif', 2, 1);
INSERT INTO `admin_sousmenu` VALUES (3, 'permis_dem', '2023-09-29 18:47:08', 'Permis: Enregistrer', NULL, 'actif', 1, 2);
INSERT INTO `admin_sousmenu` VALUES (4, 'permis_val', '2023-09-29 18:47:08', 'Permis: Valider', NULL, 'actif', 2, 2);
INSERT INTO `admin_sousmenu` VALUES (5, 'permis_impr', '2023-09-29 18:47:08', 'Permis: Imprimer', NULL, 'actif', 4, 2);
INSERT INTO `admin_sousmenu` VALUES (6, 'permis_reprise', '2023-09-29 18:47:08', 'Permis: Reprise', NULL, 'actif', 3, 2);
INSERT INTO `admin_sousmenu` VALUES (7, 'certificat_dem', '2023-09-29 18:47:08', 'Certificat: Enregistrer', NULL, 'actif', 1, 3);
INSERT INTO `admin_sousmenu` VALUES (8, 'certificat_val', '2023-09-29 18:47:08', 'Certificat: Valider', NULL, 'actif', 2, 3);
INSERT INTO `admin_sousmenu` VALUES (9, 'certificat_impr', '2023-09-29 18:47:08', 'Certificat: Imprimer', NULL, 'actif', 4, 3);

-- ----------------------------
-- Table structure for admin_syslog
-- ----------------------------
DROP TABLE IF EXISTS `admin_syslog`;
CREATE TABLE `admin_syslog`  (
  `LOGID` int(11) NOT NULL AUTO_INCREMENT,
  `LOG_DATE` datetime(0) DEFAULT NULL,
  `LOG_DESC` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `IDUSER` int(11) DEFAULT NULL,
  `TYPEOPERID` int(11) NOT NULL,
  PRIMARY KEY (`LOGID`) USING BTREE,
  INDEX `FK_SYS_LOG_MATRICUELE`(`IDUSER`) USING BTREE,
  INDEX `FK_SYS_LOG_typeOperId`(`TYPEOPERID`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for admin_typeoper
-- ----------------------------
DROP TABLE IF EXISTS `admin_typeoper`;
CREATE TABLE `admin_typeoper`  (
  `TYPEOPERID` int(11) NOT NULL AUTO_INCREMENT,
  `TYPEOPERDESC` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`TYPEOPERID`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 10 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_typeoper
-- ----------------------------
INSERT INTO `admin_typeoper` VALUES (1, 'CONNEXION');
INSERT INTO `admin_typeoper` VALUES (2, 'DECONNEXION');
INSERT INTO `admin_typeoper` VALUES (3, 'PURGE DU JOURNAL SYSTEME');
INSERT INTO `admin_typeoper` VALUES (4, 'IMPORTATION DES DONNEES');
INSERT INTO `admin_typeoper` VALUES (5, 'RECHERCHE DES DONNEES');
INSERT INTO `admin_typeoper` VALUES (6, 'IMPRESSION  DES DONNEES');
INSERT INTO `admin_typeoper` VALUES (7, 'ACCES AUX DONNEES');
INSERT INTO `admin_typeoper` VALUES (8, 'CHANGEMENT DE MOT DE PASSE');

-- ----------------------------
-- Table structure for admin_utilisateurprofil
-- ----------------------------
DROP TABLE IF EXISTS `admin_utilisateurprofil`;
CREATE TABLE `admin_utilisateurprofil`  (
  `utilisateurprofilid` int(11) NOT NULL AUTO_INCREMENT,
  `dateCreation` datetime(0) DEFAULT NULL,
  `active` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `profilId` int(11) DEFAULT NULL,
  `IDUSER` int(11) DEFAULT NULL,
  PRIMARY KEY (`utilisateurprofilid`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 23 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_utilisateurprofil
-- ----------------------------
INSERT INTO `admin_utilisateurprofil` VALUES (1, '2023-06-07 17:58:17', 'actif', 3, 216);
INSERT INTO `admin_utilisateurprofil` VALUES (2, '2023-06-07 17:58:17', 'actif', 2, 216);
INSERT INTO `admin_utilisateurprofil` VALUES (6, '2023-06-08 18:39:59', 'actif', 5, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (3, '2023-06-07 17:58:17', 'actif', 3, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (5, '2023-06-07 17:58:17', 'actif', 2, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (8, '2023-06-08 18:40:05', 'actif', 6, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (9, '2023-06-08 18:40:29', 'actif', 6, 216);
INSERT INTO `admin_utilisateurprofil` VALUES (10, '2023-06-08 18:49:04', 'actif', 1, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (13, '2023-06-08 18:49:16', 'actif', 7, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (14, '2023-06-08 18:49:18', 'actif', 8, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (15, '2023-06-08 18:49:30', 'actif', 1, 216);
INSERT INTO `admin_utilisateurprofil` VALUES (21, '2023-06-13 10:52:57', 'actif', 5, 217);
INSERT INTO `admin_utilisateurprofil` VALUES (16, '2023-06-08 18:50:13', 'actif', 7, 216);
INSERT INTO `admin_utilisateurprofil` VALUES (22, '2023-08-17 17:41:36', 'actif', 5, 216);
INSERT INTO `admin_utilisateurprofil` VALUES (20, '2023-06-13 10:52:57', 'actif', 6, 217);

-- ----------------------------
-- Table structure for admin_utilisateurs
-- ----------------------------
DROP TABLE IF EXISTS `admin_utilisateurs`;
CREATE TABLE `admin_utilisateurs`  (
  `IDUSER` int(11) NOT NULL AUTO_INCREMENT,
  `ACTIF` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `LOGINUSER` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `NOMUSER` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `PWDUSER` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  PRIMARY KEY (`IDUSER`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 246 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'InnoDB free: 11264 kB' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_utilisateurs
-- ----------------------------
INSERT INTO `admin_utilisateurs` VALUES (1, 'OUI', 'formation', 'CITES FORMATION', '3EB95CBEF2662002788A3718FC4449DEE594459C6E964FF68EE34435BD69461A');
INSERT INTO `admin_utilisateurs` VALUES (2, 'OUI', 'EDEM', 'EDEM  ', '2B268B8FD2F5E50497360491060555376B16765FC70CE9BEF03ED8EB59F86F41');
INSERT INTO `admin_utilisateurs` VALUES (229, 'OUI', 'DJAF', 'IDRISSOU Djafarou', 'FF176007ED6BEEE685F9D587759CE985DB7F22A589B43858CF67015FB0402050');
INSERT INTO `admin_utilisateurs` VALUES (232, 'OUI', 'ADJE', 'ADJE-TOURE Issidou', 'AD3EE28DCBAE4F4E54CD7AD49ADA18CC6486527471F429DEBBFCCAA274F868E2');
INSERT INTO `admin_utilisateurs` VALUES (233, 'OUI', 'MAWO', 'MAWOUGNIGAN Koffi', '6ABF3C92EA83471891355B03702543AB4D464D8AF630317FDB6F12C8AB0AAFBA');
INSERT INTO `admin_utilisateurs` VALUES (234, 'OUI', 'TOGBO', 'TOGBOSSI Komlan', '19AF0E9D22470429CAE7A79479A2062D0887ED01E9C70BFD80AE001143032313');
INSERT INTO `admin_utilisateurs` VALUES (235, 'OUI', 'BAWA', 'BAWA Alassani', '315D7A56ABC53D1F7050D5FEE12FD5B3E50854C6CC6B6F544D816ACAA28D755F');
INSERT INTO `admin_utilisateurs` VALUES (236, 'OUI', 'NAPO', 'NAPO Ali', 'D1303311F54F88B701ED11D8DFA2C84511F3D54FDDBB3B2CC0D7C395C087F7EA');
INSERT INTO `admin_utilisateurs` VALUES (237, 'OUI', 'BAKAI', 'BAKAI Piwelon', '49EA4DF7D546368B0212632510A588A1FDB226F27F8B0AB84C3863CAFCAC2159');
INSERT INTO `admin_utilisateurs` VALUES (238, 'OUI', 'wilfried', 'HONYIGLO', '3B147B673BA028DBE70977D3492E0E78484204304B4E9B1117AD9EBB961F227E');
INSERT INTO `admin_utilisateurs` VALUES (240, 'OUI', 'TOGBO', 'IDRISSOU Djafarou', '19AF0E9D22470429CAE7A79479A2062D0887ED01E9C70BFD80AE001143032313');
INSERT INTO `admin_utilisateurs` VALUES (241, 'OUI', 'JEAN', 'JEAN MENSSAN', '4A99402BF262A8B378AC622A4C8A23C02A627859D5DDC85FBDD16BB85AB35B2D');
INSERT INTO `admin_utilisateurs` VALUES (243, 'OUI', 'GOLFE', 'ADJA LATIF', '27924C653E3FDDBDADA4184B7B319D07C7F8D06D6A364F8EA015B9D2C8DFB166');
INSERT INTO `admin_utilisateurs` VALUES (245, 'OUI', 'KARKA', 'ZIBEROU Koko', '201DFBF77E47E6514CFA17F273E8D1A1C1DE8CF16A6A96259BC817446B68DC62');

-- ----------------------------
-- Table structure for cites_certificat
-- ----------------------------
DROP TABLE IF EXISTS `cites_certificat`;
CREATE TABLE `cites_certificat`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numero` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `recepteurnom` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `recepteurprenom` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `recepteurtel` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `recepteuradresse` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateenregistre` datetime(0) DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `dateretrait` datetime(0) DEFAULT NULL,
  `idcertificattype` int(11) DEFAULT NULL,
  `idPersonnePm` int(11) DEFAULT NULL,
  `codeEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `datevisa` datetime(0) DEFAULT NULL,
  `dateval` datetime(0) DEFAULT NULL,
  `codeEmployeval` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployevisa` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `suppri` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 48 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_certificat
-- ----------------------------
INSERT INTO `cites_certificat` VALUES (4, ' N° 007/DRF/2023', NULL, 'DEMANDE', 'ALI', 'Mizou', '85-96-85-96', 'Lome', '2023-09-01 12:10:41', '2023-09-01', '2023-09-22', NULL, 1, 1, 'GBLO', '2023-09-03 00:00:00', '2023-09-03 00:00:00', NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (5, NULL, NULL, 'VISA', 'ooo', 'uu', 'ee', '855', '2023-09-06 19:04:15', '2023-09-06', NULL, NULL, 1, 1, 'GBLO', '2023-09-15 00:00:00', '2023-09-15 00:00:00', NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (6, NULL, NULL, 'RETRAIT', 'Je suis', 'kao', '9685410', 'lome', '2023-09-11 16:48:54', '2023-09-11', NULL, '2023-09-18 00:00:00', 2, 2, 'GBLO', '2023-09-15 00:00:00', '2023-09-15 00:00:00', NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (7, NULL, NULL, 'VALIDER', 'POPO', 'PO', '5855', 'POO', '2023-09-13 11:04:12', '2023-09-13', NULL, NULL, 1, 1, 'GBLO', '2023-09-15 00:00:00', '2023-09-15 00:00:00', NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (8, NULL, NULL, 'RETRAIT', 'gtg', 'gg', 'gg', 'g', '2023-09-13 11:09:24', '2023-09-13', NULL, '2023-09-19 00:00:00', 2, 1, 'GBLO', '2023-09-18 00:00:00', '2023-09-18 00:00:00', NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (9, NULL, NULL, 'DEMANDE', 'plol', 'pola', 'ol', 'ol', '2023-09-18 15:17:33', '2023-09-18', NULL, NULL, 1, 1, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (10, NULL, NULL, 'RETRAIT', 'LA vie', 'Da', '85 85 52 52', 'Lome', '2023-09-19 07:56:19', '2023-09-19', NULL, '2023-09-19 00:00:00', 2, 2, 'GBLO', '2023-09-19 00:00:00', '2023-09-19 00:00:00', NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (11, NULL, NULL, 'VALIDER', 'MANU', 'Komla', '85 74 52 52', 'pmp', '2023-09-19 10:07:40', '2023-09-19', NULL, NULL, 1, 6, 'GBLO', '2023-09-19 00:00:00', '2023-09-19 00:00:00', NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (12, NULL, NULL, 'RETRAIT', 'Kokou', 'De lome', '85 85 85', 'lom', '2023-09-19 10:20:57', '2023-09-19', NULL, '2023-09-19 00:00:00', 1, 6, 'GBLO', '2023-09-19 00:00:00', '2023-09-19 00:00:00', NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (13, NULL, NULL, 'VISA', 'KOKOU', 'ALI', '9652', 'olk', '2023-09-19 13:06:51', '2023-09-19', NULL, NULL, 1, 3, 'GBLO', '2023-09-19 00:00:00', NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (14, NULL, NULL, 'DEMANDE', 'AZANKPO', 'Komla', '96 52 41 52', 'Lome', '2023-09-19 13:11:57', '2023-09-19', NULL, NULL, 2, 2, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (15, NULL, NULL, 'DEMANDE', 'lolo', 'moll', '6 52 52', 'Lome', '2023-09-21 07:46:56', '2023-09-21', NULL, NULL, 2, 1, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (16, NULL, NULL, 'VISA', 'LOLO', 'LOLO', '85 85 85 96', 'OLM', '2023-09-21 08:12:59', '2023-09-21', NULL, NULL, 1, 1, 'GBLO', '2023-09-21 00:00:00', NULL, NULL, 'GBLO', NULL, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (17, NULL, NULL, 'VALIDER', 'KOKOU', 'Mensaj', '85 55 22 85', 'LOME', '2023-09-21 08:18:37', '2023-09-21', NULL, NULL, 1, 1, 'GBLO', '2023-09-21 00:00:00', '2023-09-21 00:00:00', 'GBLO', 'GBLO', 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (18, NULL, NULL, 'VALIDER', 'Kokou', 'Mensah', '96 85 52 41', 'Lome', '2023-09-21 08:30:58', '2023-09-21', '2023-10-06', NULL, 1, 2, 'GBLO', '2023-09-21 00:00:00', '2023-09-21 00:00:00', 'GBLO', 'GBLO', 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (19, NULL, NULL, 'VALIDER', 'KOMI', 'LONLON', '96 85 41 52', 'LOME', '2023-09-21 08:42:52', '2023-09-21', '2023-10-06', NULL, 1, 3, 'GBLO', '2023-09-21 00:00:00', '2023-09-21 00:00:00', 'GBLO', 'GBLO', 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (20, NULL, NULL, 'VALIDER', 'ALINO', 'KOMI', '85 85 74', 'ADO', '2023-09-21 08:52:43', '2023-09-21', '2023-10-06', NULL, 2, 3, 'GBLO', '2023-09-21 00:00:00', '2023-09-21 00:00:00', 'GBLO', 'GBLO', 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (21, NULL, NULL, 'VALIDER', 'La route', 'Lome', '85522', 'ol', '2023-09-21 11:22:25', '2023-09-21', '2023-10-06', NULL, 1, 3, 'GBLO', '2023-09-21 00:00:00', '2023-09-21 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (22, NULL, NULL, 'DEMANDE', 'KOKOU', 'Justin', '85 75 13 20', 'Dapaong', '2023-10-03 14:02:00', '2023-10-03', NULL, NULL, 1, 2, 'GBLO', NULL, NULL, NULL, NULL, 1, 'OUI', NULL);
INSERT INTO `cites_certificat` VALUES (23, 'CE/00001/23', NULL, 'DEMANDE', 'KOMI', 'Selonm', '85964152', 'LOME', '2023-10-04 16:17:58', '2023-10-04', NULL, NULL, 1, 1, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (24, 'CE/00003/23', NULL, 'VISA', 'KOMI', 'Kossi', '652120', 'LOME', '2023-10-10 13:47:11', '2023-10-10', NULL, NULL, 1, 1, 'GBLO', '2023-10-10 00:00:00', NULL, NULL, 'GBLO', 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (25, 'CE/00004/23', NULL, 'VISA', 'BAKI', 'Tom', 'xxxxxxx', 'zzzzz', '2023-10-12 11:14:41', '2023-10-12', NULL, NULL, 1, 2, 'GBLO', '2023-10-12 00:00:00', NULL, NULL, 'GBLO', 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (26, 'CE/00004/23', NULL, 'VISA', 'Yu', 'Huguai', 'xxxxxxx', 'zfg', '2023-10-12 11:14:43', '2023-10-12', NULL, NULL, 1, 7, 'GBLO', '2023-10-12 00:00:00', NULL, NULL, 'GBLO', 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (27, 'CE/00004/23', NULL, 'VALIDER', '', '', '', '', '2023-10-12 11:14:47', '2023-10-12', '2023-10-27', NULL, 1, NULL, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (28, 'CE/00004/23', NULL, 'DEMANDE', 'Toni', 'Toni', '92080770', 'NyÃ©konakpoÃ©', '2023-10-12 11:14:50', '2023-10-12', NULL, NULL, 1, 2, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (29, 'CE/00004/23', NULL, 'VISA', 'TONI', 'Edmond', 'NyekonakpoÃ¨', '92059230', '2023-10-12 11:14:53', '2023-10-12', NULL, NULL, 1, 2, 'GBLO', '2023-10-12 00:00:00', NULL, NULL, 'GBLO', 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (30, 'CE/00004/23', NULL, 'VALIDER', 'HOUNGHCHAO', 'KafouKaf', '2289a56358_56', 'LomT QAd GgaGa', '2023-10-12 11:14:57', '2023-10-12', '2023-10-27', NULL, 1, 10, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (31, 'CE/00004/23', NULL, 'VALIDER', '', '', '', '', '2023-10-12 11:15:03', '2023-10-12', '2023-10-27', NULL, 1, 2, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (32, 'CE/00005/23', NULL, 'VALIDER', 'TOGBOSSI', 'Komlan', '90843505', 'AdidogomÃ©', '2023-10-12 11:19:51', '2023-10-12', '2024-04-09', NULL, 1, 8, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (33, 'CO/00018/23', NULL, 'DEMANDE', 'TOGBOSSI', 'Komlan', '90843505', 'AdidogomÃ©', '2023-10-12 11:25:20', '2023-10-12', NULL, NULL, 2, 7, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (34, 'CO/00018/23', NULL, 'DEMANDE', 'KDO', 'Jerome', 'rrrrrrr', 'CCCCCCC', '2023-10-12 11:27:33', '2023-10-12', NULL, NULL, 2, 11, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (35, 'CO/00018/23', NULL, 'DEMANDE', 'CAOHANGH', 'Icazouko', '562odd_89', 'HouagHo 15Bvd Kory', '2023-10-12 11:35:09', '2023-10-12', NULL, NULL, 2, 9, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (36, 'CE/00006/23', NULL, 'VALIDER', 'TOGBOSSI', 'Komlan', '90843505', 'AdidogomÃ©', '2023-10-12 11:52:13', '2023-10-12', '2023-10-27', NULL, 1, 8, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (37, 'CO/00019/23', NULL, 'DEMANDE', 'TOGBOSSI', 'Komlan', '90843505', 'AdidogomÃ©', '2023-10-12 11:53:59', '2023-10-12', NULL, NULL, 2, 8, 'GBLO', NULL, NULL, NULL, NULL, 1, 'NON', NULL);
INSERT INTO `cites_certificat` VALUES (38, 'CE/00007/23', NULL, 'VALIDER', 'DETYU', 'Kougble', '90876543', 'MENUISIER', '2023-10-12 12:13:48', '2023-10-12', '2023-10-27', NULL, 1, 1, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (39, 'CO/00020/23', NULL, 'VALIDER', 'Honyiglo', 'Wilfried', '92080770', 'LOME TOGO', '2023-10-12 12:14:25', '2023-10-12', '2023-10-27', NULL, 2, 2, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 4);
INSERT INTO `cites_certificat` VALUES (40, 'CO/00021/23', NULL, 'VALIDER', 'KOKO', 'koko', '8585', 'ol', '2023-10-12 12:17:22', '2023-10-12', '2024-04-09', NULL, 2, 3, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 4);
INSERT INTO `cites_certificat` VALUES (41, 'CE/00007/23', NULL, 'VALIDER', 'NARE', 'WIYAO', '4326789', 'CHAUFFEUR', '2023-10-12 12:18:09', '2023-10-12', '2023-10-27', NULL, 1, 9, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (42, 'CE/00007/23', NULL, 'VALIDER', 'BAKI', 'Tom', 'xxxxxxxx', 'zzzzzz', '2023-10-12 12:18:43', '2023-10-12', '2023-10-27', NULL, 1, 2, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);
INSERT INTO `cites_certificat` VALUES (43, 'CO/00022/23', NULL, 'VALIDER', 'NiNI', 'Loko', '-', '-', '2023-10-12 12:20:05', '2023-10-12', '2024-04-09', NULL, 2, 6, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 4);
INSERT INTO `cites_certificat` VALUES (44, 'CO/00021/23', NULL, 'VALIDER', 'RRRR', 'tres', 'zzzzzzz', 'cccccccc', '2023-10-12 12:20:44', '2023-10-12', '2024-04-09', NULL, 2, 2, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 4);
INSERT INTO `cites_certificat` VALUES (45, 'CO/00021/23', NULL, 'VALIDER', 'ALAOU', 'KRAKA', '70987514', 'MENIER', '2023-10-12 12:20:53', '2023-10-12', '2024-04-09', NULL, 2, 6, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 4);
INSERT INTO `cites_certificat` VALUES (46, 'CO/00022/23', NULL, 'VALIDER', 'LAMBOGMA', 'Bagay', '72345628', 'VGFD', '2023-10-12 12:22:53', '2023-10-12', '2023-10-27', NULL, 2, 1, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 4);
INSERT INTO `cites_certificat` VALUES (47, 'CE/00008/23', NULL, 'VALIDER', 'Honyiglo', 'Wilfried', '92080770', 'LOME TOGO', '2023-10-12 15:03:20', '2023-10-12', '2024-04-09', NULL, 1, 2, 'GBLO', '2023-10-12 00:00:00', '2023-10-12 00:00:00', 'GBLO', 'GBLO', 1, 'NON', 3);

-- ----------------------------
-- Table structure for cites_certificatarticle
-- ----------------------------
DROP TABLE IF EXISTS `cites_certificatarticle`;
CREATE TABLE `cites_certificatarticle`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nomscientifique` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nomvulgaire` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idcertificattype` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 13 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_certificatarticle
-- ----------------------------
INSERT INTO `cites_certificatarticle` VALUES (1, 'Antilopes', 'Antilopes', 'Antilopes', 1);
INSERT INTO `cites_certificatarticle` VALUES (2, 'bovins', 'bovins', 'bovins', 1);
INSERT INTO `cites_certificatarticle` VALUES (3, 'gazelles', 'gazelles', 'gazelles', 1);
INSERT INTO `cites_certificatarticle` VALUES (4, 'chèvres', 'chèvres', 'chèvres', 1);
INSERT INTO `cites_certificatarticle` VALUES (5, 'mouflons', 'mouflons', 'mouflons', 1);
INSERT INTO `cites_certificatarticle` VALUES (6, 'Cerfs', 'Cerfs', 'Cerfs', 1);
INSERT INTO `cites_certificatarticle` VALUES (7, 'guémaux', 'guémaux', 'guémaux', 1);
INSERT INTO `cites_certificatarticle` VALUES (8, 'muntjacs', 'muntjacs', 'muntjacs', 1);
INSERT INTO `cites_certificatarticle` VALUES (9, 'poudous', 'poudous', 'poudous', 1);
INSERT INTO `cites_certificatarticle` VALUES (10, 'GG', 'Giraffiidae', 'Giraffes', 1);
INSERT INTO `cites_certificatarticle` VALUES (11, 'ebene', 'ebene', 'ebene', 2);
INSERT INTO `cites_certificatarticle` VALUES (12, 'Teck', 'Teck', 'Teck', 2);

-- ----------------------------
-- Table structure for cites_certificatdetail
-- ----------------------------
DROP TABLE IF EXISTS `cites_certificatdetail`;
CREATE TABLE `cites_certificatdetail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `detail` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `qte` int(11) DEFAULT NULL,
  `suppr` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idcertificat` int(11) DEFAULT NULL,
  `idcertificatarticle` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 82 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_certificatdetail
-- ----------------------------
INSERT INTO `cites_certificatdetail` VALUES (8, NULL, NULL, 1, 'NON', 5, 1);
INSERT INTO `cites_certificatdetail` VALUES (7, NULL, NULL, 1, 'NON', 4, 6);
INSERT INTO `cites_certificatdetail` VALUES (6, NULL, NULL, 1, 'NON', 4, 2);
INSERT INTO `cites_certificatdetail` VALUES (5, NULL, NULL, 1, 'NON', 4, 3);
INSERT INTO `cites_certificatdetail` VALUES (9, NULL, NULL, 1, 'NON', 5, 4);
INSERT INTO `cites_certificatdetail` VALUES (10, NULL, 'Le gras', 1, 'NON', 6, 11);
INSERT INTO `cites_certificatdetail` VALUES (11, NULL, NULL, 5, 'NON', 7, 2);
INSERT INTO `cites_certificatdetail` VALUES (12, NULL, NULL, 7, 'NON', 7, 5);
INSERT INTO `cites_certificatdetail` VALUES (13, NULL, 'iiii', 1, 'NON', 8, 11);
INSERT INTO `cites_certificatdetail` VALUES (14, NULL, NULL, 1, 'NON', 9, 1);
INSERT INTO `cites_certificatdetail` VALUES (15, NULL, NULL, 1, 'NON', 9, 3);
INSERT INTO `cites_certificatdetail` VALUES (16, NULL, 'Ras', 1, 'NON', 10, 11);
INSERT INTO `cites_certificatdetail` VALUES (17, NULL, 'La joie', 1, 'NON', 10, 12);
INSERT INTO `cites_certificatdetail` VALUES (18, NULL, NULL, 2, 'NON', 11, 5);
INSERT INTO `cites_certificatdetail` VALUES (19, NULL, NULL, 4, 'NON', 11, 9);
INSERT INTO `cites_certificatdetail` VALUES (20, NULL, NULL, 1, 'NON', 12, 4);
INSERT INTO `cites_certificatdetail` VALUES (21, NULL, NULL, 1, 'NON', 12, 5);
INSERT INTO `cites_certificatdetail` VALUES (22, NULL, NULL, 3, 'NON', 13, 5);
INSERT INTO `cites_certificatdetail` VALUES (23, NULL, NULL, 5, 'NON', 13, 6);
INSERT INTO `cites_certificatdetail` VALUES (24, NULL, 'RAS', 1, 'NON', 14, 11);
INSERT INTO `cites_certificatdetail` VALUES (25, NULL, 'RAS', 1, 'NON', 14, 12);
INSERT INTO `cites_certificatdetail` VALUES (26, NULL, 'ok', 1, 'NON', 15, 11);
INSERT INTO `cites_certificatdetail` VALUES (27, NULL, 'ol', 1, 'NON', 15, 12);
INSERT INTO `cites_certificatdetail` VALUES (28, NULL, NULL, 1, 'NON', 16, 2);
INSERT INTO `cites_certificatdetail` VALUES (29, NULL, NULL, 6, 'NON', 16, 4);
INSERT INTO `cites_certificatdetail` VALUES (30, NULL, NULL, 1, 'NON', 17, 1);
INSERT INTO `cites_certificatdetail` VALUES (31, NULL, NULL, 1, 'NON', 17, 6);
INSERT INTO `cites_certificatdetail` VALUES (32, NULL, NULL, 1, 'NON', 18, 3);
INSERT INTO `cites_certificatdetail` VALUES (33, NULL, NULL, 1, 'NON', 18, 6);
INSERT INTO `cites_certificatdetail` VALUES (34, NULL, NULL, 1, 'NON', 19, 5);
INSERT INTO `cites_certificatdetail` VALUES (35, NULL, NULL, 6, 'NON', 19, 3);
INSERT INTO `cites_certificatdetail` VALUES (36, NULL, 'non', 1, 'NON', 20, 11);
INSERT INTO `cites_certificatdetail` VALUES (37, NULL, 'lo', 1, 'NON', 20, 12);
INSERT INTO `cites_certificatdetail` VALUES (38, NULL, NULL, 1, 'NON', 21, 3);
INSERT INTO `cites_certificatdetail` VALUES (39, NULL, NULL, 1, 'NON', 21, 2);
INSERT INTO `cites_certificatdetail` VALUES (40, NULL, NULL, 1, 'NON', 22, 2);
INSERT INTO `cites_certificatdetail` VALUES (41, NULL, NULL, 1, 'NON', 22, 4);
INSERT INTO `cites_certificatdetail` VALUES (42, NULL, NULL, 3, 'NON', 23, 2);
INSERT INTO `cites_certificatdetail` VALUES (43, NULL, NULL, 6, 'NON', 23, 4);
INSERT INTO `cites_certificatdetail` VALUES (44, NULL, NULL, 6, 'NON', 24, 3);
INSERT INTO `cites_certificatdetail` VALUES (45, NULL, NULL, 5, 'NON', 24, 4);
INSERT INTO `cites_certificatdetail` VALUES (46, NULL, NULL, 2, 'NON', 25, 1);
INSERT INTO `cites_certificatdetail` VALUES (47, NULL, NULL, 1, 'NON', 25, 6);
INSERT INTO `cites_certificatdetail` VALUES (48, NULL, NULL, 5, 'NON', 25, 3);
INSERT INTO `cites_certificatdetail` VALUES (49, NULL, NULL, 3, 'NON', 26, 3);
INSERT INTO `cites_certificatdetail` VALUES (50, NULL, NULL, 2, 'NON', 26, 1);
INSERT INTO `cites_certificatdetail` VALUES (51, NULL, NULL, 5, 'NON', 27, 1);
INSERT INTO `cites_certificatdetail` VALUES (52, NULL, NULL, 4, 'NON', 27, 2);
INSERT INTO `cites_certificatdetail` VALUES (53, NULL, NULL, 5, 'NON', 28, 2);
INSERT INTO `cites_certificatdetail` VALUES (54, NULL, NULL, 4, 'NON', 28, 4);
INSERT INTO `cites_certificatdetail` VALUES (55, NULL, NULL, 901, 'NON', 29, 5);
INSERT INTO `cites_certificatdetail` VALUES (56, NULL, NULL, 23, 'NON', 30, 3);
INSERT INTO `cites_certificatdetail` VALUES (57, NULL, NULL, 8, 'NON', 30, 6);
INSERT INTO `cites_certificatdetail` VALUES (58, NULL, NULL, 9, 'NON', 30, 5);
INSERT INTO `cites_certificatdetail` VALUES (59, NULL, NULL, 80, 'NON', 31, 3);
INSERT INTO `cites_certificatdetail` VALUES (60, NULL, NULL, 20, 'NON', 31, 6);
INSERT INTO `cites_certificatdetail` VALUES (61, NULL, NULL, 20, 'NON', 32, 3);
INSERT INTO `cites_certificatdetail` VALUES (62, NULL, 'Grume', 20, 'NON', 33, 11);
INSERT INTO `cites_certificatdetail` VALUES (63, NULL, 'Statuettes', 2, 'NON', 34, 11);
INSERT INTO `cites_certificatdetail` VALUES (64, NULL, 'meubles', 5, 'NON', 34, 12);
INSERT INTO `cites_certificatdetail` VALUES (65, NULL, '', 8, 'NON', 35, 11);
INSERT INTO `cites_certificatdetail` VALUES (66, NULL, 'Morceaux de l\'espece sous formes d\'objets d\'art (28)', 9, 'NON', 35, 12);
INSERT INTO `cites_certificatdetail` VALUES (67, NULL, NULL, 20, 'NON', 36, 1);
INSERT INTO `cites_certificatdetail` VALUES (68, NULL, 'Grume', 20, 'NON', 37, 11);
INSERT INTO `cites_certificatdetail` VALUES (69, NULL, NULL, 6, 'NON', 38, 1);
INSERT INTO `cites_certificatdetail` VALUES (70, NULL, 'Test', 10, 'NON', 39, 11);
INSERT INTO `cites_certificatdetail` VALUES (71, NULL, 'ok', 1, 'NON', 40, 11);
INSERT INTO `cites_certificatdetail` VALUES (72, NULL, NULL, 9, 'NON', 41, 4);
INSERT INTO `cites_certificatdetail` VALUES (73, NULL, NULL, 3, 'NON', 42, 1);
INSERT INTO `cites_certificatdetail` VALUES (74, NULL, NULL, 12, 'NON', 42, 6);
INSERT INTO `cites_certificatdetail` VALUES (75, NULL, 'Bic', 1, 'NON', 43, 11);
INSERT INTO `cites_certificatdetail` VALUES (76, NULL, 'statuettes', 24, 'NON', 44, 11);
INSERT INTO `cites_certificatdetail` VALUES (77, NULL, 'Meubles', 5, 'NON', 44, 12);
INSERT INTO `cites_certificatdetail` VALUES (78, NULL, 'Kg', 45, 'NON', 45, 11);
INSERT INTO `cites_certificatdetail` VALUES (79, NULL, 'Morceau de planche', 27, 'NON', 46, 12);
INSERT INTO `cites_certificatdetail` VALUES (80, NULL, NULL, 5, 'NON', 47, 1);
INSERT INTO `cites_certificatdetail` VALUES (81, NULL, NULL, 9, 'NON', 47, 2);

-- ----------------------------
-- Table structure for cites_certificattype
-- ----------------------------
DROP TABLE IF EXISTS `cites_certificattype`;
CREATE TABLE `cites_certificattype`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nombrejourvalide` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_certificattype
-- ----------------------------
INSERT INTO `cites_certificattype` VALUES (1, 'CODEAS', 'CERTIFICAT D’ORIGINE DE DETENTION D’ESPECES ANIMALES SAUVAGES', 15);
INSERT INTO `cites_certificattype` VALUES (2, 'CODOAB', 'CERTIFICAT D’ORIGINE DE DETENTION DES OBJETS ARTISANAUX EN BOIS', 15);

-- ----------------------------
-- Table structure for cites_detentionpersonnel
-- ----------------------------
DROP TABLE IF EXISTS `cites_detentionpersonnel`;
CREATE TABLE `cites_detentionpersonnel`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `suppri` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateenregistre` datetime(0) DEFAULT NULL,
  `butlibelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `datevisa` datetime(0) DEFAULT NULL,
  `dateval` datetime(0) DEFAULT NULL,
  `codeEmploye` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployevisa` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployeval` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `buttransaction` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idPersonneDemandeur` int(11) DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 7 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for cites_detentionpersonneldetail
-- ----------------------------
DROP TABLE IF EXISTS `cites_detentionpersonneldetail`;
CREATE TABLE `cites_detentionpersonneldetail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `suppr` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `adresselieudetention` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `marquedistinctif` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nature` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idNature` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  `idCitesdetention` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for cites_fermeagrement
-- ----------------------------
DROP TABLE IF EXISTS `cites_fermeagrement`;
CREATE TABLE `cites_fermeagrement`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeagrement` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `suppri` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateenregistre` datetime(0) DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `datevisa` datetime(0) DEFAULT NULL,
  `dateval` datetime(0) DEFAULT NULL,
  `codeEmploye` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployevisa` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployeval` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idPersonnePm` int(11) DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_fermeagrement
-- ----------------------------
INSERT INTO `cites_fermeagrement` VALUES (4, 'AGR/00001/23', 'VALIDER', 'NON', '2023-10-09 10:32:33', NULL, '2023-10-24', '2023-10-09 10:50:59', '2023-10-09 10:51:05', 'GBLO', 'GBLO', 'GBLO', 1, 6, 4);

-- ----------------------------
-- Table structure for cites_fermeagrementdetail
-- ----------------------------
DROP TABLE IF EXISTS `cites_fermeagrementdetail`;
CREATE TABLE `cites_fermeagrementdetail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `suppr` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `adresselieudetention` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `marquedistinctif` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nature` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idNature` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  `idCitesFermeagrement` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_fermeagrementdetail
-- ----------------------------
INSERT INTO `cites_fermeagrementdetail` VALUES (3, 'NON', 'uu', 'uu', 'uu', NULL, 3, 4);
INSERT INTO `cites_fermeagrementdetail` VALUES (4, 'NON', 'rr', 'rr', 'rr', NULL, 4, 4);

-- ----------------------------
-- Table structure for cites_introductionmer
-- ----------------------------
DROP TABLE IF EXISTS `cites_introductionmer`;
CREATE TABLE `cites_introductionmer`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `butlibelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `suppri` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateenregistre` datetime(0) DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `datevisa` datetime(0) DEFAULT NULL,
  `dateval` datetime(0) DEFAULT NULL,
  `idButtransaction` int(11) DEFAULT NULL,
  `codeEmploye` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployevisa` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployeval` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `buttransaction` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idPersonneDemandeur` int(11) DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 10 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_introductionmer
-- ----------------------------
INSERT INTO `cites_introductionmer` VALUES (5, 'MER/00001/23', 'VALIDER', NULL, 'NON', '2023-10-10 10:22:08', NULL, '2023-10-25', '2023-10-10 10:34:56', '2023-10-10 11:13:40', NULL, 'GBLO', 'GBLO', 'GBLO', NULL, 1, 2, 4);
INSERT INTO `cites_introductionmer` VALUES (6, NULL, 'DEMANDE', NULL, 'NON', '2023-10-10 10:57:02', NULL, NULL, NULL, NULL, 2, 'GBLO', NULL, NULL, NULL, 1, 2, NULL);
INSERT INTO `cites_introductionmer` VALUES (7, NULL, 'DEMANDE', NULL, 'NON', '2023-10-10 11:00:52', NULL, NULL, NULL, NULL, 2, 'GBLO', NULL, NULL, 1, 1, 3, NULL);
INSERT INTO `cites_introductionmer` VALUES (8, NULL, 'DEMANDE', NULL, 'NON', '2023-10-10 11:09:08', NULL, NULL, NULL, NULL, 1, 'GBLO', NULL, NULL, NULL, 1, 1, NULL);
INSERT INTO `cites_introductionmer` VALUES (9, NULL, 'DEMANDE', 'Zoologue', 'NON', '2023-10-10 11:18:42', NULL, NULL, NULL, NULL, NULL, 'GBLO', NULL, NULL, NULL, 1, 3, NULL);

-- ----------------------------
-- Table structure for cites_introductionmerdetail
-- ----------------------------
DROP TABLE IF EXISTS `cites_introductionmerdetail`;
CREATE TABLE `cites_introductionmerdetail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `suppr` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `sexe` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nomcentreacceuil` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `adrcentreacceuil` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `qte` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  `idCitesintroductionmer` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 10 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_introductionmerdetail
-- ----------------------------
INSERT INTO `cites_introductionmerdetail` VALUES (5, 'NON', 'F', 'TY', 'pm', 2, 3, 5);
INSERT INTO `cites_introductionmerdetail` VALUES (6, 'NON', 'F', 'tt', 'tt', 6, 4, 6);
INSERT INTO `cites_introductionmerdetail` VALUES (7, 'NON', 'M', 'tt', 'tt', 1, 3, 7);
INSERT INTO `cites_introductionmerdetail` VALUES (8, 'NON', 'M', 'yy', 'tt', 1, 3, 8);
INSERT INTO `cites_introductionmerdetail` VALUES (9, 'NON', 'F', 'tg', 'rr', 1, 3, 9);

-- ----------------------------
-- Table structure for cites_naturespecimens
-- ----------------------------
DROP TABLE IF EXISTS `cites_naturespecimens`;
CREATE TABLE `cites_naturespecimens`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_naturespecimens
-- ----------------------------
INSERT INTO `cites_naturespecimens` VALUES (3, 'N1', 'Nature 1');
INSERT INTO `cites_naturespecimens` VALUES (4, 'N2', 'Nature 2');

-- ----------------------------
-- Table structure for cites_parametre
-- ----------------------------
DROP TABLE IF EXISTS `cites_parametre`;
CREATE TABLE `cites_parametre`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `titre` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `titrepo` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nomprenomsignataire` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateenregg` date DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `actif` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_parametre
-- ----------------------------
INSERT INTO `cites_parametre` VALUES (3, 'CODEAS', 'P.LE DIRECTEUR DES RESSOURCES FORESTIERES p.o ', 'Le chef division des aires protégées et de la faune', 'Lt-Col ADJEI-TOURE Issobou', '2023-09-21', 1, 'OUI');
INSERT INTO `cites_parametre` VALUES (4, 'CODOAB', 'LE DIRECTEUR DES RESSOURCES FORESTIERES', '', 'Dr Amah ATUTONU', '2023-09-21', 1, 'OUI');
INSERT INTO `cites_parametre` VALUES (5, 'PERMISCITES', 'LE DIRECTEUR DES RESSOURCES FORESTIERES', NULL, 'Dr Amah ATUTONU', '2023-09-21', 1, 'OUI');

-- ----------------------------
-- Table structure for cites_pays
-- ----------------------------
DROP TABLE IF EXISTS `cites_pays`;
CREATE TABLE `cites_pays`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nationalite` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 263 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_pays
-- ----------------------------
INSERT INTO `cites_pays` VALUES (1, 'AF', 'Afghanistan', '');
INSERT INTO `cites_pays` VALUES (2, 'ZA', 'Afrique du Sud', '');
INSERT INTO `cites_pays` VALUES (3, 'AX', 'Åland, Îles', '');
INSERT INTO `cites_pays` VALUES (7, 'AL', 'Albanie', NULL);
INSERT INTO `cites_pays` VALUES (8, 'DZ', 'Algérie', NULL);
INSERT INTO `cites_pays` VALUES (9, 'DE', 'Allemagne', NULL);
INSERT INTO `cites_pays` VALUES (10, 'DD', 'Allemagne de l\'EST', NULL);
INSERT INTO `cites_pays` VALUES (11, 'AD', 'Andorre', NULL);
INSERT INTO `cites_pays` VALUES (12, 'AO', 'Angola', NULL);
INSERT INTO `cites_pays` VALUES (13, 'AI', 'Anguilla', NULL);
INSERT INTO `cites_pays` VALUES (14, 'AQ', 'Antarctique', NULL);
INSERT INTO `cites_pays` VALUES (15, 'AG', 'Antigua et Barbuda', NULL);
INSERT INTO `cites_pays` VALUES (16, 'AN', 'Antilles néerlandaises', NULL);
INSERT INTO `cites_pays` VALUES (17, 'SA', 'Arabie Saoudite', NULL);
INSERT INTO `cites_pays` VALUES (18, 'AR', 'Argentine', NULL);
INSERT INTO `cites_pays` VALUES (19, 'AM', 'Arménie', NULL);
INSERT INTO `cites_pays` VALUES (20, 'AW', 'Aruba', NULL);
INSERT INTO `cites_pays` VALUES (21, 'AU', 'Australie', NULL);
INSERT INTO `cites_pays` VALUES (22, 'AT', 'Autriche', NULL);
INSERT INTO `cites_pays` VALUES (23, 'AZ', 'Azerbaïdjan', NULL);
INSERT INTO `cites_pays` VALUES (24, 'BS', 'Bahamas', NULL);
INSERT INTO `cites_pays` VALUES (25, 'BH', 'Bahrein', NULL);
INSERT INTO `cites_pays` VALUES (26, 'BD', 'Bangladesh', NULL);
INSERT INTO `cites_pays` VALUES (27, 'BB', 'Barbade', NULL);
INSERT INTO `cites_pays` VALUES (28, 'BY', 'Bélarus', NULL);
INSERT INTO `cites_pays` VALUES (29, 'BE', 'Belgique', NULL);
INSERT INTO `cites_pays` VALUES (30, 'BZ', 'Bélize', NULL);
INSERT INTO `cites_pays` VALUES (31, 'BJ', 'Bénin', NULL);
INSERT INTO `cites_pays` VALUES (32, 'BM', 'Bermudes', NULL);
INSERT INTO `cites_pays` VALUES (33, 'BT', 'Bhoutan', NULL);
INSERT INTO `cites_pays` VALUES (34, 'BO', 'Bolivie (État plurinational de)', NULL);
INSERT INTO `cites_pays` VALUES (35, 'BQ', 'Bonaire, Saint-Eustache et Saba', NULL);
INSERT INTO `cites_pays` VALUES (36, 'BA', 'Bosnie-Herzégovine', NULL);
INSERT INTO `cites_pays` VALUES (37, 'BW', 'Botswana', NULL);
INSERT INTO `cites_pays` VALUES (38, 'BV', 'Bouvet, Ile', NULL);
INSERT INTO `cites_pays` VALUES (39, 'BR', 'Brésil', NULL);
INSERT INTO `cites_pays` VALUES (40, 'BN', 'Brunéi Darussalam', NULL);
INSERT INTO `cites_pays` VALUES (41, 'BG', 'Bulgarie', NULL);
INSERT INTO `cites_pays` VALUES (42, 'BF', 'Burkina Faso', NULL);
INSERT INTO `cites_pays` VALUES (43, 'BI', 'Burundi', NULL);
INSERT INTO `cites_pays` VALUES (44, 'CV', 'Cabo Verde', NULL);
INSERT INTO `cites_pays` VALUES (45, 'KY', 'Caïmans, Iles', NULL);
INSERT INTO `cites_pays` VALUES (46, 'KH', 'Cambodge', NULL);
INSERT INTO `cites_pays` VALUES (47, 'CM', 'Cameroun', NULL);
INSERT INTO `cites_pays` VALUES (48, 'CA', 'Canada', NULL);
INSERT INTO `cites_pays` VALUES (49, 'CL', 'Chili', NULL);
INSERT INTO `cites_pays` VALUES (50, 'CN', 'Chine', NULL);
INSERT INTO `cites_pays` VALUES (51, 'CX', 'Christmas, île', NULL);
INSERT INTO `cites_pays` VALUES (52, 'CY', 'Chypre', NULL);
INSERT INTO `cites_pays` VALUES (53, 'CC', 'Cocos/Keeling (Îles)', NULL);
INSERT INTO `cites_pays` VALUES (54, 'CO', 'Colombie', NULL);
INSERT INTO `cites_pays` VALUES (55, 'KM', 'Comores', NULL);
INSERT INTO `cites_pays` VALUES (56, 'CG', 'Congo', NULL);
INSERT INTO `cites_pays` VALUES (57, 'CD', 'Congo, République démocratique du', NULL);
INSERT INTO `cites_pays` VALUES (58, 'CK', 'Cook, Iles', NULL);
INSERT INTO `cites_pays` VALUES (59, 'KR', 'Corée, République de', NULL);
INSERT INTO `cites_pays` VALUES (60, 'KP', 'Corée, République populaire démocratique de', NULL);
INSERT INTO `cites_pays` VALUES (61, 'CR', 'Costa Rica', NULL);
INSERT INTO `cites_pays` VALUES (62, 'CI', 'Côte d\'Ivoire', NULL);
INSERT INTO `cites_pays` VALUES (63, 'HR', 'Croatie', NULL);
INSERT INTO `cites_pays` VALUES (64, 'CU', 'Cuba', NULL);
INSERT INTO `cites_pays` VALUES (65, 'CW', 'Curaçao', NULL);
INSERT INTO `cites_pays` VALUES (66, 'DK', 'Danemark', NULL);
INSERT INTO `cites_pays` VALUES (67, 'DJ', 'Djibouti', NULL);
INSERT INTO `cites_pays` VALUES (68, 'DO', 'Dominicaine, République', NULL);
INSERT INTO `cites_pays` VALUES (69, 'DM', 'Dominique', NULL);
INSERT INTO `cites_pays` VALUES (70, 'EG', 'Egypte', NULL);
INSERT INTO `cites_pays` VALUES (71, 'SV', 'El Salvador', NULL);
INSERT INTO `cites_pays` VALUES (72, 'AE', 'Emirats arabes unis', NULL);
INSERT INTO `cites_pays` VALUES (73, 'EC', 'Equateur', NULL);
INSERT INTO `cites_pays` VALUES (74, 'ER', 'Erythrée', NULL);
INSERT INTO `cites_pays` VALUES (75, 'ES', 'Espagne', NULL);
INSERT INTO `cites_pays` VALUES (76, 'EE', 'Estonie', NULL);
INSERT INTO `cites_pays` VALUES (77, 'US', 'Etats-Unis d\'Amérique', NULL);
INSERT INTO `cites_pays` VALUES (78, 'ET', 'Ethiopie', NULL);
INSERT INTO `cites_pays` VALUES (79, 'FK', 'Falkland/Malouines (Îles)', NULL);
INSERT INTO `cites_pays` VALUES (80, 'FO', 'Féroé, îles', NULL);
INSERT INTO `cites_pays` VALUES (81, 'FJ', 'Fidji', NULL);
INSERT INTO `cites_pays` VALUES (82, 'FI', 'Finlande', NULL);
INSERT INTO `cites_pays` VALUES (83, 'FR', 'France', NULL);
INSERT INTO `cites_pays` VALUES (84, 'GA', 'Gabon', NULL);
INSERT INTO `cites_pays` VALUES (85, 'GM', 'Gambie', NULL);
INSERT INTO `cites_pays` VALUES (86, 'GE', 'Géorgie', NULL);
INSERT INTO `cites_pays` VALUES (87, 'GS', 'Géorgie du sud et les îles Sandwich du sud', NULL);
INSERT INTO `cites_pays` VALUES (88, 'GH', 'Ghana', NULL);
INSERT INTO `cites_pays` VALUES (89, 'GI', 'Gibraltar', NULL);
INSERT INTO `cites_pays` VALUES (90, 'GR', 'Grèce', NULL);
INSERT INTO `cites_pays` VALUES (91, 'GD', 'Grenade', NULL);
INSERT INTO `cites_pays` VALUES (92, 'GL', 'Groenland', NULL);
INSERT INTO `cites_pays` VALUES (93, 'GP', 'Guadeloupe', NULL);
INSERT INTO `cites_pays` VALUES (94, 'GU', 'Guam', NULL);
INSERT INTO `cites_pays` VALUES (95, 'GT', 'Guatemala', NULL);
INSERT INTO `cites_pays` VALUES (96, 'GG', 'Guernesey', NULL);
INSERT INTO `cites_pays` VALUES (97, 'GN', 'Guinée', NULL);
INSERT INTO `cites_pays` VALUES (98, 'GW', 'Guinée-Bissau', NULL);
INSERT INTO `cites_pays` VALUES (99, 'GQ', 'Guinée équatoriale', NULL);
INSERT INTO `cites_pays` VALUES (100, 'GY', 'Guyana', NULL);
INSERT INTO `cites_pays` VALUES (101, 'GF', 'Guyane française', NULL);
INSERT INTO `cites_pays` VALUES (102, 'HT', 'Haïti', NULL);
INSERT INTO `cites_pays` VALUES (103, 'HM', 'Heard, Ile et MacDonald, îles', NULL);
INSERT INTO `cites_pays` VALUES (104, 'HN', 'Honduras', NULL);
INSERT INTO `cites_pays` VALUES (105, 'HK', 'Hong Kong', NULL);
INSERT INTO `cites_pays` VALUES (106, 'HU', 'Hongrie', NULL);
INSERT INTO `cites_pays` VALUES (107, 'IM', 'Île de Man', NULL);
INSERT INTO `cites_pays` VALUES (108, 'UM', 'Îles mineures éloignées des Etats-Unis', NULL);
INSERT INTO `cites_pays` VALUES (109, 'VG', 'Îles vierges britanniques', NULL);
INSERT INTO `cites_pays` VALUES (110, 'VI', 'Îles vierges des Etats-Unis', NULL);
INSERT INTO `cites_pays` VALUES (111, 'IN', 'Inde', NULL);
INSERT INTO `cites_pays` VALUES (112, 'IO', 'Indien (Territoire britannique de l\'océan)', NULL);
INSERT INTO `cites_pays` VALUES (113, 'ID', 'Indonésie', NULL);
INSERT INTO `cites_pays` VALUES (114, 'IR', 'Iran, République islamique d\'', NULL);
INSERT INTO `cites_pays` VALUES (115, 'IQ', 'Iraq', NULL);
INSERT INTO `cites_pays` VALUES (116, 'IE', 'Irlande', NULL);
INSERT INTO `cites_pays` VALUES (117, 'IS', 'Islande', NULL);
INSERT INTO `cites_pays` VALUES (118, 'IL', 'Israël', NULL);
INSERT INTO `cites_pays` VALUES (119, 'IT', 'Italie', NULL);
INSERT INTO `cites_pays` VALUES (120, 'JM', 'Jamaïque', NULL);
INSERT INTO `cites_pays` VALUES (121, 'JP', 'Japon', NULL);
INSERT INTO `cites_pays` VALUES (122, 'JE', 'Jersey', NULL);
INSERT INTO `cites_pays` VALUES (123, 'JO', 'Jordanie', NULL);
INSERT INTO `cites_pays` VALUES (124, 'KZ', 'Kazakhstan', NULL);
INSERT INTO `cites_pays` VALUES (125, 'KE', 'Kenya', NULL);
INSERT INTO `cites_pays` VALUES (126, 'KG', 'Kirghizistan', NULL);
INSERT INTO `cites_pays` VALUES (127, 'KI', 'Kiribati', NULL);
INSERT INTO `cites_pays` VALUES (128, 'KW', 'Koweït', NULL);
INSERT INTO `cites_pays` VALUES (129, 'LA', 'Lao, République démocratique populaire', NULL);
INSERT INTO `cites_pays` VALUES (130, 'LS', 'Lesotho', NULL);
INSERT INTO `cites_pays` VALUES (131, 'LV', 'Lettonie', NULL);
INSERT INTO `cites_pays` VALUES (132, 'LB', 'Liban', NULL);
INSERT INTO `cites_pays` VALUES (133, 'LR', 'Libéria', NULL);
INSERT INTO `cites_pays` VALUES (134, 'LY', 'Libye', NULL);
INSERT INTO `cites_pays` VALUES (135, 'LI', 'Liechtenstein', NULL);
INSERT INTO `cites_pays` VALUES (136, 'LT', 'Lituanie', NULL);
INSERT INTO `cites_pays` VALUES (137, 'LU', 'Luxembourg', NULL);
INSERT INTO `cites_pays` VALUES (138, 'MO', 'Macao', NULL);
INSERT INTO `cites_pays` VALUES (139, 'MK', 'Macédoine, l\'ex-République yougoslave de', NULL);
INSERT INTO `cites_pays` VALUES (140, 'MG', 'Madagascar', NULL);
INSERT INTO `cites_pays` VALUES (141, 'MY', 'Malaisie', NULL);
INSERT INTO `cites_pays` VALUES (142, 'MW', 'Malawi', NULL);
INSERT INTO `cites_pays` VALUES (143, 'MV', 'Maldives', NULL);
INSERT INTO `cites_pays` VALUES (144, 'ML', 'Mali', NULL);
INSERT INTO `cites_pays` VALUES (145, 'MT', 'Malte', NULL);
INSERT INTO `cites_pays` VALUES (146, 'MP', 'Mariannes du nord, Iles', NULL);
INSERT INTO `cites_pays` VALUES (147, 'MA', 'Maroc', NULL);
INSERT INTO `cites_pays` VALUES (148, 'MH', 'Marshall, Iles', NULL);
INSERT INTO `cites_pays` VALUES (149, 'MQ', 'Martinique', NULL);
INSERT INTO `cites_pays` VALUES (150, 'MU', 'Maurice', NULL);
INSERT INTO `cites_pays` VALUES (151, 'MR', 'Mauritanie', NULL);
INSERT INTO `cites_pays` VALUES (152, 'YT', 'Mayotte', NULL);
INSERT INTO `cites_pays` VALUES (153, 'MX', 'Mexique', NULL);
INSERT INTO `cites_pays` VALUES (154, 'FM', 'Micronésie, Etats Fédérés de', NULL);
INSERT INTO `cites_pays` VALUES (155, 'MD', 'Moldova, République de', NULL);
INSERT INTO `cites_pays` VALUES (156, 'MC', 'Monaco', NULL);
INSERT INTO `cites_pays` VALUES (157, 'MN', 'Mongolie', NULL);
INSERT INTO `cites_pays` VALUES (158, 'ME', 'Monténégro', NULL);
INSERT INTO `cites_pays` VALUES (159, 'MS', 'Montserrat', NULL);
INSERT INTO `cites_pays` VALUES (160, 'MZ', 'Mozambique', NULL);
INSERT INTO `cites_pays` VALUES (161, 'MM', 'Myanmar', NULL);
INSERT INTO `cites_pays` VALUES (162, 'NA', 'Namibie', NULL);
INSERT INTO `cites_pays` VALUES (163, 'NR', 'Nauru', NULL);
INSERT INTO `cites_pays` VALUES (164, 'NP', 'Népal', NULL);
INSERT INTO `cites_pays` VALUES (165, 'NI', 'Nicaragua', NULL);
INSERT INTO `cites_pays` VALUES (166, 'NE', 'Niger', NULL);
INSERT INTO `cites_pays` VALUES (167, 'NG', 'Nigéria', NULL);
INSERT INTO `cites_pays` VALUES (168, 'NU', 'Niue', NULL);
INSERT INTO `cites_pays` VALUES (169, 'NF', 'Norfolk, Ile', NULL);
INSERT INTO `cites_pays` VALUES (170, 'NO', 'Norvège', NULL);
INSERT INTO `cites_pays` VALUES (171, 'NC', 'Nouvelle-Calédonie', NULL);
INSERT INTO `cites_pays` VALUES (172, 'NZ', 'Nouvelle-Zélande', NULL);
INSERT INTO `cites_pays` VALUES (173, 'OM', 'Oman', NULL);
INSERT INTO `cites_pays` VALUES (174, 'UG', 'Ouganda', NULL);
INSERT INTO `cites_pays` VALUES (175, 'UZ', 'Ouzbékistan', NULL);
INSERT INTO `cites_pays` VALUES (176, 'PK', 'Pakistan', NULL);
INSERT INTO `cites_pays` VALUES (177, 'PW', 'Palaos', NULL);
INSERT INTO `cites_pays` VALUES (178, 'PS', 'Palestine, Etat de', NULL);
INSERT INTO `cites_pays` VALUES (179, 'PA', 'Panama', NULL);
INSERT INTO `cites_pays` VALUES (180, 'PG', 'Papouasie-Nouvelle-Guinée', NULL);
INSERT INTO `cites_pays` VALUES (181, 'PY', 'Paraguay', NULL);
INSERT INTO `cites_pays` VALUES (182, 'NL', 'Pays-Bas', NULL);
INSERT INTO `cites_pays` VALUES (183, 'XX', 'Pays inconnu', NULL);
INSERT INTO `cites_pays` VALUES (184, 'ZZ', 'Pays multiples', NULL);
INSERT INTO `cites_pays` VALUES (185, 'PE', 'Pérou', NULL);
INSERT INTO `cites_pays` VALUES (186, 'PH', 'Philippines', NULL);
INSERT INTO `cites_pays` VALUES (187, 'PN', 'Pitcairn', NULL);
INSERT INTO `cites_pays` VALUES (188, 'PL', 'Pologne', NULL);
INSERT INTO `cites_pays` VALUES (189, 'PF', 'Polynésie française', NULL);
INSERT INTO `cites_pays` VALUES (190, 'PR', 'Porto Rico', NULL);
INSERT INTO `cites_pays` VALUES (191, 'PT', 'Portugal', NULL);
INSERT INTO `cites_pays` VALUES (192, 'QA', 'Qatar', NULL);
INSERT INTO `cites_pays` VALUES (193, 'SY', 'République arabe syrienne', NULL);
INSERT INTO `cites_pays` VALUES (194, 'CF', 'République centrafricaine', NULL);
INSERT INTO `cites_pays` VALUES (195, 'RE', 'Réunion', NULL);
INSERT INTO `cites_pays` VALUES (196, 'RO', 'Roumanie', NULL);
INSERT INTO `cites_pays` VALUES (197, 'GB', 'Royaume-Uni de Grande-Bretagne et d\'Irlande du Nord', NULL);
INSERT INTO `cites_pays` VALUES (198, 'RU', 'Russie, Fédération de', NULL);
INSERT INTO `cites_pays` VALUES (199, 'RW', 'Rwanda', NULL);
INSERT INTO `cites_pays` VALUES (200, 'EH', 'Sahara occidental', NULL);
INSERT INTO `cites_pays` VALUES (201, 'BL', 'Saint-Barthélemy', NULL);
INSERT INTO `cites_pays` VALUES (202, 'KN', 'Saint-Kitts-et-Nevis', NULL);
INSERT INTO `cites_pays` VALUES (203, 'SM', 'Saint-Marin', NULL);
INSERT INTO `cites_pays` VALUES (204, 'MF', 'Saint-Martin (partie française)', NULL);
INSERT INTO `cites_pays` VALUES (205, 'SX', 'Saint-Martin (partie néerlandaise)', NULL);
INSERT INTO `cites_pays` VALUES (206, 'PM', 'Saint-Pierre-et-Miquelon', NULL);
INSERT INTO `cites_pays` VALUES (207, 'VA', 'Saint-Siège', NULL);
INSERT INTO `cites_pays` VALUES (208, 'VC', 'Saint-Vincent-et-les-Grenadines', NULL);
INSERT INTO `cites_pays` VALUES (209, 'SH', 'Sainte-Hélène, Ascension et Tristan da Cunha', NULL);
INSERT INTO `cites_pays` VALUES (210, 'LC', 'Sainte-Lucie', NULL);
INSERT INTO `cites_pays` VALUES (211, 'SB', 'Salomon, Iles', NULL);
INSERT INTO `cites_pays` VALUES (212, 'WS', 'Samoa', NULL);
INSERT INTO `cites_pays` VALUES (213, 'AS', 'Samoa américaines', NULL);
INSERT INTO `cites_pays` VALUES (214, 'ST', 'Sao Tomé-et-Principe', NULL);
INSERT INTO `cites_pays` VALUES (215, 'SN', 'Sénégal', NULL);
INSERT INTO `cites_pays` VALUES (216, 'RS', 'Serbie', NULL);
INSERT INTO `cites_pays` VALUES (217, 'SC', 'Seychelles', NULL);
INSERT INTO `cites_pays` VALUES (218, 'SL', 'Sierra Leone', NULL);
INSERT INTO `cites_pays` VALUES (219, 'SG', 'Singapour', NULL);
INSERT INTO `cites_pays` VALUES (220, 'SK', 'Slovaquie', NULL);
INSERT INTO `cites_pays` VALUES (221, 'SI', 'Slovénie', NULL);
INSERT INTO `cites_pays` VALUES (222, 'SO', 'Somalie', NULL);
INSERT INTO `cites_pays` VALUES (223, 'SD', 'Soudan', NULL);
INSERT INTO `cites_pays` VALUES (224, 'SS', 'Soudan du Sud', NULL);
INSERT INTO `cites_pays` VALUES (225, 'LK', 'Sri Lanka', NULL);
INSERT INTO `cites_pays` VALUES (226, 'SE', 'Suède', NULL);
INSERT INTO `cites_pays` VALUES (227, 'CH', 'Suisse', NULL);
INSERT INTO `cites_pays` VALUES (228, 'SR', 'Suriname', NULL);
INSERT INTO `cites_pays` VALUES (229, 'SJ', 'Svalbard et île Jan Mayen', NULL);
INSERT INTO `cites_pays` VALUES (230, 'SZ', 'Swaziland', NULL);
INSERT INTO `cites_pays` VALUES (231, 'TJ', 'Tadjikistan', NULL);
INSERT INTO `cites_pays` VALUES (232, 'TW', 'Taïwan, Province de Chine', NULL);
INSERT INTO `cites_pays` VALUES (233, 'TZ', 'Tanzanie, République unie de', NULL);
INSERT INTO `cites_pays` VALUES (234, 'TD', 'Tchad', NULL);
INSERT INTO `cites_pays` VALUES (235, 'CS', 'Tchécoslovaquie', NULL);
INSERT INTO `cites_pays` VALUES (236, 'CZ', 'Tchèque, République', NULL);
INSERT INTO `cites_pays` VALUES (237, 'TF', 'Terres australes françaises', NULL);
INSERT INTO `cites_pays` VALUES (238, 'TH', 'Thaïlande', NULL);
INSERT INTO `cites_pays` VALUES (239, 'TL', 'Timor-Leste', NULL);
INSERT INTO `cites_pays` VALUES (240, 'TG', 'Togo', NULL);
INSERT INTO `cites_pays` VALUES (241, 'TK', 'Tokelau', NULL);
INSERT INTO `cites_pays` VALUES (242, 'TO', 'Tonga', NULL);
INSERT INTO `cites_pays` VALUES (243, 'TT', 'Trinité-et-Tobago', NULL);
INSERT INTO `cites_pays` VALUES (244, 'TN', 'Tunisie', NULL);
INSERT INTO `cites_pays` VALUES (245, 'TM', 'Turkménistan', NULL);
INSERT INTO `cites_pays` VALUES (246, 'TC', 'Turks-et-Caïcos (Îles)', NULL);
INSERT INTO `cites_pays` VALUES (247, 'TR', 'Turquie', NULL);
INSERT INTO `cites_pays` VALUES (248, 'TV', 'Tuvalu', NULL);
INSERT INTO `cites_pays` VALUES (249, 'UA', 'Ukraine', NULL);
INSERT INTO `cites_pays` VALUES (250, 'SU', 'URSS', NULL);
INSERT INTO `cites_pays` VALUES (251, 'UY', 'Uruguay', NULL);
INSERT INTO `cites_pays` VALUES (252, 'VU', 'Vanuatu', NULL);
INSERT INTO `cites_pays` VALUES (253, NULL, 'Vatican : voir Saint-Siège', NULL);
INSERT INTO `cites_pays` VALUES (254, 'VE', 'Venezuela (République bolivarienne du)', NULL);
INSERT INTO `cites_pays` VALUES (255, 'VN', 'Viet Nam', NULL);
INSERT INTO `cites_pays` VALUES (256, 'VD', 'Viet Nam (Sud)', NULL);
INSERT INTO `cites_pays` VALUES (257, 'WF', 'Wallis et Futuna', NULL);
INSERT INTO `cites_pays` VALUES (258, 'YE', 'Yémen', NULL);
INSERT INTO `cites_pays` VALUES (259, 'YU', 'Yougoslavie', NULL);
INSERT INTO `cites_pays` VALUES (260, 'ZR', 'Zaïre', NULL);
INSERT INTO `cites_pays` VALUES (261, 'ZM', 'Zambie', NULL);
INSERT INTO `cites_pays` VALUES (262, 'ZW', 'Zimbabwe', NULL);

-- ----------------------------
-- Table structure for cites_permis
-- ----------------------------
DROP TABLE IF EXISTS `cites_permis`;
CREATE TABLE `cites_permis`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `typePermis` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `remarquePermis` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `condictionsparticulier` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateconnaissement` date DEFAULT NULL,
  `datedebut` date DEFAULT NULL,
  `datedelivrance` date DEFAULT NULL,
  `dateenregister` date DEFAULT NULL,
  `datevalidite` date DEFAULT NULL,
  `datevisa` datetime(0) DEFAULT NULL,
  `datevalider` datetime(0) DEFAULT NULL,
  `dateretourvisa` datetime(0) DEFAULT NULL,
  `datesuppr` datetime(0) DEFAULT NULL,
  `dateretrait` datetime(0) DEFAULT NULL,
  `dateapprobation` datetime(0) DEFAULT NULL,
  `etatdetail` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `lieuconnaissement` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numeroPermis` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numeroTimbresecurite` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idButtransaction` int(11) DEFAULT NULL,
  `codeEmployeDelivrance` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployeEnreg` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployeVisa` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployeValid` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idExportateur` int(11) DEFAULT NULL,
  `idExportateurPays` int(11) DEFAULT NULL,
  `idImportateur` int(11) DEFAULT NULL,
  `idImportateurPays` int(11) DEFAULT NULL,
  `idOrganegestion` int(11) DEFAULT NULL,
  `idTypetransaction` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `suppr` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  `reprise` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idCitesPermis` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_cites_permis_idExportateurPays`(`idExportateurPays`) USING BTREE,
  INDEX `FK_cites_permis_idOrganegestion`(`idOrganegestion`) USING BTREE,
  INDEX `FK_cites_permis_codeEmployeValid`(`codeEmployeValid`) USING BTREE,
  INDEX `FK_cites_permis_idImportateur`(`idImportateur`) USING BTREE,
  INDEX `FK_cites_permis_codeEmployeDelivrance`(`codeEmployeDelivrance`) USING BTREE,
  INDEX `FK_cites_permis_idTypetransaction`(`idTypetransaction`) USING BTREE,
  INDEX `FK_cites_permis_idExportateur`(`idExportateur`) USING BTREE,
  INDEX `FK_cites_permis_idButtransaction`(`idButtransaction`) USING BTREE,
  INDEX `FK_cites_permis_idImportateurPays`(`idImportateurPays`) USING BTREE,
  INDEX `FK_cites_permis_codeEmployeEnreg`(`codeEmployeEnreg`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 36 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permis
-- ----------------------------
INSERT INTO `cites_permis` VALUES (4, 'EXPORTATION', NULL, NULL, 'yyyy', NULL, NULL, NULL, '2023-09-07', NULL, '2023-09-15 09:38:01', '2023-09-18 10:08:00', '2023-09-15 09:26:30', NULL, NULL, '2023-09-18 00:00:00', NULL, 'VALIDER', NULL, NULL, '85588', 1, NULL, NULL, NULL, NULL, 2, NULL, 1, 1, NULL, NULL, NULL, 'NON', NULL, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (5, 'IMPORTATION', NULL, NULL, 'Ras', NULL, NULL, NULL, '2023-09-19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '9652', 1, NULL, NULL, NULL, NULL, 2, NULL, 1, 1, NULL, NULL, NULL, 'NON', NULL, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (9, 'REEXPORTATION', NULL, NULL, 'RAs', NULL, NULL, NULL, '2023-09-19', NULL, '2023-09-19 12:31:47', '2023-09-19 12:32:16', '2023-09-19 12:26:13', NULL, NULL, '2023-09-19 00:00:00', NULL, 'VALIDER', NULL, NULL, '858', 1, NULL, NULL, NULL, NULL, 2, NULL, 2, 1, NULL, NULL, NULL, 'NON', NULL, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (8, 'REEXPORTATION', NULL, NULL, '', NULL, NULL, NULL, '2023-09-19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '0', 1, NULL, NULL, NULL, NULL, 3, NULL, 1, 1, NULL, NULL, NULL, 'NON', NULL, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (10, 'AUTRE', NULL, NULL, 'uuu', NULL, NULL, NULL, '2023-09-20', '2023-10-20', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '850', 1, NULL, 'GBLO', NULL, NULL, 3, NULL, 1, 1, NULL, NULL, NULL, 'NON', NULL, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (13, 'EXPORTATION', NULL, NULL, 'ujyy', NULL, NULL, NULL, '2023-09-25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '520', 1, NULL, 'GBLO', NULL, NULL, 3, NULL, 1, 1, NULL, NULL, NULL, 'NON', NULL, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (14, 'IMPORTATION', '1/23', NULL, 'oiii', NULL, NULL, NULL, '2023-09-26', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', 'VALIDER', NULL, NULL, '520', 1, NULL, 'GBLO', NULL, NULL, 2, NULL, 1, 1, NULL, NULL, 1, 'NON', 5, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (15, 'IMPORTATION', '2/23', NULL, 'poll', NULL, NULL, NULL, '2023-09-26', '2023-10-26', '2023-09-26 10:32:02', '2023-09-26 10:32:14', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '120', 1, NULL, 'GBLO', 'GBLO', 'GBLO', 6, NULL, 2, 1, NULL, NULL, 1, 'NON', 5, 'OUI', NULL);
INSERT INTO `cites_permis` VALUES (17, 'IMPORTATION', '5/23', 'Reprise de quota/ Permis N: 2/23', NULL, NULL, NULL, NULL, '2023-09-27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DEMANDE_REPRISE', NULL, NULL, '120', 1, NULL, 'GBLO', NULL, NULL, 6, NULL, 2, NULL, NULL, NULL, 1, 'OUI', 5, 'NON', 15);
INSERT INTO `cites_permis` VALUES (18, 'IMPORTATION', '6/23', 'Reprise de quota/ Permis N: 2/23', NULL, NULL, NULL, NULL, '2023-09-27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DEMANDE_REPRISE', NULL, NULL, '120', 1, NULL, 'GBLO', NULL, NULL, 6, NULL, 2, NULL, NULL, NULL, 1, 'NON', 5, 'NON', 15);
INSERT INTO `cites_permis` VALUES (19, 'EXPORTATION', '7/23', NULL, 'pokjj', NULL, NULL, NULL, '2023-09-28', '2024-03-31', '2023-10-03 13:36:36', '2023-10-03 13:37:15', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '710', 1, NULL, 'GBLO', 'GBLO', 'GBLO', 2, NULL, 6, 2, NULL, NULL, 1, 'NON', 5, 'OUI', NULL);
INSERT INTO `cites_permis` VALUES (20, 'EXPORTATION', NULL, NULL, 'iiiii', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '7562', 1, NULL, NULL, NULL, NULL, 3, NULL, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `cites_permis` VALUES (21, 'EXPORTATION', '8/23', NULL, 'Je suis ok', NULL, NULL, NULL, '2023-09-28', '2024-04-10', '2023-10-13 14:22:40', '2023-10-13 14:22:46', '2023-10-10 13:10:57', NULL, NULL, NULL, 'Tue Oct 10 13:10:56 UTC 2023: Retour visa [null]', 'VALIDER', NULL, NULL, '6520', 1, NULL, 'GBLO', 'DJAF', 'DJAF', 2, NULL, 1, 1, NULL, NULL, 1, 'NON', 5, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (22, 'EXPORTATION', 'PERM0000000009/23', NULL, 'tgrr', NULL, NULL, NULL, '2023-10-04', '2024-04-10', '2023-10-13 14:22:31', '2023-10-13 14:22:36', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '69000', 1, NULL, 'GBLO', 'DJAF', 'DJAF', 2, NULL, 1, 1, NULL, NULL, 1, 'NON', 5, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (23, 'EXPORTATION', 'PE/00011/23', NULL, '', NULL, NULL, NULL, '2023-10-10', '2024-04-07', '2023-10-10 13:09:34', '2023-10-10 13:16:46', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '65000', 2, NULL, 'GBLO', 'GBLO', 'GBLO', 3, NULL, 2, 2, NULL, NULL, 1, 'NON', 5, 'OUI', NULL);
INSERT INTO `cites_permis` VALUES (24, 'EXPORTATION', '12/23', 'Changement dadresse ou destination/ Permis N: PE/00011/23', NULL, NULL, NULL, NULL, '2023-10-10', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DEMANDE_REPRISE', NULL, NULL, '65000', 2, NULL, 'GBLO', NULL, NULL, 3, NULL, 2, NULL, NULL, NULL, 1, 'NON', 5, 'NON', 23);
INSERT INTO `cites_permis` VALUES (25, 'EXPORTATION', '14/23/TG', 'Reprise de quota/ Permis N: 7/23', NULL, NULL, NULL, NULL, '2023-10-13', '2024-04-10', '2023-10-13 11:39:19', '2023-10-13 14:22:05', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '710', 1, NULL, 'GBLO', 'MAWO', 'DJAF', 2, NULL, 6, NULL, NULL, NULL, 1, 'NON', 5, 'NON', 19);
INSERT INTO `cites_permis` VALUES (26, 'EXPORTATION', 'PE/00015/23/TG', NULL, NULL, NULL, NULL, NULL, '2023-10-13', '2024-04-10', '2023-10-13 05:43:49', '2023-10-13 05:43:53', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '65001', 2, NULL, 'GBLO', 'GBLO', 'GBLO', 9, NULL, 8, 1, NULL, NULL, 1, 'NON', 5, 'OUI', NULL);
INSERT INTO `cites_permis` VALUES (27, 'EXPORTATION', '17/23/TG', 'Reprise de quota/ Permis N: PE/00015/23/TG', NULL, NULL, NULL, NULL, '2023-10-13', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DEMANDE_REPRISE', NULL, NULL, '65001', 2, NULL, 'GBLO', NULL, NULL, 9, NULL, 8, NULL, NULL, NULL, 1, 'NON', 5, 'NON', 26);
INSERT INTO `cites_permis` VALUES (28, 'EXPORTATION', 'PE/00018/23/TG', NULL, NULL, NULL, NULL, NULL, '2023-10-13', '2024-04-10', '2023-10-13 11:34:51', '2023-10-13 11:35:01', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '70000', 1, NULL, 'FORMATION', 'FORMATION', 'FORMATION', 8, NULL, 2, 1, NULL, NULL, 1, 'NON', 5, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (29, 'EXPORTATION', 'PE/00019/23/TG', NULL, NULL, NULL, NULL, NULL, '2023-10-13', '2024-04-10', '2023-10-13 11:51:16', '2023-10-13 11:53:13', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, NULL, 1, NULL, 'MAWO', 'DJAF', 'DJAF', 1, NULL, 2, 1, NULL, NULL, 1, 'NON', 5, 'OUI', NULL);
INSERT INTO `cites_permis` VALUES (30, 'EXPORTATION', 'PE/00020/23/TG', NULL, NULL, NULL, NULL, NULL, '2023-10-13', '2024-04-10', '2023-10-13 11:57:55', '2023-10-13 14:21:30', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, NULL, 1, NULL, 'BAKA', 'MAWO', 'DJAF', 7, NULL, 6, 9, NULL, NULL, 1, 'NON', 5, 'NON', NULL);
INSERT INTO `cites_permis` VALUES (31, 'EXPORTATION', 'PE/00021/23/TG', NULL, NULL, NULL, NULL, NULL, '2023-10-13', '2024-04-10', '2023-10-13 14:21:44', '2023-10-13 14:21:56', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, NULL, 1, NULL, 'BAKA', 'DJAF', 'DJAF', 7, NULL, 3, 9, NULL, NULL, 1, 'NON', 5, 'OUI', NULL);
INSERT INTO `cites_permis` VALUES (32, 'EXPORTATION', 'PE/00022/23/TG', 'Reprise de quota/ Permis N: PE/00019/23/TG', NULL, NULL, NULL, NULL, '2023-10-13', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DEMANDE_REPRISE', NULL, NULL, NULL, 1, NULL, 'FORMATION', NULL, NULL, 1, NULL, 2, NULL, NULL, NULL, 1, 'NON', 5, 'NON', 29);
INSERT INTO `cites_permis` VALUES (33, 'EXPORTATION', 'PE/00023/23/TG', 'Reprise de quota/ Permis N: PE/00019/23/TG', NULL, NULL, NULL, NULL, '2023-10-13', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DEMANDE_REPRISE', NULL, NULL, NULL, 1, NULL, 'MAWO', NULL, NULL, 1, NULL, 2, NULL, NULL, NULL, 1, 'NON', 5, 'NON', 29);
INSERT INTO `cites_permis` VALUES (34, 'EXPORTATION', 'PE/00024/23/TG', 'Reprise de quota/ Permis N: PE/00021/23/TG', NULL, NULL, NULL, NULL, '2023-10-13', NULL, '2023-10-13 14:33:08', NULL, NULL, NULL, NULL, NULL, NULL, 'VISA', NULL, NULL, NULL, 1, NULL, 'DJAF', 'DJAF', NULL, 7, NULL, 3, NULL, NULL, NULL, 1, 'NON', 5, 'NON', 31);
INSERT INTO `cites_permis` VALUES (35, 'EXPORTATION', 'PE/00025/23/TG', NULL, NULL, NULL, NULL, NULL, '2023-10-20', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'DEMANDE', NULL, NULL, '85000', 1, NULL, 'FORMATION', NULL, NULL, 9, NULL, 44, 1, NULL, NULL, 1, 'NON', NULL, 'NON', NULL);

-- ----------------------------
-- Table structure for cites_permisannexes
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisannexes`;
CREATE TABLE `cites_permisannexes`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_cites_permisannexes_idpermisEspece`(`idpermisEspece`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisannexes
-- ----------------------------
INSERT INTO `cites_permisannexes` VALUES (1, 'GIRAF_ANNEXEI', 'ANNEXE I', 1);
INSERT INTO `cites_permisannexes` VALUES (2, 'LION_ANNEXEI', 'ANNEXE I', 3);
INSERT INTO `cites_permisannexes` VALUES (3, 'GIRAF_ANNEXEII', 'ANNEXE II', 1);
INSERT INTO `cites_permisannexes` VALUES (4, 'C2', 'ANNEXE I', 4);
INSERT INTO `cites_permisannexes` VALUES (5, 'CH_ANNEXEI', 'ANNEXE I', 5);
INSERT INTO `cites_permisannexes` VALUES (6, 'CERF_ANNEXEII', 'ANNEXE II', 6);
INSERT INTO `cites_permisannexes` VALUES (7, 'CP_ANNEXEI', 'ANNEXE I', 7);
INSERT INTO `cites_permisannexes` VALUES (8, 'QS_ANNEXEII', 'ANNEXE II', 8);
INSERT INTO `cites_permisannexes` VALUES (9, 'BAB_ANNEXEI', 'ANNEXE I', 9);
INSERT INTO `cites_permisannexes` VALUES (10, 'BAB_ANNEXEII', 'ANNEXE II', 9);

-- ----------------------------
-- Table structure for cites_permisbuttransaction
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisbuttransaction`;
CREATE TABLE `cites_permisbuttransaction`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisbuttransaction
-- ----------------------------
INSERT INTO `cites_permisbuttransaction` VALUES (1, 'T', 'Transaction commerciale', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (2, 'Z', 'Parc zoologique', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (3, 'G', 'Jardin botanique', 'TRANSACTION');

-- ----------------------------
-- Table structure for cites_permisclasse
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisclasse`;
CREATE TABLE `cites_permisclasse`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 9 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisclasse
-- ----------------------------
INSERT INTO `cites_permisclasse` VALUES (1, 'Camelidae', 'Camelidae');
INSERT INTO `cites_permisclasse` VALUES (2, 'Bovidae', 'Bovidae');
INSERT INTO `cites_permisclasse` VALUES (3, 'Cervidae', 'Cervidae');
INSERT INTO `cites_permisclasse` VALUES (4, 'Suidae', 'Suidae');
INSERT INTO `cites_permisclasse` VALUES (5, 'RP', 'Reptile');
INSERT INTO `cites_permisclasse` VALUES (6, 'OI', 'Oiseaux');
INSERT INTO `cites_permisclasse` VALUES (7, 'insecte', 'insecte');
INSERT INTO `cites_permisclasse` VALUES (8, 'MA', 'Mammifère');

-- ----------------------------
-- Table structure for cites_permisdetail
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisdetail`;
CREATE TABLE `cites_permisdetail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateCertificadetails` date DEFAULT NULL,
  `datePermisdetails` date DEFAULT NULL,
  `dateacquiqition` date DEFAULT NULL,
  `dateApprobationCertificadetails` datetime(0) DEFAULT NULL,
  `description` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etsacquisition` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numeroCertificat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numPermis` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `qtexporte` int(11) DEFAULT NULL,
  `qtequota` int(11) DEFAULT NULL,
  `qtexporteapprobation` int(11) DEFAULT NULL,
  `qtexportetotal` int(11) DEFAULT NULL,
  `suppr` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idAnnexes` int(11) NOT NULL,
  `idEspece` int(11) DEFAULT NULL,
  `idPaysOrigine` int(11) DEFAULT NULL,
  `idPaysProvenance` int(11) DEFAULT NULL,
  `idPermis` int(11) DEFAULT NULL,
  `idSource` int(11) DEFAULT NULL,
  `idTypedescription` int(11) DEFAULT NULL,
  `idpermisEspeceQuota` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_cites_permisdetai_idEspece`(`idEspece`) USING BTREE,
  INDEX `FK_cites_permisdetai_idPaysProvenance`(`idPaysProvenance`) USING BTREE,
  INDEX `FK_cites_permisdetai_idPermis`(`idPermis`) USING BTREE,
  INDEX `FK_cites_permisdetai_idAnnexes`(`idAnnexes`) USING BTREE,
  INDEX `FK_cites_permisdetai_idPaysOrigine`(`idPaysOrigine`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 48 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisdetail
-- ----------------------------
INSERT INTO `cites_permisdetail` VALUES (1, NULL, '2023-09-07', '2023-09-06', '2023-09-02', '2023-09-01 00:00:00', '', '1', NULL, NULL, 1, NULL, 1, 1, 'NON', 2, 3, 1, 1, 4, 1, 3, NULL);
INSERT INTO `cites_permisdetail` VALUES (2, NULL, '2023-09-07', '2023-09-06', '2023-09-01', '2023-09-01 00:00:00', 'oooo', '1', NULL, NULL, 5, NULL, 2, 0, 'NON', 3, 1, 1, 1, 4, 1, 2, NULL);
INSERT INTO `cites_permisdetail` VALUES (3, NULL, NULL, NULL, NULL, NULL, 'tggdd', '', NULL, NULL, 1, NULL, 0, 1, 'NON', 1, 1, 1, 1, 7, 1, 2, NULL);
INSERT INTO `cites_permisdetail` VALUES (4, NULL, '2023-09-19', '2023-09-12', '2023-09-19', NULL, '', 'yyy', NULL, NULL, 4, NULL, 0, 7, 'NON', 2, 3, 1, 1, 7, 1, 2, NULL);
INSERT INTO `cites_permisdetail` VALUES (5, NULL, '2023-09-18', '2023-09-19', NULL, NULL, 'ttgg', '', NULL, NULL, 4, NULL, 0, 4, 'NON', 4, 4, 1, 1, 7, 1, 3, NULL);
INSERT INTO `cites_permisdetail` VALUES (6, NULL, NULL, NULL, NULL, NULL, 'tgfcc', '', NULL, NULL, 1, NULL, 0, 1, 'NON', 1, 1, 1, 1, 8, 1, 3, NULL);
INSERT INTO `cites_permisdetail` VALUES (7, NULL, '2023-09-12', '2023-09-07', '2023-09-08', NULL, '', 'oooo', NULL, NULL, 3, NULL, 0, 555, 'NON', 4, 4, 1, 1, 8, 1, 1, NULL);
INSERT INTO `cites_permisdetail` VALUES (8, NULL, '2023-09-01', '2023-09-01', '2023-09-07', NULL, '', '55555', NULL, NULL, 11, NULL, 0, 25, 'NON', 1, 1, 1, 1, 9, 2, 1, NULL);
INSERT INTO `cites_permisdetail` VALUES (9, NULL, '2023-09-01', '2023-09-01', '2023-09-01', NULL, 'rrr', '444', NULL, NULL, 2, NULL, 0, 20, 'NON', 2, 3, 1, 1, 9, 1, 2, NULL);
INSERT INTO `cites_permisdetail` VALUES (10, NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, 1, NULL, 0, 11, 'NON', 1, 1, 1, NULL, 10, 1, 2, NULL);
INSERT INTO `cites_permisdetail` VALUES (11, NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, 50, 200, 0, 50, 'NON', 1, 1, NULL, NULL, 13, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (12, NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, 4, 520, 0, 4, 'NON', 2, 3, NULL, NULL, 13, 1, 1, 3);
INSERT INTO `cites_permisdetail` VALUES (13, NULL, NULL, NULL, NULL, NULL, '', 'KAKO', NULL, NULL, 6, 200, 0, 56, 'NON', 1, 1, NULL, NULL, 14, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (14, NULL, NULL, NULL, NULL, NULL, 'Ceinture', '', NULL, NULL, 3, 520, 0, 7, 'NON', 2, 3, 1, NULL, 14, 1, 2, 3);
INSERT INTO `cites_permisdetail` VALUES (15, NULL, NULL, '2023-09-15', '2023-09-26', NULL, 'poo', 'oop', NULL, NULL, 3, 520, 0, 10, 'NON', 2, 3, 1, NULL, 15, 1, 2, 3);
INSERT INTO `cites_permisdetail` VALUES (19, NULL, NULL, '2023-09-15', '2023-09-26', NULL, 'poo', 'oop', NULL, NULL, 2, 520, 0, 10, 'NON', 2, 3, 1, NULL, 18, 1, 2, 3);
INSERT INTO `cites_permisdetail` VALUES (18, NULL, NULL, '2023-09-15', '2023-09-26', NULL, 'poo', 'oop', NULL, NULL, 2, 520, 0, 10, 'OUI', 2, 3, 1, NULL, 18, 1, 2, 3);
INSERT INTO `cites_permisdetail` VALUES (20, NULL, NULL, '2023-09-07', '2023-09-27', NULL, 'Tête', 'KOKO', NULL, NULL, 3, 200, 0, 59, 'NON', 1, 1, 1, NULL, 19, 1, 2, 1);
INSERT INTO `cites_permisdetail` VALUES (21, NULL, NULL, '2023-09-27', '2023-09-28', NULL, '', 'yhu', NULL, NULL, 3, 520, 0, 13, 'NON', 2, 3, 1, NULL, 19, 1, 1, 3);
INSERT INTO `cites_permisdetail` VALUES (22, NULL, NULL, '2023-09-08', '2023-09-20', NULL, '', 'oii', NULL, NULL, NULL, 0, 0, 0, 'NON', 1, 1, 2, NULL, 20, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (23, NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, 5, 200, 0, 61, 'OUI', 1, 1, NULL, NULL, 21, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (24, NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, 200, 0, 61, 'NON', 1, 1, NULL, NULL, 21, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (25, NULL, NULL, '2023-09-27', '2023-09-27', NULL, 'Sac', 'HU', NULL, NULL, NULL, 0, 0, 0, 'NON', 2, 3, 1, NULL, 21, 1, 2, 3);
INSERT INTO `cites_permisdetail` VALUES (26, NULL, NULL, '2023-10-04', '2023-10-04', NULL, 'Tête', 'KOKO', NULL, NULL, 6, 520, 0, 19, 'NON', 2, 3, 1, NULL, 22, 1, 2, 3);
INSERT INTO `cites_permisdetail` VALUES (27, NULL, NULL, '2023-10-09', '2023-10-09', NULL, 'tete', 'PAJAR', NULL, NULL, 63, 1580, 0, 63, 'NON', 4, 4, 1, NULL, 23, 1, 2, 2);
INSERT INTO `cites_permisdetail` VALUES (28, NULL, NULL, '2023-10-04', '2023-10-09', NULL, '', 'PAJAR', NULL, NULL, 3, 200, 0, 64, 'NON', 1, 1, 2, NULL, 23, 2, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (29, NULL, NULL, '2023-10-04', '2023-10-09', NULL, '', 'PAJAR', NULL, NULL, 1, 200, 0, 64, 'NON', 1, 1, 2, NULL, 24, 2, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (30, NULL, NULL, '2023-10-09', '2023-10-09', NULL, 'tete', 'PAJAR', NULL, NULL, 12, 1580, 0, 63, 'NON', 4, 4, 1, NULL, 24, 1, 2, 2);
INSERT INTO `cites_permisdetail` VALUES (31, NULL, NULL, '2023-10-11', '2023-10-13', NULL, '', 'PAJAR', NULL, NULL, 1500, 6500, 0, 1500, 'NON', 9, 9, 240, NULL, 26, 1, 1, 8);
INSERT INTO `cites_permisdetail` VALUES (32, NULL, NULL, '2023-10-19', '2023-10-12', NULL, '', 'MOMO', NULL, NULL, 12, 1580, 0, 12, 'NON', 4, 4, 88, NULL, 26, 2, 1, 2);
INSERT INTO `cites_permisdetail` VALUES (33, NULL, '2023-10-12', '2023-10-12', '2023-10-12', NULL, '', 'Établissement', NULL, '10000', 10, 200, 0, 74, 'NON', 1, 1, 240, 240, 28, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (34, NULL, '2023-10-12', '2023-10-12', '2023-10-12', NULL, '', 'Établissement', NULL, '20', 52, 2000, 0, 52, 'NON', 6, 6, 240, 240, 28, 1, 1, 5);
INSERT INTO `cites_permisdetail` VALUES (35, NULL, '2023-10-31', '2023-10-25', '2023-10-31', NULL, '', '', NULL, '11', 33, 2000, 0, 85, 'NON', 6, 6, 9, 9, 29, 1, 2, 5);
INSERT INTO `cites_permisdetail` VALUES (36, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 25, 200, 0, 99, 'NON', 1, 1, NULL, NULL, 30, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (37, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 1000, 2000, 0, 1085, 'NON', 6, 6, NULL, NULL, 30, 1, 1, 5);
INSERT INTO `cites_permisdetail` VALUES (38, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 2000, 5000, 0, 2000, 'NON', 5, 5, NULL, NULL, 30, 1, 1, 4);
INSERT INTO `cites_permisdetail` VALUES (39, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 25, 200, 0, 124, 'NON', 1, 1, NULL, NULL, 31, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (40, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 10, 2000, 0, 1095, 'NON', 6, 6, NULL, NULL, 31, 1, 1, 5);
INSERT INTO `cites_permisdetail` VALUES (41, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 5, 5000, 0, 2005, 'NON', 5, 5, NULL, NULL, 31, 1, 1, 4);
INSERT INTO `cites_permisdetail` VALUES (42, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 5, 200, 0, 124, 'OUI', 1, 1, NULL, NULL, 34, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (43, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 12, 200, 0, 124, 'NON', 1, 1, NULL, NULL, 34, 1, 1, 1);
INSERT INTO `cites_permisdetail` VALUES (44, NULL, NULL, NULL, NULL, NULL, '', '', NULL, '', 3, 2000, 0, 1095, 'NON', 6, 6, NULL, NULL, 34, 1, 1, 5);
INSERT INTO `cites_permisdetail` VALUES (45, NULL, NULL, '2023-10-25', '2023-10-31', NULL, '', '', NULL, '11', 7, 2000, 0, 85, 'NON', 6, 6, 9, 9, 33, 1, 2, 5);
INSERT INTO `cites_permisdetail` VALUES (46, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, '', 5, 520, 0, 24, 'NON', 2, 3, NULL, NULL, 35, 1, 1, 3);
INSERT INTO `cites_permisdetail` VALUES (47, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, '', 7, 200, 0, 131, 'NON', 1, 1, NULL, NULL, 35, 1, 1, 1);

-- ----------------------------
-- Table structure for cites_permisefermeagrement
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisefermeagrement`;
CREATE TABLE `cites_permisefermeagrement`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `quotaImportation` int(11) DEFAULT NULL,
  `quotaImportationutilise` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_cites_permisefermeagrement_idCitesSession`(`idCitesSession`) USING BTREE,
  INDEX `FK_cites_permisefermeagrement_idpermisEspece`(`idpermisEspece`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Table structure for cites_permisespece
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisespece`;
CREATE TABLE `cites_permisespece`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nomscientifique` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nomvulgaire` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `quota` int(11) DEFAULT NULL,
  `quotautilise` int(11) DEFAULT NULL,
  `animal` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idpermisClasse` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_cites_permisespece_idpermisEspece`(`idpermisEspece`) USING BTREE,
  INDEX `FK_cites_permisespece_idpermisClasse`(`idpermisClasse`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 12 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisespece
-- ----------------------------
INSERT INTO `cites_permisespece` VALUES (1, 'Giraffiidae', 'Giraffes', 'Giraffiidae', NULL, NULL, 'Animal', 1, NULL);
INSERT INTO `cites_permisespece` VALUES (3, 'Antilocapres', 'Antilocapres', 'Antilocapres', NULL, NULL, 'Animal', 2, NULL);
INSERT INTO `cites_permisespece` VALUES (4, 'Bovidae', 'Bovidae', 'Bovidae', NULL, NULL, 'Animal', 2, NULL);
INSERT INTO `cites_permisespece` VALUES (5, 'Chameaux', 'Chameaux', 'Chameaux', NULL, NULL, 'Animal', 1, NULL);
INSERT INTO `cites_permisespece` VALUES (6, 'Cerfs', 'Cerfs', 'Cerfs', NULL, NULL, 'Animal', 3, NULL);
INSERT INTO `cites_permisespece` VALUES (7, 'guémaux', 'guémaux', 'guémaux', NULL, NULL, 'Animal', 3, NULL);
INSERT INTO `cites_permisespece` VALUES (8, 'muntjacs', 'muntjacs', 'muntjacs', NULL, NULL, 'Animal', 3, NULL);
INSERT INTO `cites_permisespece` VALUES (9, 'Babiroussas', 'Babiroussas', 'Babiroussas', NULL, NULL, 'Animal', 4, NULL);
INSERT INTO `cites_permisespece` VALUES (10, 'VE', 'varanus exanthematique', 'Varan', NULL, NULL, 'Animal', 1, NULL);
INSERT INTO `cites_permisespece` VALUES (11, 'scorpion', 'pandinus imperator', 'scorpion', NULL, NULL, 'Animal', 1, NULL);

-- ----------------------------
-- Table structure for cites_permisespecequota
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisespecequota`;
CREATE TABLE `cites_permisespecequota`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `quotaImportationutilise` int(11) DEFAULT NULL,
  `quotaImportation` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of cites_permisespecequota
-- ----------------------------
INSERT INTO `cites_permisespecequota` VALUES (1, 131, 200, 1, 1);
INSERT INTO `cites_permisespecequota` VALUES (2, 12, 1580, 4, 1);
INSERT INTO `cites_permisespecequota` VALUES (3, 24, 520, 3, 1);
INSERT INTO `cites_permisespecequota` VALUES (4, 2005, 5000, 5, 1);
INSERT INTO `cites_permisespecequota` VALUES (5, 1095, 2000, 6, 1);
INSERT INTO `cites_permisespecequota` VALUES (6, 0, 3500, 7, 1);
INSERT INTO `cites_permisespecequota` VALUES (7, 0, 1500, 8, 1);
INSERT INTO `cites_permisespecequota` VALUES (8, 1500, 6500, 9, 1);
INSERT INTO `cites_permisespecequota` VALUES (9, 0, 15000, 10, 1);
INSERT INTO `cites_permisespecequota` VALUES (10, 0, 3600, 11, 1);

-- ----------------------------
-- Table structure for cites_permisnaturespecimens
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisnaturespecimens`;
CREATE TABLE `cites_permisnaturespecimens`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisnaturespecimens
-- ----------------------------
INSERT INTO `cites_permisnaturespecimens` VALUES (1, 'N1', 'Nature 1');
INSERT INTO `cites_permisnaturespecimens` VALUES (2, 'N2', 'Nature 2');

-- ----------------------------
-- Table structure for cites_permisorganegestion
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisorganegestion`;
CREATE TABLE `cites_permisorganegestion`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisorganegestion
-- ----------------------------
INSERT INTO `cites_permisorganegestion` VALUES (1, 'ORG_G', 'ORGANE DE GESTION');
INSERT INTO `cites_permisorganegestion` VALUES (2, 'ORG_SCI', 'ORGANE SCIENTIFIQUE');

-- ----------------------------
-- Table structure for cites_permissource
-- ----------------------------
DROP TABLE IF EXISTS `cites_permissource`;
CREATE TABLE `cites_permissource`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `actifAAL` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permissource
-- ----------------------------
INSERT INTO `cites_permissource` VALUES (1, 'NON', 'S1', 'W');
INSERT INTO `cites_permissource` VALUES (2, 'NON', 'X', 'Spécimens pris dans');

-- ----------------------------
-- Table structure for cites_permistypedescription
-- ----------------------------
DROP TABLE IF EXISTS `cites_permistypedescription`;
CREATE TABLE `cites_permistypedescription`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `actifDescription` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permistypedescription
-- ----------------------------
INSERT INTO `cites_permistypedescription` VALUES (1, 'NON', 'Vivant', 'Vivant');
INSERT INTO `cites_permistypedescription` VALUES (2, 'OUI', 'Partie', 'Partie');
INSERT INTO `cites_permistypedescription` VALUES (3, 'OUI', 'Produit', 'Produit');
INSERT INTO `cites_permistypedescription` VALUES (4, 'OUI', 'mort', 'Mort');

-- ----------------------------
-- Table structure for cites_permistypespecimen
-- ----------------------------
DROP TABLE IF EXISTS `cites_permistypespecimen`;
CREATE TABLE `cites_permistypespecimen`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permistypespecimen
-- ----------------------------
INSERT INTO `cites_permistypespecimen` VALUES (1, 'SPT1', 'TYPE SPECIMEN RARE');
INSERT INTO `cites_permistypespecimen` VALUES (2, 'I', 'Specimens confisques ou saisis');

-- ----------------------------
-- Table structure for cites_permistypetransaction
-- ----------------------------
DROP TABLE IF EXISTS `cites_permistypetransaction`;
CREATE TABLE `cites_permistypetransaction`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permistypetransaction
-- ----------------------------
INSERT INTO `cites_permistypetransaction` VALUES (1, 'EXPORTATION', 'EXPORTATION');
INSERT INTO `cites_permistypetransaction` VALUES (2, 'REEXPORTATION', 'REEXPORTATION');

-- ----------------------------
-- Table structure for cites_personne_pm
-- ----------------------------
DROP TABLE IF EXISTS `cites_personne_pm`;
CREATE TABLE `cites_personne_pm`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `raisonsocial` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `bp` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nom` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `prenom` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numeropiece` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `adresse` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `tel` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idtypepiece` int(11) DEFAULT NULL,
  `nationalite` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `ferme` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `actif` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `fk_typepiece_personne_pm`(`idtypepiece`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 45 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_personne_pm
-- ----------------------------
INSERT INTO `cites_personne_pm` VALUES (1, NULL, NULL, 'Kosssi', 'ODJE', '785-965', 'xxx', 'yy', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (2, NULL, NULL, 'ANANI', 'DE LOME', '968-5420-9655', 'xx', 'yyyy', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (3, NULL, NULL, 'Maxime', 'Del', '852-741-963', 'xxxx', 'yyy', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (6, NULL, NULL, 'ZINOWO', 'Elom', '96854-99854-220', 'LOme', '63 85 74 52', 2, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (7, NULL, NULL, 'FERME KODJO', 'pl', '652', 'LOME', '6852', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (8, 'PAJAR', NULL, 'PAJAR', 'PAJAR', '6320-8520-8500', 'Lome', '9650', 1, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (9, 'MARE', NULL, 'MARE', 'MARE', '9652', 'LOME', '96855', 1, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (10, 'TOGANIM', NULL, 'TOGANIM', 'TOGANIM', '63000', 'LOME', '85220', 1, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (11, 'PAJRS', NULL, 'PAJRS', 'ODJE', '785-965', 'xxx', 'yy', 1, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (41, 'CALIFORNIA ZOOLOGICAL SUPPLY', '1615 EAST SAINT GERTRUDE PL SANTA ANA, CA 92705-5311', '', '', '', '', '', 1, 'AF', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (13, NULL, NULL, 'Val', 'VALD', '11111', 'RYG', '2222', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (14, NULL, NULL, 'L\'ADAPTATION', 'Elom', '96854-99854-220', 'LOme', '63 85 74 52', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (15, 'REPTILAND', NULL, 'REPTILAND', 'Elom', '96854-99854-220', 'LOme', '63 85 74 52', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (16, 'FEXASS HERP', NULL, 'FEXASS HERP', 'Elom', '96854-99854-220', 'LOme', '63 85 74 52', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (17, NULL, NULL, 'VFD', 'Dcse', '', 'vffreccc', 'xxxxxx', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (18, 'MARE', NULL, 'MARE', 'Elom', '96854-99854-220', 'LOme', '63 85 74 52', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (19, 'TOGANIM', NULL, 'TOGANIM', 'Elom', '96854-99854-220', 'LOme', '63 85 74 52', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (20, NULL, NULL, 'VFD', 'Dcse', '', 'vffreccc', 'xxxxxx', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (21, NULL, NULL, 'VFD', 'Dcse', '234567/BE', 'vffreccc', 'xxxxxx', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (22, NULL, NULL, 'Valentin ', 'KOSSI', '852-741-963', 'AGBALEPEDO', '90903333', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (23, NULL, NULL, 'KOMI', 'KOFFI', '999-333-333', 'TSEVIE', '78904400', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (24, NULL, NULL, 'VFD', 'Dcse', '234567/BE', 'vffreccc', 'xxxxxx', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (25, NULL, NULL, 'VFD', 'Dcse', '234567/BE', 'vffreccc', 'xxxxxx', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (26, NULL, NULL, 'Valentin ', 'KOSSI', '852-741-963', 'AGBALEPEDO', '90903333', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (27, NULL, NULL, 'Valentin ', 'KOSSI', '852-741-963', 'AGBALEPEDO', '90903333', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (28, NULL, NULL, 'Valentin ', 'KOSSI', '852-741-963', 'AGBALEPEDO', '90903333', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (29, NULL, NULL, 'Valentin ', 'KOSSI', '852-741-963', 'AGBALEPEDO', '90903333', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (30, NULL, NULL, 'Maxime', 'Del', '852-741-963', 'xxxx', 'yyy', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (31, NULL, NULL, 'Valentin ', 'KOSSI', '852-741-963', 'AGBALEPEDO', '90903333', 1, 'TG', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (32, NULL, NULL, 'YOUYANG', 'GIBS', '2344', 'Chauffeur', '23456', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (33, NULL, NULL, 'YOUYANG', 'GIBS', '2344', 'Chauffeur', '23456', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (34, NULL, NULL, 'YOUYANG', 'GIBS', '2344', 'Chauffeur', '23456', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (35, NULL, NULL, 'YOUYANG', 'GIBS', '2344', 'Chauffeur', '23456', 1, 'BJ', 'NON', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (43, 'TYLER VANNOSTRAND', '6450 STIRLING ROAD HOLLYWOOD, FL 33024', '', '', '', '', '', NULL, 'US', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (42, 'LOLO', '', '', '', '', '', 'BP: 2085', 1, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (44, 'ANY', 'PPPP', '', '', '', '', '856855', NULL, 'AQ', 'OUI', 'OUI');

-- ----------------------------
-- Table structure for cites_prelevement
-- ----------------------------
DROP TABLE IF EXISTS `cites_prelevement`;
CREATE TABLE `cites_prelevement`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `dateenregistre` datetime(0) DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `dateval` date DEFAULT NULL,
  `datevisa` date DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `suppri` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idButtransaction` int(11) DEFAULT NULL,
  `codeEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployeval` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployevisa` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idPersonnePm` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_cites_prelevement_idPersonnePm`(`idPersonnePm`) USING BTREE,
  INDEX `FK_cites_prelevement_codeEmployevisa`(`codeEmployevisa`) USING BTREE,
  INDEX `FK_cites_prelevement_idCitesSession`(`idCitesSession`) USING BTREE,
  INDEX `FK_cites_prelevement_codeEmployeval`(`codeEmployeval`) USING BTREE,
  INDEX `FK_cites_prelevement_idCitesParametre`(`idCitesParametre`) USING BTREE,
  INDEX `FK_cites_prelevement_idButtransaction`(`idButtransaction`) USING BTREE,
  INDEX `FK_cites_prelevement_codeEmploye`(`codeEmploye`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_prelevement
-- ----------------------------
INSERT INTO `cites_prelevement` VALUES (1, 'AGR/00001/23', NULL, '2023-10-09 18:04:01', '2023-10-24', '2023-10-09', '2023-10-09', 'VALIDER', 'NON', NULL, 'GBLO', 'GBLO', 'GBLO', 4, 1, 1);

-- ----------------------------
-- Table structure for cites_prelevementdetail
-- ----------------------------
DROP TABLE IF EXISTS `cites_prelevementdetail`;
CREATE TABLE `cites_prelevementdetail`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `suppr` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `sexe` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `lieu` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `datedebut` date DEFAULT NULL,
  `datefin` date DEFAULT NULL,
  `qte` int(11) DEFAULT NULL,
  `idNature` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  `idCitesPrelevement` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_prelevementdetail
-- ----------------------------
INSERT INTO `cites_prelevementdetail` VALUES (1, 'NON', 'F', 'LOME', '2023-10-02', '2023-10-13', 3, NULL, 1, 1);
INSERT INTO `cites_prelevementdetail` VALUES (2, 'NON', 'F', 'Kara', '2023-10-09', '2023-10-26', 1, NULL, 4, 1);

-- ----------------------------
-- Table structure for cites_session
-- ----------------------------
DROP TABLE IF EXISTS `cites_session`;
CREATE TABLE `cites_session`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `actif` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `datedebut` date DEFAULT NULL,
  `datefin` date DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nbreJourValidationCertifAnimal` int(11) DEFAULT NULL,
  `nbreJourValidationCertifBois` int(11) DEFAULT NULL,
  `nbreJourValidationPermis` int(11) DEFAULT NULL,
  `timbrecitesdebut` int(11) DEFAULT NULL,
  `timbrecitesfin` int(11) DEFAULT NULL,
  `incrementionPermis` int(11) DEFAULT NULL,
  `incrementionCertifbois` int(11) DEFAULT NULL,
  `incrementionCertifespece` int(11) DEFAULT NULL,
  `incrementionAgrement` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_session
-- ----------------------------
INSERT INTO `cites_session` VALUES (1, 'OUI', '2023-09-01', '2023-09-30', 'Campagne 2022-2023', 180, 180, 180, 65000, 120000, 25, 22, 8, 1);
INSERT INTO `cites_session` VALUES (3, 'NON', '2024-10-31', '2025-10-30', 'Campagne CITES ', 180, 180, 180, 1, 1000, 1, 1, 1, 1);
INSERT INTO `cites_session` VALUES (4, 'NON', '2023-10-31', '2024-10-30', 'CAMPAGNE CITES 2023 2024', 180, 180, 180, 1, 12000, 1, 1, 1, 1);
INSERT INTO `cites_session` VALUES (5, 'NON', '2024-10-31', '2025-10-30', 'Campagne CITES ', 180, 180, 180, 1, 1000, 1, 1, 1, 1);

-- ----------------------------
-- Table structure for cites_typepiece
-- ----------------------------
DROP TABLE IF EXISTS `cites_typepiece`;
CREATE TABLE `cites_typepiece`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_typepiece
-- ----------------------------
INSERT INTO `cites_typepiece` VALUES (1, 'CNI', 'Carte d\'identité Nationale');
INSERT INTO `cites_typepiece` VALUES (2, 'PP', 'Passport');

-- ----------------------------
-- Table structure for param_agence
-- ----------------------------
DROP TABLE IF EXISTS `param_agence`;
CREATE TABLE `param_agence`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeagence` varchar(31) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for param_classe
-- ----------------------------
DROP TABLE IF EXISTS `param_classe`;
CREATE TABLE `param_classe`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeClasse` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `libelleClasse` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_classe
-- ----------------------------
INSERT INTO `param_classe` VALUES (1, 'C1', 'CLASSE 1');
INSERT INTO `param_classe` VALUES (2, 'C2', 'CLASSE 2');
INSERT INTO `param_classe` VALUES (3, 'C3', 'CLASSE3');

-- ----------------------------
-- Table structure for param_classeemploye
-- ----------------------------
DROP TABLE IF EXISTS `param_classeemploye`;
CREATE TABLE `param_classeemploye`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeClasseEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `dateClasseEmploye` date DEFAULT NULL,
  `validClasseEmploye` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeClasse` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_classeemploye
-- ----------------------------
INSERT INTO `param_classeemploye` VALUES (1, 'CO1', '2006-06-07', 'OUI', 'GBLO', 'C1');
INSERT INTO `param_classeemploye` VALUES (2, 'CO2', '2023-08-17', 'OUI', 'KEOU', 'C2');
INSERT INTO `param_classeemploye` VALUES (3, 'CO2', '2023-08-22', 'OUI', 'KALI', 'C2');
INSERT INTO `param_classeemploye` VALUES (4, 'C2_GBLO', '2023-08-23', 'OUI', 'GBLO', 'C2');

-- ----------------------------
-- Table structure for param_departement
-- ----------------------------
DROP TABLE IF EXISTS `param_departement`;
CREATE TABLE `param_departement`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeDepartement` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelleDepartement` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeDirection` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_bilan_departement_codeDirection`(`codeDirection`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_departement
-- ----------------------------
INSERT INTO `param_departement` VALUES (1, 'DSIOSI_ED', 'Etudes et développement', 'DSIOSI');
INSERT INTO `param_departement` VALUES (2, 'DSIOSI_IT', 'Support IT', 'DSIOSI');

-- ----------------------------
-- Table structure for param_diplome
-- ----------------------------
DROP TABLE IF EXISTS `param_diplome`;
CREATE TABLE `param_diplome`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeDiplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `libelleDiplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateDiplome` date DEFAULT NULL,
  `dateDeclarationDiplome` date DEFAULT NULL,
  `etablissementDiplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `specialiteDiplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEvaluation` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeTypediplome` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_diplome
-- ----------------------------
INSERT INTO `param_diplome` VALUES (1, 'M1', 'Master de Université de GABON', '1990-12-01', '2020-05-02', 'IAI GABON', 'Informatique', NULL, 'GBLO', 'MASTER');
INSERT INTO `param_diplome` VALUES (2, 'BAC_KEOU', NULL, NULL, '2023-08-22', NULL, NULL, NULL, 'KEOU', 'BAC');
INSERT INTO `param_diplome` VALUES (3, 'MASTER_DG', NULL, NULL, '2023-08-22', NULL, NULL, NULL, 'DG', 'MASTER');
INSERT INTO `param_diplome` VALUES (4, 'BTS_DG', NULL, NULL, '2023-08-22', NULL, NULL, NULL, 'DG', 'BTS');

-- ----------------------------
-- Table structure for param_direction
-- ----------------------------
DROP TABLE IF EXISTS `param_direction`;
CREATE TABLE `param_direction`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeDirection` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `libelleDirection` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_direction
-- ----------------------------
INSERT INTO `param_direction` VALUES (1, 'DSIOSI', 'Direction Informatique');
INSERT INTO `param_direction` VALUES (2, 'DF', 'Direction Financiere');

-- ----------------------------
-- Table structure for param_employe
-- ----------------------------
DROP TABLE IF EXISTS `param_employe`;
CREATE TABLE `param_employe`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `matriculeEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nomEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `prenomEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `civiliteEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `identifiantEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `motdepasseEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `matrimonialEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `actif` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateNaissanceEmploye` date DEFAULT NULL,
  `dateEmbaucheEmploye` date DEFAULT NULL,
  `nombreconnexion` int(11) DEFAULT NULL,
  `codeGestionnaire` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeClasse` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codePoste` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `IDUSER` int(255) DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `AK_codeEmploye`(`codeEmploye`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 19 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_employe
-- ----------------------------
INSERT INTO `param_employe` VALUES (12, 'MAWO', NULL, 'MAWO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 233);
INSERT INTO `param_employe` VALUES (11, 'ADJE', NULL, 'ADJE', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 232);
INSERT INTO `param_employe` VALUES (10, 'BAKA', NULL, 'BAKA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 237);
INSERT INTO `param_employe` VALUES (4, 'KALI', 'M104', 'KALI', 'KALI', 'Mme', NULL, NULL, 'Marié', 'OUI', '2023-08-01', NULL, 0, NULL, NULL, 'DSCIO_DIR', 2);
INSERT INTO `param_employe` VALUES (5, 'FORMATION', NULL, 'Formation', 'Formation', 'Mr', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1);
INSERT INTO `param_employe` VALUES (9, 'NAPO', NULL, 'NAPO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 236);
INSERT INTO `param_employe` VALUES (8, 'DJAF', NULL, 'DJAF', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 229);
INSERT INTO `param_employe` VALUES (13, 'TOGBO', NULL, 'TOGBO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 234);
INSERT INTO `param_employe` VALUES (14, 'BAWA', NULL, 'BAWA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 235);
INSERT INTO `param_employe` VALUES (15, 'BAKAI', NULL, 'BAKAI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 237);
INSERT INTO `param_employe` VALUES (16, 'JEAN', NULL, 'JEAN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'RIEN', NULL, NULL, 241);

-- ----------------------------
-- Table structure for param_occupation
-- ----------------------------
DROP TABLE IF EXISTS `param_occupation`;
CREATE TABLE `param_occupation`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeOccupation` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `dateOccupation` date DEFAULT NULL,
  `dateEnreg` datetime(0) DEFAULT NULL,
  `autresMissions` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `validOccupation` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codePoste` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeTypeevaluation` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_occupation
-- ----------------------------
INSERT INTO `param_occupation` VALUES (1, 'OC1', '2023-04-20', '2023-04-20 10:24:09', NULL, 'OUI', 'GBLO', 'DSCIO_DIR', 'TE02');
INSERT INTO `param_occupation` VALUES (2, 'OC2', '2023-08-16', '2023-08-17 17:21:51', NULL, 'OUI', 'KEOU', 'DSCIO_DIR', 'TE01');
INSERT INTO `param_occupation` VALUES (3, 'OC3', '2023-08-22', '2023-08-22 15:10:48', NULL, 'OUI', 'KALI', 'DSCIO_DIR', 'TE01');
INSERT INTO `param_occupation` VALUES (4, 'DCCIO_DIR_KALI', NULL, '2023-08-23 10:41:52', NULL, 'OUI', 'KALI', 'DCCIO_DIR', NULL);

-- ----------------------------
-- Table structure for param_parcoursprofessionnel
-- ----------------------------
DROP TABLE IF EXISTS `param_parcoursprofessionnel`;
CREATE TABLE `param_parcoursprofessionnel`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeParcours` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateDebutParcours` datetime(0) DEFAULT NULL,
  `dateDeclarationParcours` datetime(0) DEFAULT NULL,
  `dateFinParcours` datetime(0) DEFAULT NULL,
  `entiteParcours` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `posteParcours` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `FK_param_parcoursprofessionnel_codeEmploye`(`codeEmploye`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for param_poste
-- ----------------------------
DROP TABLE IF EXISTS `param_poste`;
CREATE TABLE `param_poste`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codePoste` varchar(31) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `libellePoste` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `missionPoste` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeDepartement` varchar(31) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeDirection` varchar(31) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_poste
-- ----------------------------
INSERT INTO `param_poste` VALUES (1, 'DSCIO_DIR', 'Directeur', 'Exige beaucoup', 'DSIOSI_ED', 'DSIOSI');
INSERT INTO `param_poste` VALUES (2, 'DCCIO_DIR', 'Chef Département', NULL, 'DSIOSI_ED', 'DSIOSI');

-- ----------------------------
-- Table structure for param_typediplome
-- ----------------------------
DROP TABLE IF EXISTS `param_typediplome`;
CREATE TABLE `param_typediplome`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeTypediplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `libelleTypediplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 8 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of param_typediplome
-- ----------------------------
INSERT INTO `param_typediplome` VALUES (1, 'BAC', 'BAC');
INSERT INTO `param_typediplome` VALUES (2, 'BTS', 'BTS');
INSERT INTO `param_typediplome` VALUES (3, 'LICENCE', 'LICENCE');
INSERT INTO `param_typediplome` VALUES (4, 'MAITRISE', 'MAITRISE');
INSERT INTO `param_typediplome` VALUES (5, 'MASTER', 'MASTER');
INSERT INTO `param_typediplome` VALUES (6, 'DOCTORAT', 'DOCTORAT');
INSERT INTO `param_typediplome` VALUES (7, 'CEPD', 'CEPD');

SET FOREIGN_KEY_CHECKS = 1;
