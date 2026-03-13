/*
 Navicat Premium Data Transfer

 Source Server         : localhost_5.0.41
 Source Server Type    : MySQL
 Source Server Version : 50041
 Source Host           : localhost:3309
 Source Schema         : bia_cites

 Target Server Type    : MySQL
 Target Server Version : 50041
 File Encoding         : 65001

 Date: 08/07/2025 18:41:33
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
  PRIMARY KEY USING BTREE (`menuId`),
  UNIQUE INDEX `code` USING BTREE(`code`)
) ENGINE = MyISAM AUTO_INCREMENT = 10 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_menu
-- ----------------------------
INSERT INTO `admin_menu` VALUES (1, 'param', 'fa fa-file', 'PARAMETRE', 'actif');
INSERT INTO `admin_menu` VALUES (2, 'permis', 'fa fa-file', 'PERMIS', 'actif');
INSERT INTO `admin_menu` VALUES (3, 'certificat', 'fa fa-file', 'CERTIFICAT', 'actif');
INSERT INTO `admin_menu` VALUES (9, 'etats', 'fa fa-file', 'ETATS', 'actif');
INSERT INTO `admin_menu` VALUES (8, 'autres', 'fa fa-file', 'AUTRES', 'actif');
INSERT INTO `admin_menu` VALUES (7, 'ferme', 'fa fa-file', 'FERME', 'actif');

-- ----------------------------
-- Table structure for admin_profil
-- ----------------------------
DROP TABLE IF EXISTS `admin_profil`;
CREATE TABLE `admin_profil`  (
  `profilId` int(11) NOT NULL AUTO_INCREMENT,
  `active` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `profilDesc` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`profilId`)
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_profil
-- ----------------------------
INSERT INTO `admin_profil` VALUES (1, 'actif', 'Permis: tout gérer');
INSERT INTO `admin_profil` VALUES (2, 'actif', 'Certificat: tout gérer');
INSERT INTO `admin_profil` VALUES (3, 'actif', 'Etat: tout gérer');
INSERT INTO `admin_profil` VALUES (4, 'actif', 'Test');
INSERT INTO `admin_profil` VALUES (5, 'actif', 'Administrateur');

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
  PRIMARY KEY USING BTREE (`profilitemid`)
) ENGINE = MyISAM AUTO_INCREMENT = 24 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_profilitem
-- ----------------------------
INSERT INTO `admin_profilitem` VALUES (1, 'actif', NULL, 3, 1);
INSERT INTO `admin_profilitem` VALUES (2, 'actif', NULL, 4, 1);
INSERT INTO `admin_profilitem` VALUES (3, 'actif', NULL, 7, 2);
INSERT INTO `admin_profilitem` VALUES (4, 'actif', NULL, 8, 2);
INSERT INTO `admin_profilitem` VALUES (5, 'actif', NULL, 5, 3);
INSERT INTO `admin_profilitem` VALUES (6, 'actif', NULL, 9, 3);
INSERT INTO `admin_profilitem` VALUES (7, 'actif', NULL, 6, 1);
INSERT INTO `admin_profilitem` VALUES (8, 'actif', NULL, 2, 4);
INSERT INTO `admin_profilitem` VALUES (9, 'actif', NULL, 3, 4);
INSERT INTO `admin_profilitem` VALUES (11, 'actif', NULL, 1, 5);
INSERT INTO `admin_profilitem` VALUES (12, 'actif', NULL, 2, 5);
INSERT INTO `admin_profilitem` VALUES (13, 'actif', NULL, 3, 5);
INSERT INTO `admin_profilitem` VALUES (14, 'actif', NULL, 4, 5);
INSERT INTO `admin_profilitem` VALUES (15, 'actif', NULL, 5, 5);
INSERT INTO `admin_profilitem` VALUES (16, 'actif', NULL, 6, 5);
INSERT INTO `admin_profilitem` VALUES (17, 'actif', NULL, 7, 5);
INSERT INTO `admin_profilitem` VALUES (18, 'actif', NULL, 8, 5);
INSERT INTO `admin_profilitem` VALUES (19, 'actif', NULL, 9, 5);
INSERT INTO `admin_profilitem` VALUES (20, 'actif', NULL, 10, 5);
INSERT INTO `admin_profilitem` VALUES (21, 'actif', NULL, 11, 5);
INSERT INTO `admin_profilitem` VALUES (22, 'actif', NULL, 12, 5);
INSERT INTO `admin_profilitem` VALUES (23, 'actif', NULL, 13, 5);

-- ----------------------------
-- Table structure for admin_sousmenu
-- ----------------------------
DROP TABLE IF EXISTS `admin_sousmenu`;
CREATE TABLE `admin_sousmenu`  (
  `menuItemId` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateCreation` datetime DEFAULT NULL,
  `menuItemDesc` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `url` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `active` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numOrdre` int(11) DEFAULT NULL,
  `menuId` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`menuItemId`),
  UNIQUE INDEX `code` USING BTREE(`code`)
) ENGINE = MyISAM AUTO_INCREMENT = 16 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_sousmenu
-- ----------------------------
INSERT INTO `admin_sousmenu` VALUES (1, 'param_profil', '2023-09-29 18:47:08', 'Profil', NULL, 'actif', 1, 1);
INSERT INTO `admin_sousmenu` VALUES (2, 'param_user', '2023-09-29 18:47:08', 'Utilisateur', NULL, 'actif', 2, 1);
INSERT INTO `admin_sousmenu` VALUES (3, 'permis_dem', '2023-09-29 18:47:08', 'Permis: Enregistrer', NULL, 'actif', 1, 2);
INSERT INTO `admin_sousmenu` VALUES (4, 'permis_val', '2023-09-29 18:47:08', 'Permis: Valider', NULL, 'actif', 2, 2);
INSERT INTO `admin_sousmenu` VALUES (5, 'permis_impr', '2023-09-29 18:47:08', 'Permis: Imprimer', NULL, 'actif', 2, 9);
INSERT INTO `admin_sousmenu` VALUES (6, 'permis_reprise', '2023-09-29 18:47:08', 'Permis: Reprise', NULL, 'actif', 3, 2);
INSERT INTO `admin_sousmenu` VALUES (7, 'certificat_dem', '2023-09-29 18:47:08', 'Certificat: Enregistrer', NULL, 'actif', 1, 3);
INSERT INTO `admin_sousmenu` VALUES (8, 'certificat_val', '2023-09-29 18:47:08', 'Certificat: Valider', NULL, 'actif', 2, 3);
INSERT INTO `admin_sousmenu` VALUES (9, 'certificat_impr', '2023-09-29 18:47:08', 'Certificat: Imprimer', NULL, 'actif', 1, 9);
INSERT INTO `admin_sousmenu` VALUES (10, 'ferm_dem', '2023-09-29 18:47:08', 'Ferme: Enregistrer', NULL, 'actif', 1, 7);
INSERT INTO `admin_sousmenu` VALUES (11, 'ferm_val', '2023-09-29 18:47:08', 'Ferme: Valider', NULL, 'actif', 2, 7);
INSERT INTO `admin_sousmenu` VALUES (12, 'autre_dem', '2023-09-29 18:47:08', 'Autre: Enregister', NULL, 'actif', 1, 8);
INSERT INTO `admin_sousmenu` VALUES (13, 'autre_val', '2023-09-29 18:47:08', 'Autre: Valider', NULL, 'actif', 2, 8);

-- ----------------------------
-- Table structure for admin_syslog
-- ----------------------------
DROP TABLE IF EXISTS `admin_syslog`;
CREATE TABLE `admin_syslog`  (
  `LOGID` int(11) NOT NULL AUTO_INCREMENT,
  `LOG_DATE` datetime DEFAULT NULL,
  `LOG_DESC` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `IDUSER` int(11) DEFAULT NULL,
  `TYPEOPERID` int(11) NOT NULL DEFAULT '',
  PRIMARY KEY USING BTREE (`LOGID`),
  INDEX `FK_SYS_LOG_MATRICUELE` USING BTREE(`IDUSER`),
  INDEX `FK_SYS_LOG_typeOperId` USING BTREE(`TYPEOPERID`)
) ENGINE = MyISAM AUTO_INCREMENT = 20 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_syslog
-- ----------------------------
INSERT INTO `admin_syslog` VALUES (1, '2023-11-10 19:14:53', ' {: CONNEXION } CONNEXION', 1, 1);
INSERT INTO `admin_syslog` VALUES (2, '2023-11-10 19:17:48', ' {127.0.0.1: CONNEXION} CONNEXION{172.25.144.1}', 1, 1);
INSERT INTO `admin_syslog` VALUES (3, '2023-11-10 19:18:57', ' {127.0.0.1: DECONNEXION} DECONNEXION{172.25.144.1}', 1, 2);
INSERT INTO `admin_syslog` VALUES (4, '2023-11-10 19:30:56', ' {127.0.0.1: CONNEXION} CONNEXION{172.25.144.1}', 1, 1);
INSERT INTO `admin_syslog` VALUES (5, '2023-11-10 19:34:22', ' {127.0.0.1: CONNEXION} CONNEXION{172.25.144.1}', 1, 1);
INSERT INTO `admin_syslog` VALUES (6, '2023-11-10 19:34:25', ' {127.0.0.1: DECONNEXION} DECONNEXION{172.25.144.1}', 1, 2);
INSERT INTO `admin_syslog` VALUES (7, '2023-11-10 19:35:57', ' {127.0.0.1: DECONNEXION} DECONNEXION{172.25.144.1}', NULL, 2);
INSERT INTO `admin_syslog` VALUES (8, '2025-07-04 16:12:48', ' {127.0.0.1: CONNEXION} CONNEXION{127.0.0.1}', 229, 1);
INSERT INTO `admin_syslog` VALUES (9, '2025-07-04 16:12:56', ' {127.0.0.1: DECONNEXION} DECONNEXION{127.0.0.1}', 229, 2);
INSERT INTO `admin_syslog` VALUES (10, '2025-07-04 16:15:58', ' {127.0.0.1: CONNEXION} CONNEXION{127.0.0.1}', 1, 1);
INSERT INTO `admin_syslog` VALUES (11, '2025-07-04 16:16:53', ' {127.0.0.1: DECONNEXION} DECONNEXION{127.0.0.1}', 1, 2);
INSERT INTO `admin_syslog` VALUES (12, '2025-07-04 16:21:34', ' {127.0.0.1: DECONNEXION} DECONNEXION{127.0.0.1}', NULL, 2);
INSERT INTO `admin_syslog` VALUES (13, '2025-07-04 16:21:40', ' {127.0.0.1: CONNEXION} CONNEXION{127.0.0.1}', 246, 1);
INSERT INTO `admin_syslog` VALUES (14, '2025-07-04 17:44:29', ' {127.0.0.1: CONNEXION} CONNEXION{10.217.199.146}', 229, 1);
INSERT INTO `admin_syslog` VALUES (15, '2025-07-04 17:44:32', ' {127.0.0.1: DECONNEXION} DECONNEXION{10.217.199.146}', 229, 2);
INSERT INTO `admin_syslog` VALUES (16, '2025-07-04 17:44:37', ' {127.0.0.1: CONNEXION} CONNEXION{10.217.199.146}', 246, 1);
INSERT INTO `admin_syslog` VALUES (17, '2025-07-04 19:30:25', ' {127.0.0.1: CONNEXION} CONNEXION{127.0.0.1}', 246, 1);
INSERT INTO `admin_syslog` VALUES (18, '2025-07-04 19:44:46', ' {127.0.0.1: CONNEXION} CONNEXION{127.0.0.1}', 246, 1);
INSERT INTO `admin_syslog` VALUES (19, '2025-07-04 19:47:46', ' {127.0.0.1: DECONNEXION} DECONNEXION{127.0.0.1}', 246, 2);

-- ----------------------------
-- Table structure for admin_typeoper
-- ----------------------------
DROP TABLE IF EXISTS `admin_typeoper`;
CREATE TABLE `admin_typeoper`  (
  `TYPEOPERID` int(11) NOT NULL AUTO_INCREMENT,
  `TYPEOPERDESC` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`TYPEOPERID`)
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
  `dateCreation` datetime DEFAULT NULL,
  `active` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `profilId` int(11) DEFAULT NULL,
  `IDUSER` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`utilisateurprofilid`)
) ENGINE = MyISAM AUTO_INCREMENT = 28 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of admin_utilisateurprofil
-- ----------------------------
INSERT INTO `admin_utilisateurprofil` VALUES (25, '2023-11-10 18:35:55', 'actif', 3, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (24, '2023-11-10 18:35:55', 'inactif', 2, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (23, '2023-11-10 18:33:43', 'actif', 1, 1);
INSERT INTO `admin_utilisateurprofil` VALUES (27, '2025-07-04 16:21:29', 'actif', 5, 246);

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
  PRIMARY KEY USING BTREE (`IDUSER`)
) ENGINE = InnoDB AUTO_INCREMENT = 247 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = 'InnoDB free: 11264 kB' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of admin_utilisateurs
-- ----------------------------
INSERT INTO `admin_utilisateurs` VALUES (1, 'OUI', 'formation', 'CITES FORMATION', 'FF176007ED6BEEE685F9D587759CE985DB7F22A589B43858CF67015FB0402050');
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
INSERT INTO `admin_utilisateurs` VALUES (246, 'OUI', 'KOMI', 'KOMI', '9A418758B2AFADEF5CADB334403FC7B5E50F1622239361E6162F264B0ECB8B03');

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
  `poids` int(11) DEFAULT NULL,
  `idUserval` int(11) DEFAULT NULL,
  `idUser` int(11) DEFAULT NULL,
  `idUservisa` int(11) DEFAULT NULL,
  `dateenregistre` datetime DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `dateretrait` datetime DEFAULT NULL,
  `idcertificattype` int(11) DEFAULT NULL,
  `idPersonnePm` int(11) DEFAULT NULL,
  `datevisa` datetime DEFAULT NULL,
  `dateval` datetime DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `suppri` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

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
  `idEspece` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_certificatarticle
-- ----------------------------
INSERT INTO `cites_certificatarticle` VALUES (1, NULL, NULL, NULL, 1, 1155);
INSERT INTO `cites_certificatarticle` VALUES (2, NULL, NULL, NULL, 2, 1394);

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
  `idtypeobjet` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for cites_certificattype
-- ----------------------------
DROP TABLE IF EXISTS `cites_certificattype`;
CREATE TABLE `cites_certificattype`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nombrejourvalide` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_certificattype
-- ----------------------------
INSERT INTO `cites_certificattype` VALUES (1, 'CODEAS', 'CERTIFICAT D’ORIGINE DE DETENTION D’ESPECES ANIMALES SAUVAGES', 15);
INSERT INTO `cites_certificattype` VALUES (2, 'CODOAB', 'CERTIFICAT D’ORIGINE DE DETENTION DES OBJETS ARTISANAUX EN BOIS', 15);

-- ----------------------------
-- Table structure for cites_certificattypeobjet
-- ----------------------------
DROP TABLE IF EXISTS `cites_certificattypeobjet`;
CREATE TABLE `cites_certificattypeobjet`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 4 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_certificattypeobjet
-- ----------------------------
INSERT INTO `cites_certificattypeobjet` VALUES (1, 'Masque');
INSERT INTO `cites_certificattypeobjet` VALUES (2, 'Statuette');
INSERT INTO `cites_certificattypeobjet` VALUES (3, 'Porte cle');

-- ----------------------------
-- Table structure for cites_detentionpersonnel
-- ----------------------------
DROP TABLE IF EXISTS `cites_detentionpersonnel`;
CREATE TABLE `cites_detentionpersonnel`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `suppri` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateenregistre` datetime DEFAULT NULL,
  `butlibelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `datevisa` datetime DEFAULT NULL,
  `dateval` datetime DEFAULT NULL,
  `idUser` int(11) DEFAULT NULL,
  `idUservisa` int(11) DEFAULT NULL,
  `idUserval` int(11) DEFAULT NULL,
  `buttransaction` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idPersonneDemandeur` int(11) DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  PRIMARY KEY USING BTREE (`id`)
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
  `dateenregistre` datetime DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `datevisa` datetime DEFAULT NULL,
  `dateval` datetime DEFAULT NULL,
  `idUser` int(11) DEFAULT NULL,
  `idUservisa` int(11) DEFAULT NULL,
  `idUserval` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idPersonnePm` int(11) DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_fermeagrement
-- ----------------------------
INSERT INTO `cites_fermeagrement` VALUES (1, 'AGR/00001/25', 'VALIDER', 'NON', '2025-07-04 17:41:51', NULL, '2025-12-31', '2025-07-04 17:45:31', '2025-07-04 17:45:42', 246, 246, 246, 1, 10, 14);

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
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_fermeagrementdetail
-- ----------------------------
INSERT INTO `cites_fermeagrementdetail` VALUES (1, 'NON', 'LOME', 'RAS', 'ARBUSTE', NULL, 2, 1);
INSERT INTO `cites_fermeagrementdetail` VALUES (2, 'NON', 'KARA', 'RAS', 'GRAND', NULL, 37, 1);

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
  `dateenregistre` datetime DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `datevisa` datetime DEFAULT NULL,
  `dateval` datetime DEFAULT NULL,
  `idButtransaction` int(11) DEFAULT NULL,
  `codeEmploye` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployevisa` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmployeval` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `buttransaction` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idPersonneDemandeur` int(11) DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  PRIMARY KEY USING BTREE (`id`)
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
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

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
  `idUsersignataire` int(11) DEFAULT NULL,
  `actif` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 16 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_parametre
-- ----------------------------
INSERT INTO `cites_parametre` VALUES (3, 'CODEAS', 'P.LE DIRECTEUR DES RESSOURCES FORESTIERES p.o ', 'Le chef division des aires protégées et de la faune', 'Lt-Col ADJEI-TOURE Issobou', '2023-09-21', 1, 232, 'OUI');
INSERT INTO `cites_parametre` VALUES (4, 'CODOAB', 'LE DIRECTEUR DES RESSOURCES FORESTIERES', '', 'Dr Amah ATUTONU', '2023-09-21', 1, NULL, 'OUI');
INSERT INTO `cites_parametre` VALUES (5, 'PERMISCITES', 'LE DIRECTEUR DES RESSOURCES FORESTIERES', NULL, 'Dr Amah ATUTONU', '2023-09-21', 1, NULL, 'OUI');
INSERT INTO `cites_parametre` VALUES (6, 'CODOAB', 'P.LE DIRECTEUR DES RESSOURCES FORESTIERES p.o ', 'Le chef division des aires protégées et de la faune', 'Lt-Col ADJEI-TOURE Issobou', '2023-09-21', 1, 232, 'OUI');
INSERT INTO `cites_parametre` VALUES (7, 'PERMISCITES', 'P.LE DIRECTEUR DES RESSOURCES FORESTIERES p.o ', 'Le chef division des aires protégées et de la faune', 'Lt-Col ADJEI-TOURE Issobou', '2023-09-21', 1, 232, 'OUI');
INSERT INTO `cites_parametre` VALUES (15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `cites_parametre` VALUES (14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for cites_pays
-- ----------------------------
DROP TABLE IF EXISTS `cites_pays`;
CREATE TABLE `cites_pays`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nationalite` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
INSERT INTO `cites_pays` VALUES (31, 'BJ', 'BÃ©nin', 'BENINOISE');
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
INSERT INTO `cites_pays` VALUES (240, 'TG', 'Togo', 'Togolaise');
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
  `codeUnique` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `remarquePermis` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `condictionsparticulier` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateconnaissement` date DEFAULT NULL,
  `datedebut` date DEFAULT NULL,
  `datedelivrance` date DEFAULT NULL,
  `dateenregister` date DEFAULT NULL,
  `datevalidite` date DEFAULT NULL,
  `datevisa` datetime DEFAULT NULL,
  `datevalider` datetime DEFAULT NULL,
  `dateretourvisa` datetime DEFAULT NULL,
  `datesuppr` datetime DEFAULT NULL,
  `dateretrait` datetime DEFAULT NULL,
  `dateapprobation` datetime DEFAULT NULL,
  `etatdetail` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `lieuconnaissement` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numeroPermis` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numeroTimbresecurite` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idUserDelivrance` int(11) DEFAULT NULL,
  `idUserVisa` int(11) DEFAULT NULL,
  `idUserValid` int(11) DEFAULT NULL,
  `idUserEnreg` int(11) DEFAULT NULL,
  `idButtransaction` int(11) DEFAULT NULL,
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
  PRIMARY KEY USING BTREE (`id`),
  INDEX `FK_cites_permis_idExportateurPays` USING BTREE(`idExportateurPays`),
  INDEX `FK_cites_permis_idOrganegestion` USING BTREE(`idOrganegestion`),
  INDEX `FK_cites_permis_idImportateur` USING BTREE(`idImportateur`),
  INDEX `FK_cites_permis_idTypetransaction` USING BTREE(`idTypetransaction`),
  INDEX `FK_cites_permis_idExportateur` USING BTREE(`idExportateur`),
  INDEX `FK_cites_permis_idButtransaction` USING BTREE(`idButtransaction`),
  INDEX `FK_cites_permis_idImportateurPays` USING BTREE(`idImportateurPays`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permis
-- ----------------------------
INSERT INTO `cites_permis` VALUES (2, 'EXPORTATION', 'PE/00007/25/TG', 'NORMAL', NULL, NULL, NULL, NULL, NULL, '2025-07-04', '2025-12-31', '2025-07-04 19:46:32', '2025-07-04 19:46:36', NULL, NULL, NULL, NULL, NULL, 'VALIDER', NULL, NULL, '85000', NULL, 246, 246, 246, 6, 4, NULL, 4, 240, NULL, NULL, 1, 'NON', 15, 'NON', NULL);

-- ----------------------------
-- Table structure for cites_permisannexes
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisannexes`;
CREATE TABLE `cites_permisannexes`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `utilite` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`),
  INDEX `FK_cites_permisannexes_idpermisEspece` USING BTREE(`idpermisEspece`)
) ENGINE = MyISAM AUTO_INCREMENT = 17 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisannexes
-- ----------------------------
INSERT INTO `cites_permisannexes` VALUES (11, 'ANT_AN', 'I', 'CERTIFICAT', 12);
INSERT INTO `cites_permisannexes` VALUES (12, 'ANVP', 'II', 'PERMIS', 13);
INSERT INTO `cites_permisannexes` VALUES (13, 'ANCERF', 'II', 'PERMIS', 12);
INSERT INTO `cites_permisannexes` VALUES (16, 'CCERFS_II_PERMIS', 'II', 'PERMIS', 14);

-- ----------------------------
-- Table structure for cites_permisbuttransaction
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisbuttransaction`;
CREATE TABLE `cites_permisbuttransaction`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `type` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 14 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisbuttransaction
-- ----------------------------
INSERT INTO `cites_permisbuttransaction` VALUES (1, 'T', 'Transaction commerciale', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (2, 'Z', 'Parc zoologique', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (3, 'G', 'Jardin botanique', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (5, 'Q', 'Cirque et exposition itinérante', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (6, 'S', 'Fins scientifiques', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (7, 'H', 'Trophée de chasse', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (8, 'P', 'Fins personnelles', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (9, 'M', 'Fins médicales (y compris la recherche biomédicale)', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (10, 'E', 'Éducation', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (11, 'N', 'Réintroduction ou introduction dans la nature', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (12, 'B', 'Élevage en captivité ou reproduction artificielle', 'TRANSACTION');
INSERT INTO `cites_permisbuttransaction` VALUES (13, 'L', 'Application de la loi / fins judiciaires / police scientifique', 'TRANSACTION');

-- ----------------------------
-- Table structure for cites_permisclasse
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisclasse`;
CREATE TABLE `cites_permisclasse`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 25 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisclasse
-- ----------------------------
INSERT INTO `cites_permisclasse` VALUES (1, 'CAMELIDAE', 'CAMELIDAE');
INSERT INTO `cites_permisclasse` VALUES (2, 'BOVIDAE', 'BOVIDAE');
INSERT INTO `cites_permisclasse` VALUES (3, 'CERVIDAE', 'CERVIDAE');
INSERT INTO `cites_permisclasse` VALUES (4, 'SUIDAE', 'SUIDAE');
INSERT INTO `cites_permisclasse` VALUES (5, 'REPTILE', 'REPTILE');
INSERT INTO `cites_permisclasse` VALUES (6, 'OISEAUX', 'OISEAUX');
INSERT INTO `cites_permisclasse` VALUES (7, 'INSECTES', 'INSECTES');
INSERT INTO `cites_permisclasse` VALUES (8, 'MAMMIFERE', 'MAMMIFERE');
INSERT INTO `cites_permisclasse` VALUES (9, 'AMPHIBIENS', 'AMPHIBIENS');
INSERT INTO `cites_permisclasse` VALUES (10, 'SARCOPTERYGIENS', 'SARCOPTÉRYGIENS');
INSERT INTO `cites_permisclasse` VALUES (11, 'COELACANTH', 'COELACANTH');
INSERT INTO `cites_permisclasse` VALUES (12, 'HOLOTHUROIDEA', 'HOLOTHUROIDEA');
INSERT INTO `cites_permisclasse` VALUES (13, 'SCORPIONS_ARAIGNEES', 'SCORPIONS ET ARAIGNÉES');
INSERT INTO `cites_permisclasse` VALUES (14, 'SANGSUES', 'SANGSUES');
INSERT INTO `cites_permisclasse` VALUES (15, 'BIVALVIA', 'BIVALVIA');
INSERT INTO `cites_permisclasse` VALUES (16, 'CALAMARS_PIEUVRES_SEICHES', 'CALAMARS, PIEUVRES, SEICHES');
INSERT INTO `cites_permisclasse` VALUES (17, 'ESCARGOTS_STROMBES', 'ESCARGOTS ET STROMBES');
INSERT INTO `cites_permisclasse` VALUES (18, 'CORAUX_ANEMONES_MER', 'CORAUX ET ANÉMONES DE MER');
INSERT INTO `cites_permisclasse` VALUES (19, 'HYDRES_CORAUX_DE_FEU_PHYSALIES', 'HYDRES, CORAUX DE FEU ET PHYSALIES');
INSERT INTO `cites_permisclasse` VALUES (20, 'REQUIN', 'REQUIN');
INSERT INTO `cites_permisclasse` VALUES (21, 'POISSONS', 'POISSONS');
INSERT INTO `cites_permisclasse` VALUES (22, 'PLANTE', 'PLANTE');
INSERT INTO `cites_permisclasse` VALUES (23, 'LAURACEAE', 'LAURACEAE');
INSERT INTO `cites_permisclasse` VALUES (24, 'MAGNOLIACEAE ', 'MAGNOLIACEAE ');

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
  `dateApprobationCertificadetails` datetime DEFAULT NULL,
  `description` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `etsacquisition` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numeroCertificat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `numPermis` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `qtexporte` int(11) DEFAULT NULL,
  `qtequota` int(11) DEFAULT NULL,
  `qtexporteapprobation` int(11) DEFAULT NULL,
  `qtexportetotal` int(11) DEFAULT NULL,
  `suppr` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idAnnexes` int(11) NOT NULL DEFAULT '',
  `idEspece` int(11) DEFAULT NULL,
  `idPaysOrigine` int(11) DEFAULT NULL,
  `idPaysProvenance` int(11) DEFAULT NULL,
  `idPermis` int(11) DEFAULT NULL,
  `idSource` int(11) DEFAULT NULL,
  `idTypedescription` int(11) DEFAULT NULL,
  `idpermisEspeceQuota` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`),
  INDEX `FK_cites_permisdetai_idEspece` USING BTREE(`idEspece`),
  INDEX `FK_cites_permisdetai_idPaysProvenance` USING BTREE(`idPaysProvenance`),
  INDEX `FK_cites_permisdetai_idPermis` USING BTREE(`idPermis`),
  INDEX `FK_cites_permisdetai_idAnnexes` USING BTREE(`idAnnexes`),
  INDEX `FK_cites_permisdetai_idPaysOrigine` USING BTREE(`idPaysOrigine`)
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisdetail
-- ----------------------------
INSERT INTO `cites_permisdetail` VALUES (1, NULL, NULL, NULL, NULL, NULL, 'pp', NULL, NULL, '', 1, 0, 0, 0, 'NON', 11, 12, NULL, NULL, 2, 1, 2, NULL);

-- ----------------------------
-- Table structure for cites_permisefermeagrement
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisefermeagrement`;
CREATE TABLE `cites_permisefermeagrement`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `quotaImportation` int(11) DEFAULT NULL,
  `quotaImportationutilise` int(11) DEFAULT NULL,
  `idUservisa` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`),
  INDEX `FK_cites_permisefermeagrement_idCitesSession` USING BTREE(`idCitesSession`),
  INDEX `FK_cites_permisefermeagrement_idpermisEspece` USING BTREE(`idpermisEspece`)
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Table structure for cites_permisespece
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisespece`;
CREATE TABLE `cites_permisespece`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `nomscientifique` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `precisions` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `nomvulgaire` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `animal` varchar(10) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `annexe` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `preconvention` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idpermisClasse` int(11) DEFAULT NULL,
  `idpermisEspece` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`),
  INDEX `FK_cites_permisespece_idpermisEspece` USING BTREE(`idpermisEspece`),
  INDEX `FK_cites_permisespece_idpermisClasse` USING BTREE(`idpermisClasse`)
) ENGINE = MyISAM AUTO_INCREMENT = 1401 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permisespece
-- ----------------------------
INSERT INTO `cites_permisespece` VALUES (1, 'An_Ad_I_1', 'Addax nasomaculatus', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (2, 'An_Bo_I_2', 'Bos gaurus', '{Exclut la formedomestiquée, appelée Bos frontalis, qui n\'est pas soumise aux dispositions de la Convention}', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (3, 'An_Bo_I_3', 'Bos mutus ', '{Exclut la formedomestiquée, appelée Bos grunniens, qui n\'est pas soumise aux dispositions de la Convention}', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (4, 'An_Bo_I_4', 'Bos sauveli', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (5, 'An_Bu_I_5', 'Bubalus depressicornis', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (6, 'An_Bu_I_6', 'Bubalus mindorensis', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (7, 'An_Bu_I_7', 'Bubalus quarlesi', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (8, 'An_Ca_I_8', 'Capra falconeri', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (9, 'An_Ca_I_9', 'Capricornis milneedwardsii', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (10, 'An_Ca_I_10', 'Capricornis rubidus', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (11, 'An_Ca_I_11', 'Capricornis sumatraensis', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (12, 'An_Ca_I_12', 'Capricornis thar', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (13, 'An_Ce_I_13', 'Cephalophus jentinki', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (14, 'An_Ga_I_14', 'Gazella cuvieri', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (15, 'An_Ga_I_15', 'Gazella leptoceros', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (16, 'An_Hi_I_16', 'Hippotragus niger variani', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (17, 'An_Na_I_17', 'Naemorhedus baileyi', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (18, 'An_Na_I_18', 'Naemorhedus caudatus', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (19, 'An_Na_I_19', 'Naemorhedus goral', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (20, 'An_Na_I_20', 'Naemorhedus griseus', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (21, 'An_Na_I_21', 'Nanger dama', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (22, 'An_Or_I_22', 'Oryx dammah', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (23, 'An_Or_I_23', 'Oryx leucoryx', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (24, 'An_Ov_I_24', 'Ovis gmelini ', '(Seulement la population de Chypre ; aucune autre population n’est inscrite aux annexes)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (25, 'An_Ov_I_25', 'Ovis hodgsoni', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (26, 'An_Ov_I_26', 'Ovis nigrimontana', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (27, 'An_Ov_I_27', 'Ovis vignei', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (28, 'An_Pa_I_28', 'Pantholops hodgsonii', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (29, 'An_Ps_I_29', 'Pseudoryx nghetinhensis', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (30, 'An_Vi_I_30', 'Vicugna vicugna ', '(Sauf les populations: de l\'Argentine [populations des provinces de Catamarca, Jujuy, et Salta et populations semi captives des provinces de Catamarca, La Rioja, Jujuy, Salta et San Juan], du Chili [populations de la région d\'Arica et Parinacota et de la région de Tarapacá], de l\'Equateur, de l\'État plurinational de Bolivie et du Pérou, qui sont inscrites à l\'Annexe II)', 'Chameaux, guanacos, vigognes', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (31, 'An_Ax_I_31', 'Axis calamianensis', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (32, 'An_Ax_I_32', 'Axis kuhlii', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (33, 'An_Ax_I_33', 'Axis porcinus annamiticus', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (34, 'An_Bl_I_34', 'Blastocerus dichotomus', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (35, 'An_Ce_I_35', 'Cervus elaphus hanglu', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (36, 'An_Da_I_36', 'Dama dama mesopotamica', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (37, 'An_Hi_I_37', 'Hippocamelus spp.', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (38, 'An_Mu_I_38', 'Muntiacus crinifrons', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (39, 'An_Mu_I_39', 'Muntiacus vuquangensis', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (40, 'An_Oz_I_40', 'Ozotoceros bezoarticus', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (41, 'An_Pu_I_41', 'Pudu puda', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (42, 'An_Ru_I_42', 'Rucervus duvaucelii', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (43, 'An_Ru_I_43', 'Rucervus eldii', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (44, 'An_Mo_I_44', 'Moschus spp. ', '(Seulement les populations de l\'Afghanistan, du Bhoutan, de l\'Inde, du Myanmar, du Népal et du Pakistan; toutes les autres populations sont inscrites à l\'Annexe II)', 'Chevrotains porte-musc', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (45, 'An_Ba_I_45', 'Babyrousa babyrussa', NULL, 'Babiroussas, sangliers, cochons', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (46, 'An_Ba_I_46', 'Babyrousa bolabatuensis', NULL, 'Babiroussas, sangliers, cochons', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (47, 'An_Ba_I_47', 'Babyrousa celebensis', NULL, 'Babiroussas, sangliers, cochons', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (48, 'An_Ba_I_48', 'Babyrousa togeanensis', NULL, 'Babiroussas, sangliers, cochons', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (49, 'An_Su_I_49', 'Sus salvanius', NULL, 'Babiroussas, sangliers, cochons', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (50, 'An_Ca_I_50', 'Catagonus wagneri', NULL, 'Pécaris', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (51, 'An_Pe_I_51', 'Petits pandas', NULL, 'Ailurus fulgens', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (52, 'An_Ca_I_52', 'Canis lupus ', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (53, 'An_Sp_I_53', 'Speothos venaticus', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (54, 'An_Ac_I_54', 'Acinonyx jubatus A5', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (55, 'An_Ca_I_55', 'Caracal caracal ', '(Seulement la population de l\'Asie; toutes les autres populations sont inscrites à l\'Annexe II)', 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (56, 'An_Ca_I_56', 'Catopuma temminckii', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (57, 'An_Fe_I_57', 'Felis nigripes', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (58, 'An_He_I_58', 'Herpailurus yagouaroundi ', '(Seulement les populations de l\'Amérique du nord et de l\'Amérique centrale; toutes les autres populations sont inscrites à l\'Annexe II)', 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (59, 'An_Le_I_59', 'Leopardus geoffroyi', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (60, 'An_Le_I_60', 'Leopardus guttulus', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (61, 'An_Le_I_61', 'Leopardus jacobita', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (62, 'An_Le_I_62', 'Leopardus pardalis', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (63, 'An_Le_I_63', 'Leopardus tigrinus', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (64, 'An_Le_I_64', 'Leopardus wiedii', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (65, 'An_Ly_I_65', 'Lynx pardinus', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (66, 'An_Ne_I_66', 'Neofelis diardi', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (67, 'An_Ne_I_67', 'Neofelis nebulosa', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (68, 'An_Pa_I_68', 'Panthera leo ', '(Seulement les populations de l\'Inde; toutes les autres populations sont inscrites à l\'Annexe II)', 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (69, 'An_Pa_I_69', 'Panthera onca', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (70, 'An_Pa_I_70', 'Panthera pardus', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (71, 'An_Pa_I_71', 'Panthera tigris', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (72, 'An_Pa_I_72', 'Panthera uncia', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (73, 'An_Pa_I_73', 'Pardofelis marmorata', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (74, 'An_Pr_I_74', 'Prionailurus bengalensis bengalensis ', '(Seulement les populations du Bangladesh, de l\'Inde et de la Thaïlande; toutes les autres populations sont inscrites à l\'Annexe II)', 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (75, 'An_Pr_I_75', 'Prionailurus planiceps', NULL, 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (76, 'An_Pr_I_76', 'Prionailurus rubiginosus ', '(Seulementla population de l\'Inde; toutes les autres populations sont inscrites à l\'Annexe II)', 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (77, 'An_Pu_I_77', 'Puma concolor ', '(Seulement les populations du Costa Rica et du Panama ; toutes les autres populations sont inscrites à l\'Annexe II)', 'Félins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (78, 'An_Ao_I_78', 'Aonyx capensis microdon', ' (Seulement les populations du Cameroun et du Nigéria; toutes les autres populations sont inscrites à l\'Annexe II)', 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (79, 'An_Ao_I_79', 'Aonyx cinereus', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (80, 'An_En_I_80', 'Enhydra lutris nereis', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (81, 'An_Lo_I_81', 'Lontra felina', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (82, 'An_Lo_I_82', 'Lontra longicaudis', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (83, 'An_Lo_I_83', 'Lontra provocax', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (84, 'An_Lu_I_84', 'Lutra lutra', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (85, 'An_Lu_I_85', 'Lutra nippon', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (86, 'An_Lu_I_86', 'Lutrogale perspicillata', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (87, 'An_Pt_I_87', 'Pteronura brasiliensis', NULL, 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (88, 'An_Mu_I_88', 'Mustela nigripes', NULL, 'Belettes, grisons, martres, ratels', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (89, 'An_Mo_I_89', 'Monachus spp.', NULL, 'Éléphant de mer du sud', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (90, 'An_Ar_I_90', 'Arctocephalus townsendi', NULL, 'Arctocéphales', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (91, 'An_Ai_I_91', 'Ailuropoda melanoleuca', NULL, 'Ours, panda géant', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (92, 'An_He_I_92', 'Helarctos malayanus', NULL, 'Ours, panda géant', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (93, 'An_Me_I_93', 'Melursus ursinus', NULL, 'Ours, panda géant', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (94, 'An_Tr_I_94', 'Tremarctos ornatus', NULL, 'Ours, panda géant', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (95, 'An_Ur_I_95', 'Ursus arctos', ' (Seulement les populations du Bhoutan, de la Chine, du Mexique et de la Mongolie; toutes les autres populations sont inscrites à l\'Annexe II)', 'Ours, panda géant', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (96, 'An_Ur_I_96', 'Ursus arctos isabellinus', NULL, 'Ours, panda géant', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (97, 'An_Ur_I_97', 'Ursus thibetanus', NULL, 'Ours, panda géant', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (98, 'An_Pr_I_98', 'Prionodon pardicolor', NULL, 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (99, 'An_Ba_I_99', 'Balaena mysticetus', NULL, 'Baleine du Groenland, baleines franches', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (100, 'An_Eu_I_100', 'Eubalaena spp.', NULL, 'Baleine du Groenland, baleines franches', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (101, 'An_Ba_I_101', 'Balaenoptera acutorostrata', ' (Sauf la population du Groenland occidental, qui est inscrite à l\'Annexe II)', 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (102, 'An_Ba_I_102', 'Balaenoptera bonaerensis', NULL, 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (103, 'An_Ba_I_103', 'Balaenoptera borealis', NULL, 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (104, 'An_Ba_I_104', 'Balaenoptera edeni', NULL, 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (105, 'An_Ba_I_105', 'Balaenoptera musculus', NULL, 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (106, 'An_Ba_I_106', 'Balaenoptera omurai', NULL, 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (107, 'An_Ba_I_107', 'Balaenoptera physalus', NULL, 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (108, 'An_Me_I_108', 'Megaptera novaeangliae', NULL, 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (109, 'An_Or_I_109', 'Orcaella brevirostris', NULL, 'Baleinoptères, rorquals', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (110, 'An_Or_I_110', 'Orcaella heinsohni', NULL, 'Dauphins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (111, 'An_So_I_111', 'Sotalia spp.', NULL, 'Dauphins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (112, 'An_So_I_112', 'Sousa spp.', NULL, 'Dauphins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (113, 'An_Es_I_113', 'Eschrichtius robustus', NULL, 'Baleine grise', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (114, 'An_Li_I_114', 'Lipotes vexillifer', NULL, 'Dauphin de rivière', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (115, 'An_Ca_I_115', 'Caperea marginata', NULL, 'Baleine pygmée', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (116, 'An_Ne_I_116', 'Neophocaena asiaeorientalis', NULL, 'Marsouins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (117, 'An_Ne_I_117', 'Neophocaena phocaenoides', NULL, 'Marsouins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (118, 'An_Ph_I_118', 'Phocoena sinus', NULL, 'Marsouins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (119, 'An_Ph_I_119', 'Physeter macrocephalus', NULL, 'Cachalot', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (120, 'An_Pl_I_120', 'Platanista spp.', NULL, 'Dauphins d\'eau douce', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (121, 'An_Be_I_121', 'Berardius spp.', NULL, 'Ziphius, hyperoodons', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (122, 'An_Hy_I_122', 'Hyperoodon spp.', NULL, 'Ziphius, hyperoodons', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (123, 'An_Ac_I_123', 'Acerodon jubatus', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (124, 'An_Pt_I_124', 'Pteropus insularis', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (125, 'An_Pt_I_125', 'Pteropus loochoensis', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (126, 'An_Pt_I_126', 'Pteropus mariannus', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (127, 'An_Pt_I_127', 'Pteropus molossinus', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (128, 'An_Pt_I_128', 'Pteropus pelewensis', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (129, 'An_Pt_I_129', 'Pteropus pilosus', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (130, 'An_Pt_I_130', 'Pteropus samoensis', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (131, 'An_Pt_I_131', 'Pteropus tonganus', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (132, 'An_Pt_I_132', 'Pteropus ualanus', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (133, 'An_Pt_I_133', 'Pteropus yapensis', NULL, 'Roussettes, renards- volants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (134, 'An_Pr_I_134', 'Priodontes maximus', NULL, 'Tatous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (135, 'An_Sm_I_135', 'Sminthopsis longicaudata', NULL, 'Souris marsupiales', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (136, 'An_Sm_I_136', 'Sminthopsis psammophila', NULL, 'Souris marsupiales', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (137, 'An_La_I_137', 'Lagorchestes hirsutus', NULL, 'Kangourous, wallabies', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (138, 'An_La_I_138', 'Lagostrophus fasciatus', NULL, 'Kangourous, wallabies', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (139, 'An_On_I_139', 'Onychogalea fraenata', NULL, 'Kangourous, wallabies', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (140, 'An_Be_I_140', 'Bettongia spp.', NULL, 'Rats-kangourous', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (141, 'An_La_I_141', 'Lasiorhinus krefftii', NULL, 'Wombat à nez poilu du Queensland', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (142, 'An_Ca_I_142', 'Caprolagus hispidus', NULL, 'Lapins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (143, 'An_Ro_I_143', 'Romerolagus diazi', NULL, NULL, 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (144, 'An_Pe_I_144', 'Perameles bougainville', NULL, 'Bandicoots', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (145, 'An_Ma_I_145', 'Macrotis lagotis', NULL, 'Bilbis', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (146, 'An_Eq_I_146', 'Equus africanus', ' {Exclut la forme domestiquée, appelée Equus asinus, qui n\'est pas soumise aux dispositions de la Convention}', 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (147, 'An_Eq_I_147', 'Equus grevyi', NULL, 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (148, 'An_Eq_I_148', 'Equus hemionus hemionus', NULL, 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (149, 'An_Eq_I_149', 'Equus hemionus khur', NULL, 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (150, 'An_Eq_I_150', 'Equus hemionus luteus', NULL, 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (151, 'An_Eq_I_151', 'Equus przewalskii', NULL, 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (152, 'An_RH_I_152', 'RHINOCEROTIDAE spp. (Sauf la sous- espèce inscrite à l\'Annexe II)', NULL, 'Rhinocéros', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (153, 'An_TA_I_153', 'TAPIRIDAE spp. (Sauf l’espèce inscrite à l\'Annexe II)', NULL, 'Tapirs', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (154, 'An_Ma_I_154', 'Manis crassicaudata', NULL, 'Pangolins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (155, 'An_Ma_I_155', 'Manis culionensis', NULL, 'Pangolins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (156, 'An_Ma_I_156', 'Manis gigantea', NULL, 'Pangolins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (157, 'An_Ma_I_157', 'Manis javanica', NULL, 'Pangolins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (158, 'An_Ma_I_158', 'Manis pentadactyla', NULL, 'Pangolins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (159, 'An_Ma_I_159', 'Manis temminckii', NULL, 'Pangolins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (160, 'An_Ma_I_160', 'Manis tetradactyla', NULL, 'Pangolins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (161, 'An_Ma_I_161', 'Manis tricuspis', NULL, 'Pangolins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (162, 'An_Al_I_162', 'Alouatta palliata', NULL, 'Singe hurleur, atèle', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (163, 'An_Al_I_163', 'Alouatta pigra', NULL, 'Singe hurleur, atèle', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (164, 'An_At_I_164', 'Ateles geoffroyi frontatus', NULL, 'Singe hurleur, atèle', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (165, 'An_At_I_165', 'Ateles geoffroyi ornatus', NULL, 'Singe hurleur, atèle', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (166, 'An_Br_I_166', 'Brachyteles arachnoides', NULL, 'Singe hurleur, atèle', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (167, 'An_Br_I_167', 'Brachyteles hypoxanthus', NULL, 'Singe hurleur, atèle', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (168, 'An_Or_I_168', 'Oreonax flavicauda', NULL, 'Singe hurleur, atèle', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (169, 'An_Ca_I_169', 'Callimico goeldii', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (170, 'An_Ca_I_170', 'Callithrix aurita', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (171, 'An_Ca_I_171', 'Callithrix flaviceps', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (172, 'An_Le_I_172', 'Leontopithecus spp.', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (173, 'An_Sa_I_173', 'Saguinus bicolor', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (174, 'An_Sa_I_174', 'Saguinus geoffroyi', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (175, 'An_Sa_I_175', 'Saguinus leucopus', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (176, 'An_Sa_I_176', 'Saguinus martinsi', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (177, 'An_Sa_I_177', 'Saguinus oedipus', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (178, 'An_Sa_I_178', 'Saimiri oerstedii', NULL, 'Singes du Nouveau Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (179, 'An_Ce_I_179', 'Cercocebus galeritus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (180, 'An_Ce_I_180', 'Cercopithecus diana', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (181, 'An_Ce_I_181', 'Cercopithecus roloway', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (182, 'An_Ma_I_182', 'Macaca silenus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (183, 'An_Ma_I_183', 'Macaca sylvanus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (184, 'An_Ma_I_184', 'Mandrillus leucophaeus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (185, 'An_Ma_I_185', 'Mandrillus sphinx', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (186, 'An_Na_I_186', 'Nasalis larvatus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (187, 'An_Pi_I_187', 'Piliocolobus kirkii', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (188, 'An_Pi_I_188', 'Piliocolobus rufomitratus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (189, 'An_Pr_I_189', 'Presbytis potenziani', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (190, 'An_Py_I_190', 'Pygathrix spp.', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (191, 'An_Rh_I_191', 'Rhinopithecus spp.', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (192, 'An_Se_I_192', 'Semnopithecus ajax', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (193, 'An_Se_I_193', 'Semnopithecus dussumieri', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (194, 'An_Se_I_194', 'Semnopithecus entellus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (195, 'An_Se_I_195', 'Semnopithecus hector', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (196, 'An_Se_I_196', 'Semnopithecus hypoleucos', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (197, 'An_Se_I_197', 'Semnopithecus priam', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (198, 'An_Se_I_198', 'Semnopithecus schistaceus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (199, 'An_Si_I_199', 'Simias concolor', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (200, 'An_Tr_I_200', 'Trachypithecus geei', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (201, 'An_Tr_I_201', 'Trachypithecus pileatus', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (202, 'An_Tr_I_202', 'Trachypithecus shortridgei', NULL, 'Singes de l\'Ancien Monde', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (203, 'An_CH_I_203', 'CHEIROGALEIDAE spp.', NULL, 'Chirogales', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (204, 'An_Da_I_204', 'Daubentonia madagascariensis', NULL, 'Aye-aye', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (205, 'An_Go_I_205', 'Gorilla beringei', NULL, 'Chimpanzés, gorille, orang-outan', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (206, 'An_Go_I_206', 'Gorilla gorilla', NULL, 'Chimpanzés, gorille, orang-outan', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (207, 'An_Pa_I_207', 'Pan spp.', NULL, 'Chimpanzés, gorille, orang-outan', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (208, 'An_Po_I_208', 'Pongo abelii', NULL, 'Chimpanzés, gorille, orang-outan', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (209, 'An_Po_I_209', 'Pongo pygmaeus', NULL, 'Chimpanzés, gorille, orang-outan', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (210, 'An_Po_I_210', 'Pongo tapanuliensis', NULL, 'Chimpanzés, gorille, orang-outan', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (211, 'An_HY_I_211', 'HYLOBATIDAE spp.', NULL, 'Gibbons', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (212, 'An_IN_I_212', 'INDRIIDAE spp.', NULL, 'Avahis laineux, indris, sifakas', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (213, 'An_LE_I_213', 'LEMURIDAE spp.', NULL, 'Lémuridés', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (214, 'An_LE_I_214', 'LEPILEMURIDAE spp.', NULL, 'Lépilémur du nord', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (215, 'An_Ny_I_215', 'Nycticebus spp.', NULL, 'Lorises', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (216, 'An_Ca_I_216', 'Cacajao spp.', NULL, 'Sakis, ouakaris', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (217, 'An_Ch_I_217', 'Chiropotes albinasus', NULL, 'Sakis, ouakaris', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (218, 'An_El_I_218', 'Elephas maximus', NULL, 'Elephants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (219, 'An_Lo_I_219', 'Loxodonta africana ', '(Sauf les populations de l\'Afrique du Sud, du Botswana, de la Namibie et du Zimbabwe, qui sont inscrites à l\'Annexe II avec l’annotation A10)', 'Elephants', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (220, 'An_Ch_I_220', 'Chinchilla spp. A1', NULL, 'Chinchillas', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (221, 'An_Du_I_221', 'Dugong dugon', NULL, 'Dugong', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (222, 'An_Tr_I_222', 'Trichechus inunguis', NULL, 'Lamantins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (223, 'An_Tr_I_223', 'Trichechus manatus', NULL, 'Lamantins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (224, 'An_Tr_I_224', 'Trichechus senegalensis', NULL, 'Lamantins', 'Animal', 'I', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (225, 'An_An_I_225', 'Anas aucklandica', NULL, 'Canards, oies, cygnes, etc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (226, 'An_An_I_226', 'Anas chlorotis', NULL, 'Canards, oies, cygnes, etc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (227, 'An_An_I_227', 'Anas laysanensis', NULL, 'Canards, oies, cygnes, etc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (228, 'An_An_I_228', 'Anas nesiotis', NULL, 'Canards, oies, cygnes, etc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (229, 'An_As_I_229', 'Asarcornis scutulata', NULL, 'Canards, oies, cygnes, etc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (230, 'An_Br_I_230', 'Branta sandvicensis', NULL, 'Canards, oies, cygnes, etc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (231, 'An_Gl_I_231', 'Glaucis dohrnii', NULL, 'Colibris', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (232, 'An_La_I_232', 'Larus relictus', NULL, 'Mouette relique', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (233, 'An_Nu_I_233', 'Numenius borealis', NULL, 'Courlis, chevalier tacheté', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (234, 'An_Nu_I_234', 'Numenius tenuirostris', NULL, 'Courlis, chevalier tacheté', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (235, 'An_Tr_I_235', 'Tringa guttifer', NULL, 'Courlis, chevalier tacheté', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (236, 'An_Ci_I_236', 'Ciconia boyciana', NULL, 'Cigognes, jabirus, marabout d\'Afrique, tantale blanc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (237, 'An_Ja_I_237', 'Jabiru mycteria', NULL, 'Cigognes, jabirus, marabout d\'Afrique, tantale blanc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (238, 'An_My_I_238', 'Mycteria cinerea', NULL, 'Cigognes, jabirus, marabout d\'Afrique, tantale blanc', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (239, 'An_Ge_I_239', 'Geronticus eremita', NULL, 'Ibis, spatule  blanche', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (240, 'An_Ni_I_240', 'Nipponia nippon', NULL, 'Ibis, spatule  blanche', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (241, 'An_Ca_I_241', 'Caloenas nicobarica', NULL, 'Pigeons, colombe poignardée, gouras, tourterelles', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (242, 'An_Du_I_242', 'Ducula mindorensis', NULL, 'Pigeons, colombe poignardée, gouras, tourterelles', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (243, 'An_Ac_I_243', 'Aceros nipalensis', NULL, 'Calaos', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (244, 'An_Bu_I_244', 'Buceros bicornis', NULL, 'Calaos', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (245, 'An_Rh_I_245', 'Rhinoplax vigil', NULL, 'Calaos', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (246, 'An_Rh_I_246', 'Rhyticeros subruficollis', NULL, 'Calaos', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (247, 'An_Aq_I_247', 'Aquila adalberti', NULL, 'Aigles, milan de Wilson, pygargues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (248, 'An_Aq_I_248', 'Aquila heliaca', NULL, 'Aigles, milan de Wilson, pygargues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (249, 'An_Ch_I_249', 'Chondrohierax wilsonii', NULL, 'Aigles, milan de Wilson, pygargues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (250, 'An_Ha_I_250', 'Haliaeetus albicilla', NULL, 'Aigles, milan de Wilson, pygargues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (251, 'An_Ha_I_251', 'Harpia harpyja', NULL, 'Aigles, milan de Wilson, pygargues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (252, 'An_Pi_I_252', 'Pithecophaga jefferyi', NULL, 'Aigles, milan de Wilson, pygargues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (253, 'An_Gy_I_253', 'Gymnogyps californianus', NULL, 'Vautours du Nouveau Monde', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (254, 'An_Vu_I_254', 'Vultur gryphus', NULL, 'Vautours du Nouveau Monde', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (255, 'An_Fa_I_255', 'Falco araeus', NULL, 'Faucons', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (256, 'An_Fa_I_256', 'Falco jugger', NULL, 'Faucons', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (257, 'An_Fa_I_257', 'Falco newtoni (Seulement la population des Seychelles; toutes les autres populations sont inscrites à l\'Annexe II)', NULL, 'Faucons', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (258, 'An_Fa_I_258', 'Falco peregrinus', NULL, 'Faucons', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (259, 'An_Fa_I_259', 'Falco punctatus', NULL, 'Faucons', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (260, 'An_Fa_I_260', 'Falco rusticolus', NULL, 'Faucons', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (261, 'An_Cr_I_261', 'Crax blumenbachii', NULL, 'Ortalides, hoccos, pénélopes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (262, 'An_Mi_I_262', 'Mitu mitu', NULL, 'Ortalides, hoccos, pénélopes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (263, 'An_Or_I_263', 'Oreophasis derbianus', NULL, 'Ortalides, hoccos, pénélopes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (264, 'An_Pe_I_264', 'Penelope albipennis', NULL, 'Ortalides, hoccos, pénélopes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (265, 'An_Pi_I_265', 'Pipile jacutinga', NULL, 'Ortalides, hoccos, pénélopes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (266, 'An_Pi_I_266', 'Pipile pipile', NULL, 'Ortalides, hoccos, pénélopes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (267, 'An_cr_I_267', 'crocephalon maleo', NULL, 'Mégapode maléo', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (268, 'An_Ca_I_268', 'Catreus wallichii', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (269, 'An_Co_I_269', 'Colinus virginianus ridgwayi', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (270, 'An_Cr_I_270', 'Crossoptilon crossoptilon', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (271, 'An_Cr_I_271', 'Crossoptilon mantchuricum', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (272, 'An_Lo_I_272', 'Lophophorus impejanus', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (273, 'An_Lo_I_273', 'Lophophorus lhuysii', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (274, 'An_Lo_I_274', 'Lophophorus sclateri', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (275, 'An_Lo_I_275', 'Lophura edwardsi', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (276, 'An_Lo_I_276', 'Lophura swinhoii', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (277, 'An_Po_I_277', 'Polyplectron napoleonis', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (278, 'An_Rh_I_278', 'Rheinardia ocellata', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (279, 'An_Sy_I_279', 'Syrmaticus ellioti', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (280, 'An_Sy_I_280', 'Syrmaticus humiae', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (281, 'An_Sy_I_281', 'Syrmaticus mikado', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (282, 'An_Te_I_282', 'Tetraogallus caspius', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (283, 'An_Te_I_283', 'Tetraogallus tibetanus', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (284, 'An_Tr_I_284', 'Tragopan blythii', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (285, 'An_Tr_I_285', 'Tragopan caboti', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (286, 'An_Tr_I_286', 'Tragopan melanocephalus', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (287, 'An_An_I_287', 'Antigone canadensis nesiotes', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (288, 'An_An_I_288', 'Antigone canadensis pulla', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (289, 'An_An_I_289', 'Antigone vipio', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (290, 'An_Ba_I_290', 'Balearica pavonina', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (291, 'An_Gr_I_291', 'Grus americana', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (292, 'An_Gr_I_292', 'Grus japonensis', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (293, 'An_Gr_I_293', 'Grus monacha', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (294, 'An_Gr_I_294', 'Grus nigricollis', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (295, 'An_Le_I_295', 'Leucogeranus leucogeranus', NULL, 'Grues', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (296, 'An_Ar_I_296', 'Ardeotis nigriceps', NULL, 'Outardes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (297, 'An_Ch_I_297', 'Chlamydotis macqueenii', NULL, 'Outardes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (298, 'An_Ch_I_298', 'Chlamydotis undulata', NULL, 'Outardes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (299, 'An_Ho_I_299', 'Houbaropsis bengalensis', NULL, 'Outardes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (300, 'An_Hy_I_300', 'Hypotaenidia sylvestris', NULL, 'Râle sylvestre', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (301, 'An_Rh_I_301', 'Rhynochetos jubatus', NULL, 'Kagou huppé', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (302, 'An_At_I_302', 'Atrichornis clamosus', NULL, 'Atrichorne bruyant', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (303, 'An_Co_I_303', 'Cotinga maculata', NULL, 'Cotingas, coqs-de-roche', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (304, 'An_Xi_I_304', 'Xipholena atropurpurea', NULL, 'Cotingas, coqs-de-roche', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (305, 'An_Ca_I_305', 'Carduelis cucullata', NULL, 'Chardonnerets, serins', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (306, 'An_Ps_I_306', 'Pseudochelidon sirintarae', NULL, 'Hirondelle à lunettes', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (307, 'An_Xa_I_307', 'Xanthopsar flavus', NULL, 'Arouge safran', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (308, 'An_Pi_I_308', 'Picathartes gymnocephalus', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (309, 'An_Pi_I_309', 'Picathartes oreas', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (310, 'An_Pi_I_310', 'Pitta gurneyi', NULL, 'Brèves', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (311, 'An_Pi_I_311', 'Pitta kochi', NULL, 'Brèves', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (312, 'An_Py_I_312', 'Pycnonotus zeylanicus', ' (Entrée en vigueur retardée de 12 mois, soit au 25 novembre 2023)', 'Bulbul à tête jaune', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (313, 'An_Le_I_313', 'Leucopsar rothschildi', NULL, 'Mainate religieux, Mainate de Rothschild', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (314, 'An_Zo_I_314', 'Zosterops albogularis', NULL, 'Zostérops à poitrine blanche', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (315, 'An_Fr_I_315', 'Fregata andrewsi', NULL, 'Frégate d\'Andrews', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (316, 'An_Pe_I_316', 'Pelecanus crispus', NULL, 'Pélican frisé', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (317, 'An_Pa_I_317', 'Papasula abbotti', NULL, 'Fou d\'Abbott', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (318, 'An_Dr_I_318', 'Dryocopus javensis richardsi', NULL, 'Pics', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (319, 'An_Po_I_319', 'Podilymbus gigas', NULL, 'Grèbe géant', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (320, 'An_Ca_I_320', 'Cacatua goffiniana', NULL, 'Cacatoès', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (321, 'An_Ca_I_321', 'Cacatua haematuropygia', NULL, 'Cacatoès', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (322, 'An_Ca_I_322', 'Cacatua moluccensis', NULL, 'Cacatoès', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (323, 'An_Ca_I_323', 'Cacatua sulphurea', NULL, 'Cacatoès', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (324, 'An_Pr_I_324', 'Probosciger aterrimus', NULL, 'Cacatoès', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (325, 'An_Eo_I_325', 'Eos histrio', NULL, 'Loris, loriquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (326, 'An_Vi_I_326', 'Vini ultramarina', NULL, 'Loris, loriquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (327, 'An_Am_I_327', 'Amazona arausiaca', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (328, 'An_Am_I_328', 'Amazona auropalliata', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (329, 'An_Am_I_329', 'Amazona barbadensis', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (330, 'An_Am_I_330', 'Amazona brasiliensis', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (331, 'An_Am_I_331', 'Amazona finschi', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (332, 'An_Am_I_332', 'Amazona guildingii', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (333, 'An_Am_I_333', 'Amazona imperialis', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (334, 'An_Am_I_334', 'Amazona leucocephala', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (335, 'An_Am_I_335', 'Amazona oratrix', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (336, 'An_Am_I_336', 'Amazona pretrei', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (337, 'An_Am_I_337', 'Amazona rhodocorytha', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (338, 'An_Am_I_338', 'Amazona tucumana', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (339, 'An_Am_I_339', 'Amazona versicolor', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (340, 'An_Am_I_340', 'Amazona vinacea', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (341, 'An_Am_I_341', 'Amazona viridigenalis', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (342, 'An_Am_I_342', 'Amazona vittata', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (343, 'An_An_I_343', 'Anodorhynchus spp.', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (344, 'An_Ar_I_344', 'Ara ambiguus', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (345, 'An_Ar_I_345', 'Ara glaucogularis', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (346, 'An_Ar_I_346', 'Ara macao', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (347, 'An_Ar_I_347', 'Ara militaris', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (348, 'An_Ar_I_348', 'Ara rubrogenys', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (349, 'An_Cy_I_349', 'Cyanopsitta spixii', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (350, 'An_Cy_I_350', 'Cyanoramphus cookii', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (351, 'An_Cy_I_351', 'Cyanoramphus forbesi', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (352, 'An_Cy_I_352', 'Cyanoramphus novaezelandiae', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (353, 'An_Cy_I_353', 'Cyanoramphus saisseti', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (354, 'An_Cy_I_354', 'Cyclopsitta diophthalma coxeni', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (355, 'An_Eu_I_355', 'Eunymphicus cornutus', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (356, 'An_Gu_I_356', 'Guarouba guarouba', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (357, 'An_Ne_I_357', 'Neophema chrysogaster', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (358, 'An_Og_I_358', 'Ognorhynchus icterotis', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (359, 'An_Pe_I_359', 'Pezoporus flaviventris', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (360, 'An_Pe_I_360', 'Pezoporus occidentalis', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (361, 'An_Pe_I_361', 'Pezoporus wallicus', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (362, 'An_Pi_I_362', 'Pionopsitta pileata', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (363, 'An_Pr_I_363', 'Primolius couloni', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (364, 'An_Pr_I_364', 'Primolius maracana', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (365, 'An_Ps_I_365', 'Psephotellus chrysopterygius', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (366, 'An_Ps_I_366', 'Psephotellus dissimilis', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (367, 'An_Ps_I_367', 'Psephotellus pulcherrimus', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (368, 'An_Ps_I_368', 'Psittacula echo', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (369, 'An_Ps_I_369', 'Psittacus erithacus', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (370, 'An_Py_I_370', 'Pyrrhura cruentata', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (371, 'An_Rh_I_371', 'Rhynchopsitta spp.', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (372, 'An_St_I_372', 'Strigops habroptilus', NULL, 'Amazones, aras, perruches, perroquets', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (373, 'An_Pt_I_373', 'Pterocnemia pennata ', '(Sauf la sous- espèce inscrite à l\'Annexe II)', 'Nandous', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (374, 'An_Sp_I_374', 'Spheniscus humboldti', NULL, 'Manchots', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (375, 'An_He_I_375', 'Heteroglaux blewitti', NULL, 'Chouettes, petit-duc géant', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (376, 'An_Mi_I_376', 'Mimizuku gurneyi', NULL, 'Chouettes, petit-duc géant', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (377, 'An_Ni_I_377', 'Ninox natalis', NULL, 'Chouettes, petit-duc géant', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (378, 'An_Ty_I_378', 'Tyto soumagnei', NULL, 'Chouettes, petit-duc géant', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (379, 'An_St_I_379', 'Struthio camelus', ' (Seulement les populations des pays suivants: Algérie, Burkina Faso, Cameroun, Mali, Mauritanie, Maroc, Niger, Nigéria, République centrafricaine, Sénégal, Soudan et Tchad; les autres populations ne sont pas inscrites aux annexes)', 'Autruche', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (380, 'An_Ti_I_380', 'Tinamus solitarius', NULL, 'Tinamou solitaire', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (381, 'An_Ph_I_381', 'Pharomachrus mocinno', NULL, 'Quetzal resplendissant', 'Animal', 'I', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (382, 'An_Al_I_382', 'Alligator sinensis', NULL, 'Alligators, caïmans', 'Animal', 'I', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (383, 'An_Ca_I_383', 'Caiman crocodilus apaporiensis', NULL, 'Alligators, caïmans', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (384, 'An_Ca_I_384', 'Caiman latirostris', '(Sauf les populations de l’Argentine et du BrésilA11 inscrites à l’Annexe II)', 'Alligators, caïmans', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (385, 'An_Me_I_385', 'Melanosuchus niger', ' (Sauf les populations du Brésil et de l’Équateur A12 inscrites à l’Annexe II)', 'Alligators, caïmans', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (386, 'An_Cr_I_386', 'Crocodylus acutus', ' (Sauf les populations de la Colombie [District de gestion intégrée des mangroves de la Baie de Cispata, Tinajones, La Balsa et régions voisines du département de Cordoba], de Cuba et du Mexique A13 inscrites à l’Annexe II)', 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (387, 'An_Cr_I_387', 'Crocodylus cataphractus', NULL, 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (388, 'An_Cr_I_388', 'Crocodylus intermedius', NULL, 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (389, 'An_Cr_I_389', 'Crocodylus mindorensis', NULL, 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (390, 'An_Cr_I_390', 'Crocodylus moreletii', '(Sauf les populations du Belize A14 et du Mexique inscrites à l’Annexe II)', 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (391, 'An_Cr_I_391', 'Crocodylus niloticus', ' (Sauf les populations de l’Afrique du Sud, du Botswana, de l’ÉgypteA15, de l’Éthiopie, du Kenya, de Madagascar, du Malawi, du Mozambique, de la Namibie, de l’Ouganda, de la République-Unie de TanzanieA16, de la Zambie et du Zimbabwe inscrites à l’Annexe II)', 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (392, 'An_Cr_I_392', 'Crocodylus palustris', NULL, 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (393, 'An_Cr_I_393', 'Crocodylus porosus', ' (Sauf les populations de l’Australie, de l’Indonésie, de la MalaisieA17, de la Papouasie-Nouvelle-Guinée et des Philippines [population des Îles de Palawan]A18, inscrites à l’Annexe II)', 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (394, 'An_Cr_I_394', 'Crocodylus rhombifer', NULL, 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (395, 'An_Cr_I_395', 'Crocodylus siamensis', NULL, 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (396, 'An_Os_I_396', 'Osteolaemus tetraspis', NULL, 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (397, 'An_To_I_397', 'Tomistoma schlegelii', NULL, 'Crocodiles', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (398, 'An_Ga_I_398', 'Gavialis gangeticus', NULL, 'Gavial du Gange', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (399, 'An_Sp_I_399', 'Sphenodon spp.', NULL, 'Tuatara', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (400, 'An_Ce_I_400', 'Ceratophora erdeleni', NULL, 'Lézards fouette-queue', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (401, 'An_Ce_I_401', 'Ceratophora karu', NULL, 'Lézards fouette-queue', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (402, 'An_Ce_I_402', 'Ceratophora tennentii', NULL, 'Lézards fouette-queue', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (403, 'An_Co_I_403', 'Cophotis ceylanica', NULL, 'Lézards fouette-queue', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (404, 'An_Co_I_404', 'Cophotis dumbara', NULL, 'Lézards fouette-queue', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (405, 'An_Ab_I_405', 'Abronia anzuetoi', NULL, 'Abronies', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (406, 'An_Ab_I_406', 'Abronia campbelli', NULL, 'Abronies', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (407, 'An_Ab_I_407', 'Abronia fimbriata', NULL, 'Abronies', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (408, 'An_Ab_I_408', 'Abronia frosti', NULL, 'Abronies', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (409, 'An_Ab_I_409', 'Abronia meledona', NULL, 'Abronies', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (410, 'An_Br_I_410', 'Brookesia perarmata', NULL, 'Caméléons', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (411, 'An_Cn_I_411', 'Cnemaspis psychedelica', NULL, 'Geckos', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (412, 'An_Go_I_412', 'Gonatodes daudini', NULL, 'Geckos', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (413, 'An_Ly_I_413', 'Lygodactylus williamsi', NULL, 'Geckos', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (414, 'An_He_I_414', 'Heloderma horridum charlesbogerti', NULL, 'Lézards venimeux', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (415, 'An_Br_I_415', 'Brachylophus spp.', NULL, 'Iguanes', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (416, 'An_Cy_I_416', 'Cyclura spp.', NULL, 'Iguanes', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (417, 'An_Ga_I_417', 'Gallotia simonyi', NULL, 'Lézards', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (418, 'An_Ti_I_418', 'Tiliqua adelaidensis', NULL, 'Scinque géant des îles Salomon', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (419, 'An_Va_I_419', 'Varanus bengalensis', NULL, 'Varans', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (420, 'An_Va_I_420', 'Varanus flavescens', NULL, 'Varans', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (421, 'An_Va_I_421', 'Varanus griseus', NULL, 'Varans', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (422, 'An_Va_I_422', 'Varanus komodoensis', NULL, 'Varans', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (423, 'An_Va_I_423', 'Varanus nebulosus', NULL, 'Varans', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (424, 'An_Sh_I_424', 'Shinisaurus crocodilurus', NULL, 'Lézard crocodile de Chine', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (425, 'An_Ac_I_425', 'Acrantophis spp.', NULL, 'Boas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (426, 'An_Bo_I_426', 'Boa constrictor occidentalis', NULL, 'Boas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (427, 'An_Ch_I_427', 'Chilabothrus monensis', NULL, 'Boas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (428, 'An_Ch_I_428', 'Chilabothrus subflavus', NULL, 'Boas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (429, 'An_Sa_I_429', 'Sanzinia madagascariensis', NULL, 'Boas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (430, 'An_Bo_I_430', 'Bolyeria multocarinata', NULL, 'Boas de l\'île Ronde', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (431, 'An_Ca_I_431', 'Casarea dussumieri', NULL, 'Boas de l\'île Ronde', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (432, 'An_Py_I_432', 'Python molurus', NULL, 'Pythons', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (433, 'An_Ps_I_433', 'Pseudemydura umbrina', NULL, 'Tortues à col court', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (434, 'An_CH_I_434', 'CHELONIIDAE spp.', NULL, 'Tortues marines', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (435, 'An_De_I_435', 'Dermochelys coriacea', NULL, 'Tortue luth', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (436, 'An_Gl_I_436', 'Glyptemys muhlenbergii', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (437, 'An_Te_I_437', 'Terrapene coahuila', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (438, 'An_Ba_I_438', 'Batagur affinis', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (439, 'An_Ba_I_439', 'Batagur baska', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (440, 'An_Ba_I_440', 'Batagur kachuga', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (441, 'An_Cu_I_441', 'Cuora bourreti', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (442, 'An_Cu_I_442', 'Cuora galbinifrons', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (443, 'An_Cu_I_443', 'Cuora picturata', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (444, 'An_Ge_I_444', 'Geoclemys hamiltonii', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (445, 'An_Ma_I_445', 'Mauremys annamensis', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (446, 'An_Me_I_446', 'Melanochelys tricarinata', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (447, 'An_Mo_I_447', 'Morenia ocellata', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (448, 'An_Pa_I_448', 'Pangshura tecta', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (449, 'An_Ki_I_449', 'Kinosternon cora', NULL, 'Kinosternidés', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (450, 'An_Ki_I_450', 'Kinosternon vogti', NULL, 'Kinosternidés', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (451, 'An_PL_I_451', 'PLATYSTERNIDAE spp.', NULL, 'Tortues à grosse  tête', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (452, 'An_As_I_452', 'Astrochelys radiata', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (453, 'An_As_I_453', 'Astrochelys yniphora', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (454, 'An_Ch_I_454', 'Chelonoidis niger', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (455, 'An_Ge_I_455', 'Geochelone elegans', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (456, 'An_Ge_I_456', 'Geochelone platynota', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (457, 'An_Go_I_457', 'Gopherus flavomarginatus', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (458, 'An_Ma_I_458', 'Malacochersus tornieri', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (459, 'An_Ps_I_459', 'Psammobates geometricus', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (460, 'An_Py_I_460', 'Pyxis arachnoides', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (461, 'An_Py_I_461', 'Pyxis planicauda', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (462, 'An_Te_I_462', 'Testudo kleinmanni', NULL, 'Tortues terrestres', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (463, 'An_Ap_I_463', 'Apalone spinifera atra', NULL, 'Tortues molles, trionyx', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (464, 'An_Ch_I_464', 'Chitra chitra', NULL, 'Tortues molles, trionyx', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (465, 'An_Ch_I_465', 'Chitra vandijki', NULL, 'Tortues molles, trionyx', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (466, 'An_Ni_I_466', 'Nilssonia gangetica', NULL, 'Tortues molles, trionyx', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (467, 'An_Ni_I_467', 'Nilssonia hurum', NULL, 'Tortues molles, trionyx', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (468, 'An_Ni_I_468', 'Nilssonia leithii', NULL, 'Tortues molles, trionyx', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (469, 'An_Ni_I_469', 'Nilssonia nigricans', NULL, 'Tortues molles, trionyx', 'Animal', 'I', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (470, 'An_Al_I_470', 'Altiphrynoides spp.', NULL, 'Crapauds vivipares, grenouille de Zetek, crapauds, nectophrynoïdes', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (471, 'An_At_I_471', 'Atelopus zeteki', NULL, 'Crapauds vivipares, grenouille de Zetek, crapauds, nectophrynoïdes', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (472, 'An_In_I_472', 'Incilius periglenes', NULL, 'Crapauds vivipares, grenouille de Zetek, crapauds, nectophrynoïdes', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (473, 'An_Ne_I_473', 'Nectophrynoides spp.', NULL, 'Crapauds vivipares, grenouille de Zetek, crapauds, nectophrynoïdes', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (474, 'An_Ni_I_474', 'Nimbaphrynoides spp.', NULL, 'Crapauds vivipares, grenouille de Zetek, crapauds, nectophrynoïdes', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (475, 'An_Sc_I_475', 'Sclerophrys channingi', NULL, 'Crapauds vivipares, grenouille de Zetek, crapauds, nectophrynoïdes', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (476, 'An_Sc_I_476', 'Sclerophrys superciliaris', NULL, 'Crapauds vivipares, grenouille de Zetek, crapauds, nectophrynoïdes', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (477, 'An_Te_I_477', 'Telmatobius culeus', NULL, 'Grenouille géante du lac Titicaca', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (478, 'An_An_I_478', 'Andrias spp.', NULL, 'Ménopome et salamandres géantes', 'Animal', 'I', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (479, 'An_PR_I_479', 'PRISTIDAE spp.', NULL, 'Poissons-scies', 'Animal', 'I', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (480, 'An_Ac_I_480', 'Acipenser brevirostrum', NULL, 'Esturgeons', 'Animal', 'I', 'NON', 21, NULL);
INSERT INTO `cites_permisespece` VALUES (481, 'An_Ch_I_481', 'Chasmistes cujus', NULL, 'Cui-ui', 'Animal', 'I', 'NON', 21, NULL);
INSERT INTO `cites_permisespece` VALUES (482, 'An_Pr_I_482', 'Probarbus jullieni', NULL, 'Barbu aveugle, barbeau de Julien', 'Animal', 'I', 'NON', 21, NULL);
INSERT INTO `cites_permisespece` VALUES (483, 'An_Sc_I_483', 'Scleropages formosus', NULL, 'Scléropage d\'Asie, arowana', 'Animal', 'I', 'NON', 21, NULL);
INSERT INTO `cites_permisespece` VALUES (484, 'An_To_I_484', 'Totoaba macdonaldi', NULL, 'Acoupa de MacDonald', 'Animal', 'I', 'NON', 21, NULL);
INSERT INTO `cites_permisespece` VALUES (485, 'An_Pa_I_485', 'Pangasianodon gigas', NULL, 'Silure de verre géant', 'Animal', 'I', 'NON', 21, NULL);
INSERT INTO `cites_permisespece` VALUES (486, 'An_La_I_486', 'Latimeria spp.', NULL, 'Coelacanthes', 'Animal', 'I', 'NON', 11, NULL);
INSERT INTO `cites_permisespece` VALUES (487, 'An_Ac_I_487', 'Achillides chikae chikae', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'I', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (488, 'An_Ac_I_488', 'Achillides chikae hermeli', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'I', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (489, 'An_Or_I_489', 'Ornithoptera alexandrae', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'I', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (490, 'An_Pa_I_490', 'Papilio homerus', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'I', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (491, 'An_Pa_I_491', 'Parides burchellanus', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'I', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (492, 'An_Co_I_492', 'Conradilla caelata', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (493, 'An_Dr_I_493', 'Dromus dromas', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (494, 'An_Ep_I_494', 'Epioblasma curtisi', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (495, 'An_Ep_I_495', 'Epioblasma florentina', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (496, 'An_Ep_I_496', 'Epioblasma sampsonii', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (497, 'An_Ep_I_497', 'Epioblasma sulcata perobliqua', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (498, 'An_Ep_I_498', 'Epioblasma torulosa gubernaculum', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (499, 'An_Ep_I_499', 'Epioblasma torulosa torulosa', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (500, 'An_Ep_I_500', 'Epioblasma turgidula', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (501, 'An_Ep_I_501', 'Epioblasma walkeri', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (502, 'An_Fu_I_502', 'Fusconaia cuneolus', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (503, 'An_Fu_I_503', 'Fusconaia edgariana', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (504, 'An_La_I_504', 'Lampsilis higginsii', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (505, 'An_La_I_505', 'Lampsilis orbiculata orbiculata', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (506, 'An_La_I_506', 'Lampsilis satur', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (507, 'An_La_I_507', 'Lampsilis virescens', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (508, 'An_Pl_I_508', 'Plethobasus cicatricosus', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (509, 'An_Pl_I_509', 'Plethobasus cooperianus', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (510, 'An_Pl_I_510', 'Pleurobema plenum', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (511, 'An_Po_I_511', 'Potamilus capax', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (512, 'An_Qu_I_512', 'Quadrula intermedia', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (513, 'An_Qu_I_513', 'Quadrula sparsa', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (514, 'An_To_I_514', 'Toxolasma cylindrella', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (515, 'An_Un_I_515', 'Unio nickliniana', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (516, 'An_Un_I_516', 'Unio tampicoensis tecomatensis', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (517, 'An_Vi_I_517', 'Villosa trabalis', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'I', 'NON', 15, NULL);
INSERT INTO `cites_permisespece` VALUES (518, 'An_Ac_I_518', 'Achatinella spp.', NULL, 'Achatinidés', 'Animal', 'I', 'NON', 17, NULL);
INSERT INTO `cites_permisespece` VALUES (519, 'An_Po_I_519', 'Polymita spp.', NULL, 'Polymita', 'Animal', 'I', 'NON', 17, NULL);
INSERT INTO `cites_permisespece` VALUES (520, 'Ve_Ag_I_520', 'Agave parviflora', NULL, 'Agaves', 'Vegetal', 'I', 'NON', 19, NULL);
INSERT INTO `cites_permisespece` VALUES (521, 'Ve_Pa_I_521', 'Pachypodium baronii', NULL, 'Pachypodes, hoodias', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (522, 'Ve_Pa_I_522', 'Pachypodium decaryi', NULL, 'Pachypodes, hoodias', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (523, 'Ve_Pa_I_523', 'Pachypodium windsorii', NULL, 'Pachypodes, hoodias', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (524, 'Ve_Ar_I_524', 'Araucaria araucana', NULL, 'Désespoir du singe, pin du Chili, araucaria du Chili', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (525, 'Ve_Ar_I_525', 'Ariocarpus spp.', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (526, 'Ve_As_I_526', 'Astrophytum asterias', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (527, 'Ve_Az_I_527', 'Aztekium ritteri', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (528, 'Ve_Co_I_528', 'Coryphantha werdermannii', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (529, 'Ve_Di_I_529', 'Discocactus spp.', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (530, 'Ve_Ec_I_530', 'Echinocereus ferreiranus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (531, 'Ve_ss_I_531', 'ssp. lindsayorum', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (532, 'Ve_Ec_I_532', 'Echinocereus schmollii', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (533, 'Ve_Es_I_533', 'Escobaria minima', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (534, 'Ve_Es_I_534', 'Escobaria sneedii', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (535, 'Ve_Ma_I_535', 'Mammillaria pectinifera', '{Inclutssp. solisioides}', 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (536, 'Ve_Me_I_536', 'Melocactus conoideus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (537, 'Ve_Me_I_537', 'Melocactus deinacanthus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (538, 'Ve_Me_I_538', 'Melocactus glaucescens', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (539, 'Ve_Me_I_539', 'Melocactus paucispinus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (540, 'Ve_Ob_I_540', 'Obregonia denegrii', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (541, 'Ve_Pa_I_541', 'Pachycereus militaris', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (542, 'Ve_Pe_I_542', 'Pediocactus bradyi', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (543, 'Ve_Pe_I_543', 'Pediocactus knowltonii', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (544, 'Ve_Pe_I_544', 'Pediocactus paradinei', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (545, 'Ve_Pe_I_545', 'Pediocactus peeblesianus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (546, 'Ve_Pe_I_546', 'Pediocactus sileri', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (547, 'Ve_Pe_I_547', 'Pelecyphora spp.', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (548, 'Ve_Sc_I_548', 'Sclerocactus blainei', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (549, 'Ve_Sc_I_549', 'Sclerocactus brevihamatus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (550, 'Ve_ss_I_550', 'ssp. tobuschii', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (551, 'Ve_Sc_I_551', 'Sclerocactus brevispinus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (552, 'Ve_Sc_I_552', 'Sclerocactus cloverae', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (553, 'Ve_Sc_I_553', 'Sclerocactus erectocentrus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (554, 'Ve_Sc_I_554', 'Sclerocactus glaucus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (555, 'Ve_Sc_I_555', 'Sclerocactus mariposensis', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (556, 'Ve_Sc_I_556', 'Sclerocactus mesae-verdae', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (557, 'Ve_Sc_I_557', 'Sclerocactus nyensis', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (558, 'Ve_Sc_I_558', 'Sclerocactus papyracanthus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (559, 'Ve_Sc_I_559', 'Sclerocactus pubispinus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (560, 'Ve_Sc_I_560', 'Sclerocactus sileri', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (561, 'Ve_Sc_I_561', 'Sclerocactus wetlandicus', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (562, 'Ve_Sc_I_562', 'Sclerocactus wrightiae', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (563, 'Ve_St_I_563', 'Strombocactus spp.', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (564, 'Ve_Tu_I_564', 'Turbinicarpus spp.', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (565, 'Ve_Ue_I_565', 'Uebelmannia spp.', NULL, 'Cactus', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (566, 'Ve_Sa_I_566', 'Saussurea costus', NULL, 'Saussuréa, kuth', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (567, 'Ve_Fi_I_567', 'Fitzroya cupressoides', NULL, 'Cyprès', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (568, 'Ve_Pi_I_568', 'Pilgerodendron uviferum', NULL, 'Cyprès', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (569, 'Ve_Cy_I_569', 'Cycas beddomei', NULL, 'Cycadales', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (570, 'Ve_Eu_I_570', 'Euphorbia ambovombensis', NULL, 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (571, 'Ve_Eu_I_571', 'Euphorbia capsaintemariensis', NULL, 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (572, 'Ve_Eu_I_572', 'Euphorbia cremersii', '{Inclut forma viridifolia et var. rakotozafyi}', 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (573, 'Ve_Eu_I_573', 'Euphorbia cylindrifolia', '{Inclut ssp. tuberifera}', 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (574, 'Ve_Eu_I_574', 'Euphorbia decaryi', '{Inclut vars. ampanihyensis, robinsonii et spirosticha}', 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (575, 'Ve_Eu_I_575', 'Euphorbia francoisii', NULL, 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (576, 'Ve_Eu_I_576', 'Euphorbia moratii', '{Inclut vars. antsingiensis, bemarahensis et multiflora}', 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (577, 'Ve_Eu_I_577', 'Euphorbia parvicyathophora', NULL, 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (578, 'Ve_Eu_I_578', 'Euphorbia quartziticola', NULL, 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (579, 'Ve_Eu_I_579', 'Euphorbia tulearensis', NULL, 'Euphorbes', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (580, 'Ve_Fo_I_580', 'Fouquieria fasciculata', NULL, 'Fouquerias', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (581, 'Ve_Fo_I_581', 'Fouquieria purpusii', NULL, 'Fouquerias', 'Vegetal', 'I', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (582, 'Ve_Da_I_582', 'Dalbergia nigra', NULL, 'Afrormosia,', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (583, 'Ve_Da_I_583', 'Dalbergia nigra', NULL, 'bois de rose, palissandre, santal, ', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (584, 'Ve_Al_I_584', 'Aloe albida', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (585, 'Ve_Al_I_585', 'Aloe albiflora', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (586, 'Ve_Al_I_586', 'Aloe alfredii', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (587, 'Ve_Al_I_587', 'Aloe bakeri', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (588, 'Ve_Al_I_588', 'Aloe bellatula', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (589, 'Ve_Al_I_589', 'Aloe calcairophila', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (590, 'Ve_Al_I_590', 'Aloe compressa', '{Inclut vars. paucituberculata, rugosquamosa et schistophila}', 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (591, 'Ve_Al_I_591', 'Aloe delphinensis', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (592, 'Ve_Al_I_592', 'Aloe descoingsii', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (593, 'Ve_Al_I_593', 'Aloe fragilis', NULL, 'Aloès', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (594, 'Ve_Al_I_594', 'Aloe haworthioides', '{Inclut var. aurantiaca}', 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (595, 'Ve_Al_I_595', 'Aloe helenae', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (596, 'Ve_Al_I_596', 'Aloe laeta', '{Inclut var. maniaensis}', 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (597, 'Ve_Al_I_597', 'Aloe parallelifolia', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (598, 'Ve_Al_I_598', 'Aloe parvula', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (599, 'Ve_Al_I_599', 'Aloe pillansii', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (600, 'Ve_Al_I_600', 'Aloe polyphylla', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (601, 'Ve_Al_I_601', 'Aloe rauhii', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (602, 'Ve_Al_I_602', 'Aloe suzannae', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (603, 'Ve_Al_I_603', 'Aloe versicolor', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (604, 'Ve_Al_I_604', 'Aloe vossii', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'I', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (605, 'Ve_Ne_I_605', 'Nepenthes khasiana', NULL, 'Népenthès (Ancien Monde)', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (606, 'Ve_Ne_I_606', 'Nepenthes rajah', NULL, 'Népenthès (Ancien Monde)', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (607, 'Ve_Ae_I_607', 'Aerangis ellisii', NULL, 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (608, 'Ve_Ca_I_608', 'Cattleya jongheana', 'P4', 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (609, 'Ve_Ca_I_609', 'Cattleya lobata', 'P4', 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (610, 'Ve_De_I_610', 'Dendrobium cruentum', 'P4', 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (611, 'Ve_Me_I_611', 'Mexipedium xerophyticum', 'P4', 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (612, 'Ve_Pa_I_612', 'Paphiopedilum spp.', 'P4', 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (613, 'Ve_Pe_I_613', 'Peristeria elata', 'P4', 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (614, 'Ve_Ph_I_614', 'Phragmipedium spp.', 'P4', 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (615, 'Ve_Re_I_615', 'Renanthera imschootiana', 'P4', 'Orchidées', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (616, 'Ve_Dy_I_616', 'Dypsis decipiens', NULL, 'Palmiers', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (617, 'Ve_Ab_I_617', 'Abies guatemalensis', NULL, 'Sapins et pins', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (618, 'Ve_Po_I_618', 'Podocarpus parlatorei', NULL, 'Podocarpes', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (619, 'Ve_Ba_I_619', 'Balmea stormiae', NULL, 'Podocarpes', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (620, 'Ve_Sa_I_620', 'Sarracenia oreophila', NULL, 'Sarracéniacées (Ancien Monde)', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (621, 'Ve_Sa_I_621', 'Sarracenia rubra ssp. alabamensis', NULL, 'Sarracéniacées (Ancien Monde)', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (622, 'Ve_St_I_622', 'Stangeria eriopus', NULL, 'Stangeriacée', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (623, 'Ve_Ce_I_623', 'Ceratozamia spp.', NULL, 'Cycadales', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (624, 'Ve_En_I_624', 'Encephalartos spp.', NULL, 'Cycadales', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (625, 'Ve_Mi_I_625', 'Microcycas calocoma', NULL, 'Cycadales', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (626, 'Ve_Za_I_626', 'Zamia restrepoi', NULL, 'Cycadales', 'Vegetal', 'I', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (627, 'An_Am_II_627', 'Ammotragus lervia', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (628, 'An_Bu_II_628', 'Budorcas taxicolor', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (629, 'An_Ca_II_629', 'Capra caucasica', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (630, 'An_Ce_II_630', 'Cephalophus brookei', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (631, 'An_Ce_II_631', 'Cephalophus dorsalis', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (632, 'An_Ce_II_632', 'Cephalophus ogilbyi', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (633, 'An_Ce_II_633', 'Cephalophus silvicultor', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (634, 'An_Ce_II_634', 'Cephalophus zebra', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (635, 'An_Da_II_635', 'Damaliscus pygargus pygargus', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (636, 'An_Ko_II_636', 'Kobus leche', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (637, 'An_Ov_II_637', 'Ovis ammon', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (638, 'An_Ov_II_638', 'Ovis arabica', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (639, 'An_Ov_II_639', 'Ovis bochariensis', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (640, 'An_Ov_II_640', 'Ovis canadensis (Seulement la population du Mexique; aucune autre population n\'est inscrite aux annexes)', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (641, 'An_Ov_II_641', 'Ovis collium', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (642, 'An_Ov_II_642', 'Ovis cycloceros', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (643, 'An_Ov_II_643', 'Ovis darwini', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (644, 'An_Ov_II_644', 'Ovis jubata', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (645, 'An_Ov_II_645', 'Ovis karelini', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (646, 'An_Ov_II_646', 'Ovis polii', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (647, 'An_Ov_II_647', 'Ovis punjabiensis', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (648, 'An_Ov_II_648', 'Ovis severtzovi', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (649, 'An_Ph_II_649', 'Philantomba maxwelli', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (650, 'An_Ph_II_650', 'Philantomba monticola', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (651, 'An_Ru_II_651', 'Rupicapra pyrenaica ornata', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (652, 'An_Sa_II_652', 'Saiga borealis A2', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (653, 'An_Sa_II_653', 'Saiga tatarica A2', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (654, 'An_La_II_654', 'Lama guanicoe', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (655, 'An_Vi_II_655', 'Vicugna vicugna  ', 'A3 (Seulement les populations de l\'Argentine [populations des provinces de Catamarca, Jujuy, et Salta et populations semi captives des provinces de Catamarca, La Rioja, Jujuy, Salta et San Juan], du Chili [populations de la région d\'Arica et Parinacota et de la région de Tarapacá], de l\'Equateur, de l\'État plurinational de Bolivie et du Pérou; toutes les autres populations sont inscrites à l\'Annexe I)', 'Antilopes, bovins, gazelles, chèvres, mouflons,', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (656, 'An_Ce_II_656', 'Cervus elaphus bactrianus', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (657, 'An_Pu_II_657', 'Pudu mephistophiles', NULL, 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (658, 'An_Gi_II_658', 'Giraffa camelopardalis', NULL, 'Giraffes', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (659, 'An_He_II_659', 'Hexaprotodon liberiensis', NULL, 'Hippopotames', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (660, 'An_Hi_II_660', 'Hippopotamus amphibius', NULL, 'Hippopotames', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (661, 'An_TA_II_661', 'TAYASSUIDAE spp.', ' (Sauf les espèces inscrites à l\'Annexe I et les populations de Pecari tajacu des Etats-Unis d\'Amérique et du Mexique, qui ne sont pas inscrites aux annexes)', 'Pécaris', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (662, 'An_Ca_II_662', 'Canis lupus ', '(Sauf les populations du Bhoutan, de l\'Inde, du Népal et du Pakistan, qui sont inscrites à l\'Annexe I) {Exclut la forme domestiquée et le dingo, référencés comme Canis lupus familiaris et Canis lupus dingo, qui ne sont pas soumis aux dispositions de la Convention}', 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (663, 'An_Ce_II_663', 'Cerdocyon thous', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (664, 'An_Ch_II_664', 'Chrysocyon brachyurus', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (665, 'An_Cu_II_665', 'Cuon alpinus', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (666, 'An_Ly_II_666', 'Lycalopex culpaeus', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (667, 'An_Ly_II_667', 'Lycalopex fulvipes', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (668, 'An_Ly_II_668', 'Lycalopex griseus', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (669, 'An_Ly_II_669', 'Lycalopex gymnocercus', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (670, 'An_Vu_II_670', 'Vulpes cana', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (671, 'An_Vu_II_671', 'Vulpes zerda', NULL, 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (672, 'An_Cr_II_672', 'Cryptoprocta ferox', NULL, 'Fossa, falanouc, civette malgache', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (673, 'An_Eu_II_673', 'Eupleres goudotii', NULL, 'Fossa, falanouc, civette malgache', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (674, 'An_Fo_II_674', 'Fossa fossana', NULL, 'Fossa, falanouc, civette malgache', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (675, 'An_FE_II_675', 'FELIDAE spp.', ' A1 A4 (Sauf les espèces inscrites à l\'Annexe I', 'Félins', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (676, 'An_Co_II_676', 'Conepatus humboldtii', NULL, 'Moufette de Patagonie', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (677, 'An_LU_II_677', 'LUTRINAE spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Loutres, blaireaux, martres, belettes, etc.', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (678, 'An_Ar_II_678', 'Arctocephalus spp. (Sauf l\'espèce inscrite à l\'Annexe I)', NULL, 'Arctocéphales', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (679, 'An_Mi_II_679', 'Mirounga leonina', NULL, 'Éléphant de mer du sud', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (680, 'An_UR_II_680', 'URSIDAE spp', '. (Sauf les espèces  inscrites à l\'Annexe I)', 'Ours, panda géant', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (681, 'An_Cy_II_681', 'Cynogale bennettii', NULL, 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (682, 'An_He_II_682', 'Hemigalus derbyanus', NULL, 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (683, 'An_Pr_II_683', 'Prionodon linsang', NULL, 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (684, 'An_CE_II_684', 'CETACEA spp. A6 ', '(Sauf les espèces  inscrites à l\'Annexe I)', 'Cétacés', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (685, 'An_Ac_II_685', 'Acerodon spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Roussettes, renards- volants', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (686, 'An_Pt_II_686', 'Pteropus spp. ', 'Sauf les espèces inscrites à l\'Annexe I et Pteropus brunneus qui n’est pas inscrite aux annexes)', 'Roussettes, renards- volants', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (687, 'An_Ch_II_687', 'Chaetophractus nationi A7', NULL, 'Tatous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (688, 'An_De_II_688', 'Dendrolagus inustus', NULL, 'Kangourous, wallabies', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (689, 'An_De_II_689', 'Dendrolagus ursinus', NULL, 'Kangourous, wallabies', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (690, 'An_Ph_II_690', 'Phalanger intercastellanus', NULL, 'Couscous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (691, 'An_Ph_II_691', 'Phalanger mimicus', NULL, 'Couscous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (692, 'An_Ph_II_692', 'Phalanger orientalis', NULL, 'Couscous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (693, 'An_Sp_II_693', 'Spilocuscus kraemeri', NULL, 'Couscous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (694, 'An_Sp_II_694', 'Spilocuscus maculatus', NULL, 'Couscous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (695, 'An_Sp_II_695', 'Spilocuscus papuensis', NULL, 'Couscous', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (696, 'An_Za_II_696', 'Zaglossus spp.', NULL, 'Echidnés', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (697, 'An_Eq_II_697', 'Equus kiang', NULL, 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (698, 'An_Eq_II_698', 'Equus zebra hartmannae', NULL, 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (699, 'An_Eq_II_699', 'Equus zebra zebra', NULL, 'Ânes sauvages, zèbres, onagre, cheval de Przewalski', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (700, 'An_Ce_II_700', 'Ceratotherium simum simum', '(Seulement les populations d’Afrique du SudA8, d’EswatiniA8 et de la NamibieA9; toutes les autres populations sont inscrites à l\'Annexe I)', 'Rhinocéros', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (701, 'An_Ta_II_701', 'Tapirus terrestris', NULL, 'Tapirs', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (702, 'An_Ma_II_702', 'Manis spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Pangolins', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (703, 'An_Br_II_703', 'Bradypus pygmaeus', NULL, 'Paresseux tridactyle', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (704, 'An_Br_II_704', 'Bradypus variegatus', NULL, NULL, 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (705, 'An_My_II_705', 'Myrmecophaga tridactyla', NULL, 'Tamanoirs', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (706, 'An_PR_II_706', 'PRIMATES spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Primates', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (707, 'An_Lo_II_707', 'Loxodonta africana ', 'A10 (Seulement les populations de l\'Afrique du Sud, du Botswana, de la Namibie et du Zimbabwe; toutes les autres populations sont inscrites à l\'Annexe I)', 'Elephants', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (708, 'An_Le_II_708', 'Leporillus conditor', NULL, 'Souris, rats', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (709, 'An_Ps_II_709', 'Pseudomys fieldi', NULL, 'Souris, rats', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (710, 'An_Xe_II_710', 'Xeromys myoides', NULL, 'Souris, rats', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (711, 'An_Zy_II_711', 'Zyzomys pedunculatus', NULL, 'Souris, rats', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (712, 'An_Cy_II_712', 'Cynomys mexicanus', NULL, 'Écureuils terrestres, écureuils arboricoles', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (713, 'An_Ra_II_713', 'Ratufa spp.', NULL, 'Écureuils terrestres, écureuils arboricoles', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (714, 'An_SC_II_714', 'SCANDENTIA spp.', NULL, 'Tupaies', 'Animal', 'II', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (715, 'An_An_II_715', 'Anas bernieri', NULL, 'Canards, oies, cygnes, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (716, 'An_An_II_716', 'Anas formosa', NULL, 'Canards, oies, cygnes, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (717, 'An_Br_II_717', 'Branta canadensis leucopareia', NULL, 'Canards, oies, cygnes, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (718, 'An_Br_II_718', 'Branta ruficollis', NULL, 'Canards, oies, cygnes, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (719, 'An_Co_II_719', 'Coscoroba coscoroba', NULL, 'Canards, oies, cygnes, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (720, 'An_Cy_II_720', 'Cygnus melancoryphus', NULL, 'Canards, oies, cygnes, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (721, 'An_De_II_721', 'Dendrocygna arborea', NULL, 'Canards, oies, cygnes, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (722, 'An_Ox_II_722', 'Oxyura leucocephala', NULL, 'Rhodonessa caryophyllacea', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (723, 'An_Sa_II_723', 'Sarkidiornis melanotos', NULL, 'Rhodonessa caryophyllacea', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (724, 'An_TR_II_724', 'TROCHILIDAE spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Colibris', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (725, 'An_PH_II_725', 'PHOENICOPTERIDAE spp.', NULL, 'Bec-en-sabot', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (726, 'An_Eu_II_726', 'Eudocimus ruber', NULL, 'Ibis, spatule  blanche', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (727, 'An_Ge_II_727', 'Geronticus calvus', NULL, 'Ibis, spatule  blanche', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (728, 'An_Pl_II_728', 'Platalea leucorodia', NULL, 'Ibis, spatule  blanche', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (729, 'An_Ga_II_729', 'Gallicolumba luzonica', NULL, 'Pigeons, colombe poignardée, gouras, tourterelles', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (730, 'An_Go_II_730', 'Goura spp.', NULL, 'Pigeons, colombe poignardée, gouras, tourterelles', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (732, 'An_Ac_II_732', 'Aceros spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Calaos', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (733, 'An_An_II_733', 'Anorrhinus spp.', NULL, 'Calaos', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (734, 'An_An_II_734', 'Anthracoceros spp.', NULL, 'Calaos', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (735, 'An_Be_II_735', 'Berenicornis spp.', NULL, 'Calaos', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (736, 'An_Bu_II_736', 'Buceros spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Calaos', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (737, 'An_Pe_II_737', 'Penelopides spp.', NULL, 'Calaos', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (738, 'An_Rh_II_738', 'Rhyticeros spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Calaos', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (739, 'An_Ta_II_739', 'Tauraco spp.', NULL, 'Touracos', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (740, 'An_FA_II_740', 'FALCONIFORMES spp.', '(Sauf les espèces inscrites aux Annexes I and III, ainsi que Caracara lutosa, Cathartes aura, Cathartes burrovianus, Cathartes melambrotus et Coragyps atratus qui ne sont pas inscrites aux annexes)', 'Aigles, faucons, éperviers, vautours', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (741, 'An_Ar_II_741', 'Argusianus argus', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (742, 'An_Ga_II_742', 'Gallus sonneratii', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (743, 'An_It_II_743', 'Ithaginis cruentus', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (744, 'An_Pa_II_744', 'Pavo muticus', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (745, 'An_Po_II_745', 'Polyplectron bicalcaratum', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (746, 'An_Po_II_746', 'Polyplectron germaini', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (747, 'An_Po_II_747', 'Polyplectron malacense', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (748, 'An_Po_II_748', 'Polyplectron schleiermacheri', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (749, 'An_Sy_II_749', 'Syrmaticus reevesii', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (750, 'An_Ty_II_750', 'Tympanuchus cupido attwateri', NULL, 'Mégapode maléo', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (751, 'An_OT_II_751', 'OTIDIDAE spp. (Sauf les espèces inscrites à l\'Annexe I)', NULL, 'Grues', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (752, 'An_Ru_II_752', 'Rupicola spp.', NULL, 'Cotingas, coqs-de-roche', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (753, 'An_Gu_II_753', 'Gubernatrix cristata', NULL, 'Cardinal vert, paroares, calliste superbe', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (754, 'An_Pa_II_754', 'Paroaria capitata', NULL, 'Cardinal vert, paroares, calliste superbe', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (755, 'An_Pa_II_755', 'Paroaria coronata', NULL, 'Cardinal vert, paroares, calliste superbe', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (756, 'An_Ta_II_756', 'Tangara fastuosa', NULL, 'Cardinal vert, paroares, calliste superbe', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (757, 'An_Am_II_757', 'Amandava formosa', NULL, 'Amadine cou-coupé, astrilds, amarantes, capucins, bengalis, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (758, 'An_Lo_II_758', 'Lonchura oryzivora', NULL, 'Amadine cou-coupé, astrilds, amarantes, capucins, bengalis, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (759, 'An_Po_II_759', 'Poephila cincta cincta', NULL, 'Amadine cou-coupé, astrilds, amarantes, capucins, bengalis, etc.', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (760, 'An_Ca_II_760', 'Carduelis yarrellii', NULL, 'Chardonnerets, serins', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (761, 'An_Li_II_761', 'Lichenostomus melanops cassidix', NULL, 'Méliphage cornu', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (762, 'An_Co_II_762', 'Copsychus malabaricus', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (763, 'An_Cy_II_763', 'Cyornis ruckii', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (764, 'An_Da_II_764', 'Dasyornis broadbenti litoralis', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (765, 'An_Da_II_765', 'Dasyornis longirostris', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (766, 'An_Ga_II_766', 'Garrulax canorus', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (767, 'An_Ga_II_767', 'Garrulax taewanus', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (768, 'An_Le_II_768', 'Leiothrix argentauris', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (769, 'An_Le_II_769', 'Leiothrix lutea', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (770, 'An_Li_II_770', 'Liocichla omeiensis', NULL, 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (771, 'An_PA_II_771', 'PARADISAEIDAE spp.', NULL, 'Paradisiers', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (772, 'An_Pi_II_772', 'Pitta guajana', NULL, 'Brèves', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (773, 'An_Pi_II_773', 'Pitta nympha', NULL, NULL, 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (774, 'An_Py_II_774', 'Pycnonotus zeylanicus', '(À supprimer  le 25 novembre 2023)', 'Bulbul à tête jaune', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (775, 'An_Gr_II_775', 'Gracula religiosa', NULL, 'Mainate religieux, Mainate de Rothschild', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (776, 'An_Pt_II_776', 'Pteroglossus aracari', NULL, 'Toucans', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (777, 'An_Pt_II_777', 'Pteroglossus viridis', NULL, 'Toucans', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (778, 'An_Ra_II_778', 'Ramphastos sulfuratus', NULL, 'Toucans', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (779, 'An_Ra_II_779', 'Ramphastos toco', NULL, 'Toucans', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (780, 'An_Ra_II_780', 'Ramphastos tucanus', NULL, 'Toucans', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (781, 'An_Ra_II_781', 'Ramphastos vitellinus', NULL, 'Toucans', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (782, 'An_PS_II_782', 'PSITTACIFORMES spp.', '(Sauf les espèces inscrites à l\'Annexe I, ainsi qu’Agapornis roseicollis, Melopsittacus undulatus, Nymphicus hollandicus et Psittacula krameri qui ne sont pas inscrites aux annexes)', 'Psittaciformes', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (783, 'An_Pt_II_783', 'Pterocnemia pennata pennata', NULL, 'Nandous', 'Animal', 'II', 'NON', 6, NULL);
INSERT INTO `cites_permisespece` VALUES (784, 'An_Rh_II_784', 'Rhea americana', NULL, 'Nandous', 'Animal', 'II', 'NON', NULL, NULL);
INSERT INTO `cites_permisespece` VALUES (785, 'An_CR_II_785', 'CROCODYLIA spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Crocodiles, alligators, caïmans', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (786, 'An_Ce_II_786', 'Ceratophora aspera', 'A19', 'Lézards fouette-queue', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (787, 'An_Ce_II_787', 'Ceratophora stoddartii', NULL, 'Lézards fouette-queue', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (788, 'An_Ly_II_788', 'Lyriocephalus scutatus A19', 'A19', 'Lézards fouette-queue', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (789, 'An_Ph_II_789', 'Physignathus cocincinus', NULL, 'Lézards fouette-queue', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (790, 'An_Sa_II_790', 'Saara spp.', NULL, 'Lézards fouette-queue', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (791, 'An_Ur_II_791', 'Uromastyx spp.', NULL, 'Lézards fouette-queue', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (792, 'An_Ab_II_792', 'Abronia spp.', NULL, 'Abronies', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (793, 'An_Ar_II_793', 'Archaius spp.', 'A20 (Sauf les espèces inscrites à l\'Annexe I)', 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (794, 'An_Br_II_794', 'Bradypodion spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (795, 'An_Br_II_795', 'Brookesia spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (796, 'An_Ca_II_796', 'Calumma spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (797, 'An_Ch_II_797', 'Chamaeleo spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (798, 'An_Fu_II_798', 'Furcifer spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (799, 'An_Ki_II_799', 'Kinyongia spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (800, 'An_Na_II_800', 'Nadzikambia spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (801, 'An_Pa_II_801', 'Palleon spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (802, 'An_Rh_II_802', 'Rhampholeon spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (803, 'An_Ri_II_803', 'Rieppeleon spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (804, 'An_Tr_II_804', 'Trioceros spp.', NULL, 'Caméléons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (805, 'An_Co_II_805', 'Cordylus spp.', NULL, 'Cordyles', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (806, 'An_He_II_806', 'Hemicordylus spp.', NULL, 'Cordyles', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (807, 'An_Ka_II_807', 'Karusaurus spp.', NULL, 'Cordyles', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (808, 'An_Na_II_808', 'Namazonurus spp.', NULL, 'Cordyles', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (809, 'An_Ni_II_809', 'Ninurta spp.', NULL, 'Cordyles', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (810, 'An_Ou_II_810', 'Ouroborus spp.', NULL, 'Cordyles', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (811, 'An_Ps_II_811', 'Pseudocordylus spp.', NULL, 'Cordyles', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (812, 'An_Sm_II_812', 'Smaug spp.', NULL, 'Cordyles', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (813, 'An_Go_II_813', 'Goniurosaurus spp.', '(Sauf les espèces natives du Japon)', 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (814, 'An_Cy_II_814', 'Cyrtodactylus jeyporensis', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (815, 'An_Ge_II_815', 'Gekko gecko', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (816, 'An_Na_II_816', 'Nactus serpensinsula', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (817, 'An_Pa_II_817', 'Paroedura androyensis', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (818, 'An_Pa_II_818', 'Paroedura masobe', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (819, 'An_Ph_II_819', 'Phelsuma spp.', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (820, 'An_Rh_II_820', 'Rhoptropella spp.', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (821, 'An_Ta_II_821', 'Tarentola chazaliae', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (822, 'An_Ur_II_822', 'Uroplatus spp.', NULL, 'Geckos', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (823, 'An_He_II_823', 'Heloderma spp.', '(Sauf la sous-espèce inscrite à l\'Annexe I)', 'Lézards venimeux', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (824, 'An_Am_II_824', 'Amblyrhynchus cristatus', NULL, 'Iguanes', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (825, 'An_Co_II_825', 'Conolophus spp.', NULL, 'Iguanes', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (826, 'An_Ct_II_826', 'Ctenosaura spp.', NULL, 'Iguanes', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (827, 'An_Ig_II_827', 'Iguana spp.', NULL, 'Iguanes', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (828, 'An_Po_II_828', 'Podarcis lilfordi', NULL, 'Lézards', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (829, 'An_Po_II_829', 'Podarcis pityusensis', NULL, 'Lézards', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (830, 'An_LA_II_830', 'LANTHANOTIDAE spp.', 'A19', 'Lézards', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (831, 'An_Ph_II_831', 'Phrynosoma spp.', NULL, 'Lézards', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (832, 'An_Co_II_832', 'Corucia zebrata', NULL, 'Scinque géant des îles Salomon', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (833, 'An_Cr_II_833', 'Crocodilurus amazonicus', NULL, 'Lézards-caïmans, téjus', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (834, 'An_Dr_II_834', 'Dracaena spp.', NULL, 'Lézards-caïmans, téjus', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (835, 'An_Sa_II_835', 'Salvator spp.', NULL, 'Lézards-caïmans, téjus', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (836, 'An_Tu_II_836', 'Tupinambis spp.', NULL, 'Lézards-caïmans, téjus', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (837, 'An_Va_II_837', 'Varanus spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Varans', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (838, 'An_BO_II_838', 'BOIDAE spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Boas Casarea dussumieri', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (839, 'An_BO_II_839', 'BOLYERIIDAE spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Boas de l\'île Ronde', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (840, 'An_Cl_II_840', 'Clelia clelia', NULL, 'Colubridés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (841, 'An_Cy_II_841', 'Cyclagras gigas', NULL, 'Colubridés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (842, 'An_El_II_842', 'Elachistodon westermanni', NULL, 'Colubridés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (843, 'An_Pt_II_843', 'Ptyas mucosus', NULL, 'Colubridés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (844, 'An_Ho_II_844', 'Hoplocephalus bungaroides', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (845, 'An_Na_II_845', 'Naja atra', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (846, 'An_Na_II_846', 'Naja kaouthia', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (847, 'An_Na_II_847', 'Naja mandalayensis', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (848, 'An_Na_II_848', 'Naja naja', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (849, 'An_Na_II_849', 'Naja oxiana', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (850, 'An_Na_II_850', 'Naja philippinensis', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (851, 'An_Na_II_851', 'Naja sagittifera', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (852, 'An_Na_II_852', 'Naja samarensis', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (853, 'An_Na_II_853', 'Naja siamensis', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (854, 'An_Na_II_854', 'Naja sputatrix', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (855, 'An_Na_II_855', 'Naja sumatrana', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (856, 'An_Op_II_856', 'Ophiophagus hannah', NULL, 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (857, 'An_LO_II_857', 'LOXOCEMIDAE spp.', NULL, 'Loxocéminés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (858, 'An_PY_II_858', 'PYTHONIDAE spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Pythons', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (859, 'An_TR_II_859', 'TROPIDOPHIIDAE spp.', NULL, 'Boas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (860, 'An_At_II_860', 'Atheris desaixi', NULL, 'Crotale durisse, vipères', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (861, 'An_Bi_II_861', 'Bitis worthingtoni', NULL, 'Crotale durisse, vipères', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (862, 'An_Mo_II_862', 'Montivipera wagneri', NULL, 'Crotale durisse, vipères', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (863, 'An_Pr_II_863', 'Protobothrops mangshanensis', NULL, 'Crotale durisse, vipères', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (864, 'An_Ps_II_864', 'Pseudocerastes urarachnoides', NULL, 'Crotale durisse, vipères', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (865, 'An_Ca_II_865', 'Carettochelys insculpta', NULL, 'Tortues à nez de cochon', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (866, 'An_Ch_II_866', 'Chelodina mccordi', 'A21', 'Tortues à col court', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (867, 'An_Ch_II_867', 'Chelus fimbriatus', '{Inclut Chelus orinocensis}', 'Tortues à col court', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (868, 'An_Ch_II_868', 'Chelydra serpentina', NULL, 'Tortues hargneuses', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (869, 'An_Ma_II_869', 'Macrochelys temminckii', NULL, 'Tortues hargneuses', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (870, 'An_De_II_870', 'Dermatemys mawii', NULL, 'Tortue de Tabasco', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (871, 'An_Cl_II_871', 'Clemmys guttata', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (872, 'An_Em_II_872', 'Emydoidea blandingii', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (873, 'An_Gl_II_873', 'Glyptemys insculpta', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (874, 'An_Gr_II_874', 'Graptemys barbouri', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (875, 'An_Gr_II_875', 'Graptemys ernsti', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (876, 'An_Gr_II_876', 'Graptemys gibbonsi', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (877, 'An_Gr_II_877', 'Graptemys pearlensis', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (878, 'An_Gr_II_878', 'Graptemys pulchra', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (879, 'An_Ma_II_879', 'Malaclemys terrapin', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (880, 'An_Te_II_880', 'Terrapene spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (881, 'An_Ba_II_881', 'Batagur borneoensis ', 'A22', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (882, 'An_Ba_II_882', 'Batagur dhongoka', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (883, 'An_Ba_II_883', 'Batagur trivittata', 'A22', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (884, 'An_Cu_II_884', 'Cuora spp.', 'A22 (Sauf les espèces inscrites à l\'Annexe I)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (885, 'An_Ge_II_885', 'Geoemyda japonica', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (886, 'An_Ge_II_886', 'Geoemyda spengleri', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (887, 'An_Ha_II_887', 'Hardella thurjii', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (888, 'An_He_II_888', 'Heosemys annandalii A22', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (889, 'An_He_II_889', 'Heosemys depressa A22', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (890, 'An_He_II_890', 'Heosemys grandis', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (891, 'An_He_II_891', 'Heosemys spinosa', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (892, 'An_Le_II_892', 'Leucocephalon yuwonoi', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (893, 'An_Ma_II_893', 'Malayemys khoratensis', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (894, 'An_Ma_II_894', 'Malayemys macrocephala', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (895, 'An_Ma_II_895', 'Malayemys subtrijuga', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (896, 'An_Ma_II_896', 'Mauremys japonica', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (897, 'An_Ma_II_897', 'Mauremys mutica', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (898, 'An_Ma_II_898', 'Mauremys nigricans', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (899, 'An_Me_II_899', 'Melanochelys trijuga', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (900, 'An_Mo_II_900', 'Morenia petersi', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (901, 'An_No_II_901', 'Notochelys platynota', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (902, 'An_Or_II_902', 'Orlitia borneensis', 'A22', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (903, 'An_Pa_II_903', 'Pangshura spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (904, 'An_Rh_II_904', 'Rhinoclemmys spp.', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (905, 'An_Sa_II_905', 'Sacalia bealei', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (906, 'An_Sa_II_906', 'Sacalia quadriocellata', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (907, 'An_Si_II_907', 'Siebenrockiella crassicollis', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (908, 'An_Si_II_908', 'Siebenrockiella leytensis', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (909, 'An_Vi_II_909', 'Vijayachelys silvatica', NULL, 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (910, 'An_Ki_II_910', 'Kinosternon spp.', '(Sauf les espèces inscrites à l’Annexe I)', 'Kinosternidés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (911, 'An_St_II_911', 'Staurotypus salvinii', NULL, 'Kinosternidés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (912, 'An_St_II_912', 'Staurotypus triporcatus', NULL, 'Kinosternidés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (913, 'An_St_II_913', 'Sternotherus spp.', NULL, 'Kinosternidés', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (914, 'An_Er_II_914', 'Erymnochelys madagascariensis', NULL, 'Peloméduses, péluses', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (915, 'An_Pe_II_915', 'Peltocephalus dumerilianus', NULL, 'Peloméduses, péluses', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (916, 'An_Po_II_916', 'Podocnemis spp.', NULL, 'Peloméduses, péluses', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (917, 'An_TE_II_917', 'TESTUDINIDAE spp. A23 (Sauf les espèces inscrites à l\'Annexe I', NULL, 'Tortues terrestres', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (918, 'An_Am_II_918', 'Amyda cartilaginea', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (919, 'An_Ap_II_919', 'Apalone spp.', '(Sauf la sous-espèce inscrite à l’Annexe I)', 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (920, 'An_Ch_II_920', 'Chitra spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (921, 'An_Cy_II_921', 'Cyclanorbis elegans', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (922, 'An_Cy_II_922', 'Cyclanorbis senegalensis', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (923, 'An_Cy_II_923', 'Cycloderma aubryi', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (924, 'An_Cy_II_924', 'Cycloderma frenatum', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (925, 'An_Do_II_925', 'Dogania subplana', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (926, 'An_Li_II_926', 'Lissemys ceylonensis', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (927, 'An_Li_II_927', 'Lissemys punctata', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (928, 'An_Li_II_928', 'Lissemys scutata', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (929, 'An_Ni_II_929', 'Nilssonia formosa', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (930, 'An_Pa_II_930', 'Palea steindachneri', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (931, 'An_Pe_II_931', 'Pelochelys spp.', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (932, 'An_Pe_II_932', 'Pelodiscus axenaria', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (933, 'An_Pe_II_933', 'Pelodiscus maackii', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (934, 'An_Pe_II_934', 'Pelodiscus parviformis', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (935, 'An_Ra_II_935', 'Rafetus euphraticus', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (936, 'An_Ra_II_936', 'Rafetus swinhoei', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (937, 'An_Tr_II_937', 'Trionyx triunguis', NULL, 'Tortues molles, trionyx', 'Animal', 'II', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (938, 'An_Al_II_938', 'Allobates femoralis', NULL, 'Grenouilles arboricoles cryptiques', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (939, 'An_Al_II_939', 'Allobates hodli', NULL, 'Grenouilles arboricoles cryptiques', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (940, 'An_Al_II_940', 'Allobates myersi', NULL, 'Grenouilles arboricoles cryptiques', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (941, 'An_Al_II_941', 'Allobates zaparo', NULL, 'Grenouilles arboricoles cryptiques', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (942, 'An_An_II_942', 'Anomaloglossus rufulus', NULL, 'Grenouilles arboricoles cryptiques', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (943, 'An_CE_II_943', 'CENTROLENIDAE spp.', NULL, 'Grenouilles de verre', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (944, 'An_Ad_II_944', 'Adelphobates spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (945, 'An_Am_II_945', 'Ameerega spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (946, 'An_An_II_946', 'Andinobates spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (947, 'An_De_II_947', 'Dendrobates spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (948, 'An_Ep_II_948', 'Epipedobates spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (949, 'An_Ex_II_949', 'Excidobates spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (950, 'An_Hy_II_950', 'Hyloxalus azureiventris', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (951, 'An_Mi_II_951', 'Minyobates spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (952, 'An_Oo_II_952', 'Oophaga spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (953, 'An_Pa_II_953', 'Paruwrobates andinus', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (954, 'An_Pa_II_954', 'Paruwrobates erythromos', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (955, 'An_Ph_II_955', 'Phyllobates spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (956, 'An_Ra_II_956', 'Ranitomeya spp.', NULL, 'Dendrobates', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (957, 'An_Eu_II_957', 'Euphlyctis hexadactylus', NULL, 'Grenouilles', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (958, 'An_Ho_II_958', 'Hoplobatrachus tigerinus', NULL, 'Grenouilles', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (959, 'An_Ag_II_959', 'Agalychnis spp.', 'A24 {Inclut Agalychnis annae, A. callidryas, A. lemur, A. moreletii, A. saltator, A. spurrelli et A. terranova}', 'Rainettes', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (960, 'An_Ma_II_960', 'Mantella spp.', NULL, 'Mantelles', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (961, 'An_Dy_II_961', 'Dyscophus antongilii', NULL, 'Crapaud rouge de Madagascar', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (962, 'An_Dy_II_962', 'Dyscophus guineti', NULL, 'Crapaud rouge de Madagascar', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (963, 'An_Dy_II_963', 'Dyscophus insularis', NULL, 'Crapaud rouge de Madagascar', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (964, 'An_Sc_II_964', 'Scaphiophryne boribory', NULL, 'Crapaud rouge de Madagascar', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (965, 'An_Sc_II_965', 'Scaphiophryne gottlebei', NULL, 'Crapaud rouge de Madagascar', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (966, 'An_Sc_II_966', 'Scaphiophryne marmorata', NULL, 'Crapaud rouge de Madagascar', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (967, 'An_Sc_II_967', 'Scaphiophryne spinosa', NULL, 'Crapaud rouge de Madagascar', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (968, 'An_Rh_II_968', 'Rheobatrachus spp. ', '(Sauf Rheobatrachus silus et Rheobatrachus vitellinus qui ne sont pas inscrites aux annexes)', 'Grenouilles à incubation gastrique', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (969, 'An_Am_II_969', 'Ambystoma dumerilii', NULL, 'Axolotl', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (970, 'An_Am_II_970', 'Ambystoma mexicanum', NULL, 'Axolotl', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (971, 'An_Ec_II_971', 'Echinotriton chinhaiensis', NULL, 'Tritons et salamandres', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (972, 'An_Ec_II_972', 'Echinotriton maxiquadratus', NULL, 'Tritons et salamandres', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (973, 'An_La_II_973', 'Laotriton laoensisA24', NULL, 'Tritons et salamandres', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (974, 'An_Pa_II_974', 'Paramesotriton spp.', NULL, 'Tritons et salamandres', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (975, 'An_Ty_II_975', 'Tylototriton spp.', NULL, 'Tritons et salamandres', 'Animal', 'II', 'NON', 9, NULL);
INSERT INTO `cites_permisespece` VALUES (976, 'An_CA_II_976', 'CARCHARHINIDAE spp. ', '(Entrée en vigueur retardée de 12 mois, soit au 25 novembre 2023)', 'Carcharhinidés (Requins)', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (977, 'An_Ca_II_977', 'Carcharhinus falciformis', '(À supprimer le 25 novembre 2023)', 'Carcharhinidés (Requins)', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (978, 'An_Ca_II_978', 'Carcharhinus longimanus', '(À supprimer le 25 novembre 2023)', 'Carcharhinidés (Requins)', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (979, 'An_SP_II_979', 'SPHYRNIDAE spp.', NULL, 'Requins-marteaux', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (980, 'An_Al_II_980', 'Alopias spp.', NULL, 'Requins-renards', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (981, 'An_Ce_II_981', 'Cetorhinus maximus', NULL, 'Requin pèlerin', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (982, 'An_Ca_II_982', 'Carcharodon carcharias', NULL, 'Lamnidés (Requins)', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (983, 'An_Is_II_983', 'Isurus oxyrinchus', NULL, 'Lamnidés (Requins)', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (984, 'An_Is_II_984', 'Isurus paucus', NULL, 'Lamnidés (Requins)', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (985, 'An_La_II_985', 'Lamna nasus', NULL, 'Lamnidés (Requins)', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (986, 'An_Mo_II_986', 'Mobula spp.', NULL, 'Raies manta et mobula', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (987, 'An_Po_II_987', 'Potamotrygon albimaculata', NULL, 'Raies d’eau douce', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (988, 'An_Po_II_988', 'Potamotrygon henlei', NULL, 'Raies d’eau douce', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (989, 'An_Po_II_989', 'Potamotrygon jabuti', NULL, 'Raies d’eau douce', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (990, 'An_Po_II_990', 'Potamotrygon leopoldi', NULL, 'Raies d’eau douce', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (991, 'An_Po_II_991', 'Potamotrygon marquesi', NULL, 'Raies d’eau douce', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (992, 'An_Po_II_992', 'Potamotrygon signata', NULL, 'Raies d’eau douce', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (993, 'An_Po_II_993', 'Potamotrygon wallacei', NULL, 'Raies d’eau douce', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (994, 'An_Rh_II_994', 'Rhincodon typus', NULL, 'Requin-baleine', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (995, 'An_Gl_II_995', 'Glaucostegus spp.', NULL, 'Guitares de mer', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (996, 'An_RH_II_996', 'RHINIDAE spp.', NULL, 'Raies', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (997, 'An_RH_II_997', 'RHINOBATIDAE spp.', NULL, 'Raies-guitares', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (998, 'An_AC_II_998', 'ACIPEN SERIFORMES spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Polyodons, esturgeons', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (999, 'An_An_II_999', 'Anguilla anguilla', NULL, 'Anguilles d\'eau douce', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (1000, 'An_Ca_II_1000', 'Caecobarbus geertsii', NULL, 'Barbu aveugle, barbeau de Julien', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (1001, 'An_Ar_II_1001', 'Arapaima gigas', NULL, 'Arapaïma', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (1002, 'An_Ch_II_1002', 'Cheilinus undulatus', NULL, 'Napoléons', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (1003, 'An_Ho_II_1003', 'Holacanthus clarionensis', NULL, 'Demoiselles', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (1004, 'An_Hy_II_1004', 'Hypancistrus zebra ', NULL, 'Pléco zèbre', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (1005, 'An_Hi_II_1005', 'Hippocampus spp.', NULL, 'Hippocampes', 'Animal', 'II', 'NON', 20, NULL);
INSERT INTO `cites_permisespece` VALUES (1006, 'An_Ne_II_1006', 'Neoceratodus forsteri', NULL, 'Cératode', 'Animal', 'II', 'NON', 10, NULL);
INSERT INTO `cites_permisespece` VALUES (1007, 'An_La_II_1007', 'Latimeria spp.', NULL, 'Coelacanthes', 'Animal', 'II', 'NON', 11, NULL);
INSERT INTO `cites_permisespece` VALUES (1008, 'An_Th_II_1008', 'Thelenota spp.', '(Entrée en vigueur retardée de 18 mois, soit au 25 mai 2024)', 'Concombres de mer', 'Animal', 'II', 'NON', 12, NULL);
INSERT INTO `cites_permisespece` VALUES (1009, 'An_Ho_II_1009', 'Holothuria fuscogilva', NULL, 'Holothuries à mamelles, concombres de mer', 'Animal', 'II', 'NON', 12, NULL);
INSERT INTO `cites_permisespece` VALUES (1010, 'An_Ho_II_1010', 'Holothuria nobilis', NULL, 'Holothuries à mamelles, concombres de mer', 'Animal', 'II', 'NON', 12, NULL);
INSERT INTO `cites_permisespece` VALUES (1011, 'An_Ho_II_1011', 'Holothuria whitmaei', NULL, 'Holothuries à mamelles, concombres de mer', 'Animal', 'II', 'NON', 12, NULL);
INSERT INTO `cites_permisespece` VALUES (1012, 'An_Ap_II_1012', 'Aphonopelma pallidum', NULL, 'Mygales, tarentules', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1013, 'An_Br_II_1013', 'Brachypelma spp.', NULL, 'Mygales, tarentules', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1014, 'An_Po_II_1014', 'Poecilotheria spp.', NULL, 'Mygales, tarentules', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1015, 'An_Se_II_1015', 'Sericopelma angustum', NULL, 'Mygales, tarentules', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1016, 'An_Se_II_1016', 'Sericopelma embrithes', NULL, 'Mygales, tarentules', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1017, 'An_Tl_II_1017', 'Tliltocatl spp.', NULL, 'Mygales, tarentules', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1018, 'An_Pa_II_1018', 'Pandinus camerounensis', NULL, 'Scorpions', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1019, 'An_Pa_II_1019', 'Pandinus dictator', NULL, 'Scorpions', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1020, 'An_Pa_II_1020', 'Pandinus gambiensis', NULL, 'Scorpions', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1021, 'An_Pa_II_1021', 'Pandinus imperator', NULL, 'Scorpions', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1022, 'An_Pa_II_1022', 'Pandinus roeseli', NULL, 'Scorpions', 'Animal', 'II', 'NON', 13, NULL);
INSERT INTO `cites_permisespece` VALUES (1023, 'An_Dy_II_1023', 'Dynastes satanas', NULL, 'Scarabées', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1024, 'An_At_II_1024', 'Atrophaneura jophon', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1025, 'An_At_II_1025', 'Atrophaneura pandiyana', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1026, 'An_Bh_II_1026', 'Bhutanitis spp.', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1027, 'An_Or_II_1027', 'Ornithoptera spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1028, 'An_Pa_II_1028', 'Papilio hospiton', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1029, 'An_Pa_II_1029', 'Parnassius apollo', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1030, 'An_Te_II_1030', 'Teinopalpus spp.', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1031, 'An_Tr_II_1031', 'Trogonoptera spp.', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1032, 'An_Tr_II_1032', 'Troides spp.', NULL, 'Papillons, machaons, ornithoptères', 'Animal', 'II', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1033, 'An_Hi_II_1033', 'Hirudo medicinalis', NULL, 'Sangsues officinales', 'Animal', 'II', 'NON', 14, NULL);
INSERT INTO `cites_permisespece` VALUES (1034, 'An_Hi_II_1034', 'Hirudo verbana', NULL, 'Sangsues officinales', 'Animal', 'II', 'NON', 14, NULL);
INSERT INTO `cites_permisespece` VALUES (1035, 'An_Li_II_1035', 'Lithophaga lithophaga', NULL, 'Moules marines', 'Animal', 'II', 'NON', 14, NULL);
INSERT INTO `cites_permisespece` VALUES (1036, 'An_Cy_II_1036', 'Cyprogenia aberti', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'II', 'NON', 14, NULL);
INSERT INTO `cites_permisespece` VALUES (1037, 'An_Ep_II_1037', 'Epioblasma torulosa rangiana', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'II', 'NON', 14, NULL);
INSERT INTO `cites_permisespece` VALUES (1038, 'An_Pl_II_1038', 'Pleurobema clava', NULL, 'Moules d\'eau douce, moules perlées', 'Animal', 'II', 'NON', 14, NULL);
INSERT INTO `cites_permisespece` VALUES (1039, 'An_TR_II_1039', 'TRIDACNIDAE spp.', NULL, 'Bénitiers', 'Animal', 'II', 'NON', 14, NULL);
INSERT INTO `cites_permisespece` VALUES (1040, 'An_NA_II_1040', 'NAUTILIDAE spp.', NULL, 'Nautile', 'Animal', 'II', 'NON', 16, NULL);
INSERT INTO `cites_permisespece` VALUES (1041, 'An_St_II_1041', 'Strombus gigas', NULL, 'Strombe géant', 'Animal', 'II', 'NON', 17, NULL);
INSERT INTO `cites_permisespece` VALUES (1042, 'An_Pa_II_1042', 'Papustyla pulcherrima', NULL, 'Camaenidae', 'Animal', 'II', 'NON', 17, NULL);
INSERT INTO `cites_permisespece` VALUES (1043, 'An_AN_II_1043', 'ANTIPATHARIA spp.', NULL, 'Coraux noirs', 'Animal', 'II', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1044, 'An_HE_II_1044', 'HELIOPORIDAE spp. ', 'A25 {Inclut seulement l\'espèce Heliopora coerulea}', 'Corail bleu', 'Animal', 'II', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1045, 'An_SC_II_1045', 'SCLERACTINIA spp. A25', NULL, 'Coraux durs', 'Animal', 'II', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1046, 'An_TU_II_1046', 'TUBIPORIDAE spp.A25', NULL, 'Orgues de mer', 'Animal', 'II', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1047, 'An_MI_II_1047', 'MILLEPORIDAE spp. A25', NULL, 'Coraux de feu', 'Animal', 'II', 'NON', 19, NULL);
INSERT INTO `cites_permisespece` VALUES (1048, 'An_ST_II_1048', 'STYLASTERIDAE spp. A25', NULL, 'Stylastérides', 'Animal', 'II', 'NON', 19, NULL);
INSERT INTO `cites_permisespece` VALUES (1049, 'An_Ag_II_1049', 'Agave victoriae-reginae', NULL, 'Agaves', 'Animal', 'II', 'NON', 19, NULL);
INSERT INTO `cites_permisespece` VALUES (1050, 'An_No_II_1050', 'Nolina interrata', NULL, 'Agaves', 'Animal', 'II', 'NON', 19, NULL);
INSERT INTO `cites_permisespece` VALUES (1051, 'An_Yu_II_1051', 'Yucca queretaroensis', NULL, 'Agaves', 'Animal', 'II', 'NON', 19, NULL);
INSERT INTO `cites_permisespece` VALUES (1052, 'An_Ga_II_1052', 'Galanthus spp.', NULL, 'Perce-neige, crocus d\'automne', 'Animal', 'II', 'NON', 19, NULL);
INSERT INTO `cites_permisespece` VALUES (1053, 'An_St_II_1053', 'Sternbergia spp.', NULL, 'Perce-neige, crocus d\'automne', 'Animal', 'II', 'NON', 19, NULL);
INSERT INTO `cites_permisespece` VALUES (1054, 'Ve_Op_II_1054', 'Operculicarya decaryi', NULL, 'Anacardiers', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1055, 'Ve_Op_II_1055', 'Operculicarya hyphaenoides', NULL, 'Anacardiers', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1056, 'Ve_Op_II_1056', 'Operculicarya pachypus', NULL, 'Anacardiers', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1057, 'Ve_Ho_II_1057', 'Hoodia spp. ', NULL, 'Pachypodes, hoodias', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1058, 'Ve_Pa_II_1058', 'Pachypodium spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Pachypodes, hoodias', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1059, 'Ve_Pa_II_1059', 'Panax ginseng', '(Seulement la population de la Fédération de Russie; aucune autre population n\'est inscrite aux annexes)', 'Ginseng', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1060, 'Ve_Pa_II_1060', 'Panax quinquefolius', NULL, 'Ginseng', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1061, 'Ve_Be_II_1061', 'Beaucarnea spp.', NULL, 'Pied d’éléphant', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1062, 'Ve_Po_II_1062', 'Podophyllum hexandrum', NULL, 'Podophylle', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1063, 'Ve_Ha_II_1063', 'Handroanthus spp.', '(Entrée en vigueur retardée de 24 mois, soit au 25 novembre 2024)', 'Ébènes vertes', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1064, 'Ve_Ro_II_1064', 'Roseodendron spp. ', '(Entrée en vigueur retardée de 24 mois, soit au 25 novembre 2024)', 'Ébènes vertes', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1065, 'Ve_Ta_II_1065', 'Tabebuia spp.', '(Entrée en vigueur retardée de 24 mois, soit au 25 novembre 2024)', 'Tillandsias aériens', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1066, 'Ve_Ti_II_1066', 'Tillandsia harrisii', NULL, 'Tillandsias aériens', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1067, 'Ve_Ti_II_1067', 'Tillandsia kammii', NULL, 'Tillandsias aériens', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1068, 'Ve_Ti_II_1068', 'Tillandsia xerographica', NULL, 'Tillandsias aériens', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1069, 'Ve_CA_II_1069', 'CACTACEAE spp.P1', '(Sauf les espèces inscrites à l\'Annexe I, ainsi que Pereskia spp., Pereskiopsis spp. et Quiabentia spp. qui ne sont pas inscrites aux annexes)', 'Cactus', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1070, 'Ve_Ca_II_1070', 'Caryocar costaricense', NULL, 'Caryocar du Costa Rica', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1071, 'Ve_Rh_II_1071', 'Rhodiola spp.', NULL, 'Orpins', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1072, 'Ve_Zy_II_1072', 'Zygosicyos pubescens', NULL, 'Melons, gourdes, concombres', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1073, 'Ve_Zy_II_1073', 'Zygosicyos tripartitus', NULL, NULL, 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1074, 'Ve_Wi_II_1074', 'Widdringtonia whytei', NULL, 'Cyprès', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1075, 'Ve_Cy_II_1075', 'Cyathea spp.', NULL, 'Fougères arborescentes', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1076, 'Ve_CY_II_1076', 'CYCADACEAE spp.', '(Sauf l’espèce inscrite à l\'Annexe I)', 'Cycadales', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1077, 'Ve_Ci_II_1077', 'Cibotium barometz', NULL, 'Fougères arborescentes', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1078, 'Ve_Di_II_1078', 'Dicksonia spp.', '(Seulement les populations d\'Amérique; aucune autre population n\'est inscrite aux annexes)', 'Fougères arborescentes', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1079, 'Ve_DI_II_1079', 'DIDIEREACEAE spp.', NULL, 'Didiéréacées', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1080, 'Ve_Di_II_1080', 'Dioscorea deltoidea', NULL, 'Dioscorée', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1081, 'Ve_Di_II_1081', 'Dionaea muscipula', NULL, 'Attrape-mouches', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1082, 'Ve_Di_II_1082', 'Diospyros spp.', '(Seulement les populations de Madagascar; aucune autre population n\'est inscrite aux annexes)', 'Ébènes', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1083, 'Ve_Eu_II_1083', 'Euphorbia spp.P2', '(Seulement les espèces succulentes, sauf les espèces inscrites à l\'Annexe I et Euphorbia misera qui n’est pas inscrite aux annexes)', 'Euphorbes', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1084, 'Ve_Fo_II_1084', 'Fouquieria columnaris', NULL, 'Fouquerias', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1085, 'Ve_Or_II_1085', 'Oreomunnea pterocarpa', NULL, 'Juglandacées', 'Vegetal', 'II', 'NON', 22, NULL);
INSERT INTO `cites_permisespece` VALUES (1086, 'Ve_An_II_1086', 'Aniba rosaeodora', NULL, 'Lauriers', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1087, 'Ve_Af_II_1087', 'Afzelia spp.', '(Seulement les populations d’Afrique; aucune autre population n’est inscrite aux annexes)', 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1088, 'Ve_Da_II_1088', 'Dalbergia spp.', '(Sauf l’espèce inscrite à l’Annexe I)', 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1089, 'Ve_Di_II_1089', 'Dipteryx spp..', '(Entrée en vigueur retardée de 24 mois, soit au 25 novembre 2024)', 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1090, 'Ve_Gu_II_1090', 'Guibourtia demeusei', NULL, 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1091, 'Ve_Gu_II_1091', 'Guibourtia pellegriniana', NULL, 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1092, 'Ve_Gu_II_1092', 'Guibourtia tessmannii', NULL, 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1093, 'Ve_Pa_II_1093', 'Paubrasilia echinata #10', NULL, 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1094, 'Ve_Pe_II_1094', 'Pericopsis elata ', NULL, 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1095, 'Ve_Pl_II_1095', 'Platymiscium parviflorum', NULL, 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1096, 'Ve_Pt_II_1096', 'Pterocarpus spp.', '(Sauf Pterocarpus santalinus inscrite à l’Annexe II avec l’annotation #7; seulement les populations d’Afrique; aucune autre population n’est inscrite aux annexes)', 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1097, 'Ve_Pt_II_1097', 'Pterocarpus santalinus #7', NULL, 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1098, 'Ve_Se_II_1098', 'Senna meridionalis', NULL, 'Afrormosia,bois de rose, palissandre, santal, etc', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1099, 'Ve_Al_II_1099', 'Aloe spp.', '(Sauf les espèces inscrites à l\'Annexe I et Aloe vera, également appelée Aloe barbadensis, qui n\'est pas inscrite aux annexes)', 'Aloès', 'Vegetal', 'II', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1100, 'Ve_Ce_II_1100', 'Cedrela spp.', '(Seulement les populations néotropicales; aucune autre population n’est inscrite aux annexes)', 'Baobab', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1101, 'Ve_Kh_II_1101', 'Khaya spp. ', '(Seulement les populations d’Afrique; aucune autre population n’est inscrite aux annexes)', 'Acajous', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1102, 'Ve_Sw_II_1102', 'Swietenia humilis', NULL, 'Acajous', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1103, 'Ve_Sw_II_1103', 'Swietenia macrophylla', '(Seulement les populations néotropicales; aucune autre population n’est inscrite aux annexes)', 'Acajous', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1104, 'Ve_Sw_II_1104', 'Swietenia mahagoni', NULL, 'Acajous', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1105, 'Ve_Ne_II_1105', 'Nepenthes spp. (Sauf les espèces inscrites à l\'Annexe I)', NULL, 'Népenthès (Ancien Monde)', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1106, 'Ve_OR_II_1106', 'ORCHIDACEAE spp. P3', '(Sauf les espèces inscrites à l\'Annexe I)', 'Orchidées', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1107, 'Ve_Ci_II_1107', 'Cistanche deserticola', NULL, 'Cistanche du désert', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1108, 'Ve_Be_II_1108', 'Beccariophoenix madagascariensis', NULL, 'Palmiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1109, 'Ve_Dy_II_1109', 'Dypsis decaryi', NULL, 'Palmiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1110, 'Ve_Le_II_1110', 'Lemurophoenix halleuxii', NULL, 'Palmiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1111, 'Ve_Ma_II_1111', 'Marojejya darianii', NULL, 'Palmiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1112, 'Ve_Ra_II_1112', 'Ravenea louvelii', NULL, 'Palmiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1113, 'Ve_Ra_II_1113', 'Ravenea rivularis', NULL, 'Palmiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1114, 'Ve_Sa_II_1114', 'Satranala decussilvae', NULL, 'Palmiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1115, 'Ve_Vo_II_1115', 'Voanioala gerardii', NULL, 'Palmiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1116, 'Ve_Ad_II_1116', 'Adenia firingalavensis', NULL, 'Passiflores', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1117, 'Ve_Ad_II_1117', 'Adenia olaboensis', NULL, 'Passiflores', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1118, 'Ve_Ad_II_1118', 'Adenia subsessilifolia', NULL, 'Passiflores', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1119, 'Ve_Un_II_1119', 'Uncarina grandidieri', NULL, 'Pédaliacées (sésames)', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1120, 'Ve_Un_II_1120', 'Uncarina stellulifera', NULL, 'Pédaliacées (sésames)', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1121, 'Ve_An_II_1121', 'Anacampseros spp.', NULL, 'Pourpiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1122, 'Ve_Av_II_1122', 'Avonia spp.', NULL, 'Pourpiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1123, 'Ve_Le_II_1123', 'Lewisia serrata', NULL, 'Pourpiers', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1124, 'Ve_Cy_II_1124', 'Cyclamen spp. P5', NULL, 'Cyclamens', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1125, 'Ve_Ad_II_1125', 'Adonis vernalis', NULL, 'Adonis, sceau d’or', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1126, 'Ve_Hy_II_1126', 'Hydrastis canadensis #8', NULL, 'Adonis, sceau d’or', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1127, 'Ve_Pr_II_1127', 'Prunus africana', NULL, 'Prunier d\'Afrique', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1128, 'Ve_Os_II_1128', 'Osyris lanceolata', '(Seulement les populations du Burundi, de l\'Éthiopie, du Kenya, de l\'Ouganda, du Rwanda et de la République-Unie de Tanzanie; aucune autre population n’est inscrite aux annexes)', 'Santalacées', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1129, 'Ve_Sa_II_1129', 'Sarracenia spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Sarracéniacées (Ancien Monde)', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1130, 'Ve_Pi_II_1130', 'Picrorhiza kurrooa ', '{Exclut Picrorhiza scrophulariiflora}', 'Kutki', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1131, 'Ve_Bo_II_1131', 'Bowenia spp.', NULL, 'Stangeriacée', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1132, 'Ve_Ta_II_1132', 'Taxus chinensis', '{Inclut les taxons infraspécifiques de cette espèce}', 'Taxacées', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1133, 'Ve_Ta_II_1133', 'Taxus cuspidata P6 ', '{Inclut les taxons infraspécifiques de cette espèce}', 'Taxacées', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1134, 'Ve_Ta_II_1134', 'Taxus fuana ', '{Inclut les taxons infraspécifiques de cette espèce}', 'Taxacées', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1135, 'Ve_Ta_II_1135', 'Taxus sumatrana ', '{Inclut les taxons infraspécifiques de cette espèce}', 'Taxacées', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1136, 'Ve_Aq_II_1136', 'Aquilaria spp.', NULL, 'Bois d\'agar, ramin', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1137, 'Ve_Go_II_1137', 'Gonystylus spp.', NULL, 'Bois d\'agar, ramin', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1138, 'Ve_Gy_II_1138', 'Gyrinops spp.', NULL, 'Bois d\'agar, ramin', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1139, 'Ve_Na_II_1139', 'Nardostachys grandiflora', NULL, 'Jatamansi, ou nard indien', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1140, 'Ve_Cy_II_1140', 'Cyphostemma elephantopus', NULL, 'Vignes, lianes', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1141, 'Ve_Cy_II_1141', 'Cyphostemma laza', NULL, 'Vignes, lianes', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1142, 'Ve_Cy_II_1142', 'Cyphostemma montagnacii', NULL, 'Vignes, lianes', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1143, 'Ve_We_II_1143', 'Welwitschia mirabilis', NULL, 'Welwitschia de Baines', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1144, 'Ve_ZA_II_1144', 'ZAMIACEAE spp.', '(Sauf les espèces inscrites à l\'Annexe I)', 'Cycadales', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1145, 'Ve_He_II_1145', 'Hedychium philippinense', NULL, 'Zingibéracées', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1146, 'Ve_Si_II_1146', 'Siphonochilus aethiopicus ', '(Seulement les populations de l’Afrique du Sud, d’Eswatini, du Mozambique et du Zimbabwe; aucune autre population n’est inscrite aux annexes)', 'Zingibéracées', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1147, 'Ve_Bu_II_1147', 'Bulnesia sarmientoi', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1148, 'Ve_Gu_II_1148', 'Guaiacum spp.', NULL, 'Lignum-vitae, gaïac', 'Vegetal', 'II', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1149, 'An_Ad_III_1149', 'Addax nasomaculatus', NULL, 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1150, 'An_An_III_1150', 'Antilope cervicapra', '(Népal, Pakistan)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1151, 'An_Bo_III_1151', 'Boselaphus tragocamelus', '(Pakistan)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1152, 'An_Bu_III_1152', 'Bubalus arnee', '{Exclut la forme domestiquée, appelée Bubalus bubalis, qui n’est pas soumise aux dispositions de la Convention} (Népal)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1153, 'An_Ca_III_1153', 'Capra hircus aegagrus', 'A1 (Pakistan)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1154, 'An_Ca_III_1154', 'Capra sibirica', '(Pakistan)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1155, 'An_Ga_III_1155', 'Gazella bennettii', '(Pakistan)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1156, 'An_Ga_III_1156', 'Gazella dorcas', '(Algérie, Tunisie)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1157, 'An_Ps_III_1157', 'Pseudois nayaur', '(Pakistan)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1158, 'An_Te_III_1158', 'Tetracerus quadricornis', '(Népal)', 'Antilopes, bovins, gazelles, chèvres, mouflons, ', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1159, 'An_Ax_III_1159', 'Axis porcinus', '(Sauf la sous-espèce inscrite à l\'Annexe I) (Pakistan)', 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1160, 'An_Ce_III_1160', 'Cervus elaphus barbarus', '(Algérie, Tunisie)', 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1161, 'An_Ma_III_1161', 'Mazama temama cerasina', '(Guatemala)', 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1162, 'An_Od_III_1162', 'Odocoileus virginianus mayensis', '(Guatemala)', 'Cerfs, guémaux, muntjacs, poudous', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1163, 'An_Ca_III_1163', 'Canis aureus', '(Inde)', 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1164, 'An_Vu_III_1164', 'Vulpes bengalensis', '(Inde)', 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1165, 'An_Vu_III_1165', 'Vulpes vulpes griffithi', '(Inde)', 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1166, 'An_Vu_III_1166', 'Vulpes vulpes montana', '(Inde)', 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1167, 'An_Vu_III_1167', 'Vulpes vulpes pusilla', '(Inde)', 'Chiens, chacal commun, loups, dhole, renards, fennec', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1168, 'An_He_III_1168', 'Herpestes edwards', ' (Inde, Pakistan)', 'Mangoustes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1169, 'An_He_III_1169', 'Herpestes fuscus', '(Inde)', 'Mangoustes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1170, 'An_He_III_1170', 'Herpestes javanicus', '(Pakistan)', 'Mangoustes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1171, 'An_He_III_1171', 'Herpestes javanicus auropunctatus', NULL, 'Mangoustes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1172, 'An_He_III_1172', 'Herpestes smithii', '(Inde)', 'Mangoustes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1173, 'An_He_III_1173', 'Herpestes urva', '(Inde)', 'Mangoustes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1174, 'An_He_III_1174', 'Herpestes vitticollis', '(Inde)', 'Mangoustes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1175, 'An_Hy_III_1175', 'Hyaena hyaena', '(Pakistan)', 'Protèle, hyènes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1176, 'An_Pr_III_1176', 'Proteles cristata', '(Botswana)', 'Protèle, hyènes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1177, 'An_Ei_III_1177', 'Eira barbara', '(Honduras)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1178, 'An_Ma_III_1178', 'Martes flavigula', '(Inde)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1179, 'An_Ma_III_1179', 'Martes foina intermedia', '(Inde)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1180, 'An_Ma_III_1180', 'Martes gwatkinsii', '(Inde)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1181, 'An_Me_III_1181', 'Mellivora capensis', '(Botswana)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1182, 'An_Mu_III_1182', 'Mustela altaica', '(Inde)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1183, 'An_Mu_III_1183', 'Mustela erminea ferghanae', '(Inde)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1184, 'An_Mu_III_1184', 'Mustela kathiah', '(Inde)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1185, 'An_Mu_III_1185', 'Mustela sibirica', '(Inde)', 'Belettes, grisons, martres, ratels', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1186, 'An_Od_III_1186', 'Odobenus rosmarus', '(Canada)', 'Morse', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1187, 'An_Na_III_1187', 'Nasua narica', '(Honduras)', 'Olingo, bassarai rusé, coatis, potos', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1188, 'An_Na_III_1188', 'Nasua nasua solitaria', '(Uruguay)', 'Olingo, bassarai rusé, coatis, potos', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1189, 'An_Po_III_1189', 'Potos flavus', '(Honduras)', 'Olingo, bassarai rusé, coatis, potos', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1190, 'An_Ar_III_1190', 'Arctictis binturong', '(Inde)', 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1191, 'An_Ci_III_1191', 'Civettictis civetta ', '(Botswana)', 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1192, 'An_Pa_III_1192', 'Paguma larvata', '(Inde)', 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1193, 'An_Pa_III_1193', 'Paradoxurus hermaphroditus', '(Inde)', 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1194, 'An_Pa_III_1194', 'Paradoxurus jerdoni', '(Inde)', 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1195, 'An_Vi_III_1195', 'Viverra civettina', '(Inde)', 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1196, 'An_Vi_III_1196', 'Viverra zibetha', '(Inde)', 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1197, 'An_Vi_III_1197', 'Viverricula indica', '(Inde)', 'Binturongs, civettes, civette palmiste commune, linsangs, cynogale', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1198, 'An_Pl_III_1198', 'Platyrrhinus lineatus', '(Uruguay)', 'Sténoderme pseudo-vampire', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1199, 'An_Ca_III_1199', 'Cabassous tatouay', '(Uruguay)', 'Tatous', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1200, 'An_Ta_III_1200', 'Tamandua mexicana', '(Guatemala)', 'Tamanoirs', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1201, 'An_Cu_III_1201', 'Cuniculus paca', '(Honduras)', 'Agouti', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1202, 'An_Da_III_1202', 'Dasyprocta punctata', '(Honduras)', 'Agouti ponctué', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1203, 'An_Sp_III_1203', 'Sphiggurus mexicanus', '(Honduras)', 'Porcs-épics du Nouveau Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1204, 'An_Sp_III_1204', 'Sphiggurus spinosus', '(Uruguay)', 'Porcs-épics du Nouveau Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1205, 'An_Ma_III_1205', 'Marmota caudata', '(Inde)', 'Écureuils terrestres, écureuils arboricoles', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1206, 'An_Ma_III_1206', 'Marmota himalayana', '(Inde)', 'Écureuils terrestres, écureuils arboricoles', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1207, 'An_De_III_1207', 'Dendrocygna autumnalis', '(Honduras)', 'Canards, oies, cygnes, etc.', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1208, 'An_De_III_1208', 'Dendrocygna bicolor', '(Honduras)', 'Canards, oies, cygnes, etc.', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1209, 'An_Bu_III_1209', 'Burhinus bistriatus', '(Guatemala)', 'Œdicnème bistrié', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1210, 'An_Ne_III_1210', 'Nesoenas mayeri', '(Maurice)', 'Pigeons, colombe poignardée, gouras, tourterelles', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1211, 'An_Sa_III_1211', 'Sarcoramphus papa', '(Honduras)', 'Vautours du Nouveau Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1212, 'An_Cr_III_1212', 'Crax alberti', '(Colombie)', 'Ortalides, hoccos, pénélopes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1213, 'An_Cr_III_1213', 'Crax daubentoni', '(Colombie)', 'Ortalides, hoccos, pénélopes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1214, 'An_Cr_III_1214', 'Crax globulosa', '(Colombie)', 'Ortalides, hoccos, pénélopes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1215, 'An_Cr_III_1215', 'Crax rubra', '(Colombie, Guatemala, Honduras)', 'Ortalides, hoccos, pénélopes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1216, 'An_Or_III_1216', 'Ortalis vetula', '(Guatemala, Honduras)', 'Ortalides, hoccos, pénélopes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1217, 'An_Pa_III_1217', 'Pauxi pauxi', '(Colombie)', 'Ortalides, hoccos, pénélopes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1218, 'An_Pe_III_1218', 'Penelope purpurascens', '(Honduras)', 'Ortalides, hoccos, pénélopes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1219, 'An_Pe_III_1219', 'Penelopina nigra', '(Guatemala)', 'Ortalides, hoccos, pénélopes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1220, 'An_Lo_III_1220', 'Lophura leucomelanos', '(Pakistan)', 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1221, 'An_Me_III_1221', 'Meleagris ocellata', '(Guatemala)', 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1222, 'An_Pa_III_1222', 'Pavo cristatus', '(Pakistan)', 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1223, 'An_Pu_III_1223', 'Pucrasia macrolopha', '(Pakistan)', 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1224, 'An_Tr_III_1224', 'Tragopan satyra', NULL, 'Tétras, pintades, perdrix, paons, faisans, tragopans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1225, 'An_Al_III_1225', 'Alauda arvensis', '(Population de l’Ukraine) (Ukraine)', 'Passereaux', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1226, 'An_Ga_III_1226', 'Galerida cristata', '(Population de l’Ukraine) (Ukraine)', 'Passereaux', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1227, 'An_Lu_III_1227', 'Lullula arborea', '(Population de l’Ukraine) (Ukraine)', 'Passereaux', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1228, 'An_Me_III_1228', 'Melanocorypha calandr', NULL, 'Passereaux', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1229, 'An_Ce_III_1229', 'Cephalopterus ornatus', '(Colombie)', 'Cotingas, coqs-de-roche', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1230, 'An_Ce_III_1230', 'Cephalopterus penduliger', '(Colombie)', 'Cotingas, coqs-de-roche', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1231, 'An_Em_III_1231', 'Emberiza citrinella', '(Population de l’Ukraine) (Ukraine)', 'Cardinal vert, paroares, calliste superbe', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1232, 'An_Em_III_1232', 'Emberiza hortulana', '(Population de l’Ukraine) (Ukraine)', 'Cardinal vert, paroares, calliste superbe', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1233, 'An_Me_III_1233', 'Melopyrrha nigra', '(Cuba)', 'Cardinal vert, paroares, calliste superbe', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1234, 'An_Ca_III_1234', 'Carduelis cannabina', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1235, 'An_Ca_III_1235', 'Carduelis carduelis', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1236, 'An_Ca_III_1236', 'Carduelis flammea', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1237, 'An_Ca_III_1237', 'Carduelis hornemanni', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1238, 'An_Ca_III_1238', 'Carduelis spinus', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1239, 'An_Ca_III_1239', 'Carpodacus erythrinus', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1240, 'An_Lo_III_1240', 'Loxia curvirostra ', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1241, 'An_Py_III_1241', 'Pyrrhula pyrrhula', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1242, 'An_Se_III_1242', 'Serinus serinus', '(Population de l’Ukraine) (Ukraine)', 'Chardonnerets, serins', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1243, 'An_Ac_III_1243', 'Acrocephalus rodericanus', '(Maurice)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1244, 'An_Er_III_1244', 'Erithacus rubecula', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1245, 'An_Fi_III_1245', 'Ficedula parva', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1246, 'An_Hi_III_1246', 'Hippolais icterina', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1247, 'An_Lu_III_1247', 'Luscinia svecica', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1248, 'An_Lu_III_1248', 'Luscinia luscinia', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1249, 'An_Lu_III_1249', 'Luscinia megarhynchos', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1250, 'An_Mo_III_1250', 'Monticola saxatilis', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1251, 'An_Sy_III_1251', 'Sylvia atricapilla', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1252, 'An_Sy_III_1252', 'Sylvia borin', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1253, 'An_Sy_III_1253', 'Sylvia curruca', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1254, 'An_Sy_III_1254', 'Sylvia nisoria', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1255, 'An_Te_III_1255', 'Terpsiphone bourbonnensis ', '(Maurice)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1256, 'An_Tu_III_1256', 'Turdus merula', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1257, 'An_Tu_III_1257', 'Turdus philomelos', '(Population de l’Ukraine) (Ukraine)', 'Gobe-mouches de l\'Ancien Monde', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1258, 'An_Or_III_1258', 'Oriolus oriolus', '(Population de l’Ukraine) (Ukraine)', 'Loriots', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1259, 'An_Pa_III_1259', 'Parus ater', '(Population de l’Ukraine) (Ukraine)', 'Mésanges', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1260, 'An_Tr_III_1260', 'Troglodytes troglodytes', '(Population de l’Ukraine) (Ukraine)', 'Troglodytes', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1261, 'An_Se_III_1261', 'Semnornis ramphastinus', '(Colombie)', 'Caebézon toucan', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1262, 'An_Ba_III_1262', 'Baillonius bailloni', '(Argentine)', 'Toucans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1263, 'An_Pt_III_1263', 'Pteroglossus castanotis', '(Argentine)', 'Toucans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1264, 'An_Ra_III_1264', 'Ramphastos dicolorus', '(Argentine)', 'Toucans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1265, 'An_Se_III_1265', 'Selenidera maculirostris', '(Argentine)', 'Toucans', 'Animal', 'III', 'NON', 8, NULL);
INSERT INTO `cites_permisespece` VALUES (1266, 'An_Ca_III_1266', 'Calotes ceylonensis', '(Sri Lanka)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1267, 'An_Ca_III_1267', 'Calotes desilvai', '(Sri Lanka)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1268, 'An_Ca_III_1268', 'Calotes liocephalus', '(Sri Lanka)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1269, 'An_Ca_III_1269', 'Calotes liolepis', '(Sri Lanka)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1270, 'An_Ca_III_1270', 'Calotes manamendrai', '(Sri Lanka)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1271, 'An_Ca_III_1271', 'Calotes nigrilabris', '(Sri Lanka)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1272, 'An_Ca_III_1272', 'Calotes pethiyagodai', '(Sri Lanka)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1273, 'An_Ct_III_1273', 'Ctenophorus spp.', '(Australie)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1274, 'An_In_III_1274', 'Intellagama spp.', '(Australie)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1275, 'An_Ty_III_1275', 'Tympanocryptis spp.', '(Australie)', 'Lézards fouette-queue', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1276, 'An_Go_III_1276', 'Goniurosaurus kuroiwae', '#18 (Japon)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1277, 'An_Go_III_1277', 'Goniurosaurus orientalis', '#18 (Japon)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1278, 'An_Go_III_1278', 'Goniurosaurus sengokui', '#18 (Japon)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1279, 'An_Go_III_1279', 'Goniurosaurus splendens', '#18 (Japon)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1280, 'An_Go_III_1280', 'Goniurosaurus toyamai', '#18 (Japon)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1281, 'An_Go_III_1281', 'Goniurosaurus yamashinae', '#18(Japon)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1282, 'An_Ca_III_1282', 'Carphodactylus spp.', '(Australie)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1283, 'An_Da_III_1283', 'Dactylocnemis spp.', '(Nouvelle- Zélande)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1284, 'An_Ho_III_1284', 'Hoplodactylus spp.', '(Nouvelle- Zélande)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1285, 'An_Mo_III_1285', 'Mokopirirakau spp.', '(Nouvelle- Zélande)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1286, 'An_Ne_III_1286', 'Nephrurus spp.', '(Australie)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1287, 'An_Or_III_1287', 'Orraya spp.', '(Australie)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1288, 'An_Ph_III_1288', 'Phyllurus spp.', '(Australie)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1289, 'An_Sa_III_1289', 'Saltuarius spp.', '(Australie)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1290, 'An_Sp_III_1290', 'Sphaerodactylus armasi', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1291, 'An_Sp_III_1291', 'Sphaerodactylus celicara', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1292, 'An_Sp_III_1292', 'Sphaerodactylus dimorphicus', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1293, 'An_Sp_III_1293', 'Sphaerodactylus intermedius', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1294, 'An_Sp_III_1294', 'Sphaerodactylus nigropunctatus alayoi', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1295, 'An_Sp_III_1295', 'Sphaerodactylus nigropunctatus granti', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1296, 'An_Sp_III_1296', 'Sphaerodactylus nigropunctatus lissodesmus', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1297, 'An_Sp_III_1297', 'Sphaerodactylus nigropunctatus ocujal', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1298, 'An_Sp_III_1298', 'Sphaerodactylus nigropunctatus strategus', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1299, 'An_Sp_III_1299', 'Sphaerodactylus notatus atactus', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1300, 'An_Sp_III_1300', 'Sphaerodactylus oliveri', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1301, 'An_Sp_III_1301', 'Sphaerodactylus pimienta', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1302, 'An_Sp_III_1302', 'Sphaerodactylus ruibali', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1303, 'An_Sp_III_1303', 'Sphaerodactylus siboney', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1304, 'An_Sp_III_1304', 'Sphaerodactylus torrei', '(Cuba)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1305, 'An_St_III_1305', 'Strophurus spp.', '(Australie)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1306, 'An_To_III_1306', 'Toropuku spp.', '(Nouvelle-Zélande)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1307, 'An_Tu_III_1307', 'Tukutuku spp.', '(Nouvelle-Zélande)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1308, 'An_Un_III_1308', 'Underwoodisaurus spp.', '(Australie)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1309, 'An_Uv_III_1309', 'Uvidicolus spp.', '(Australie)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1310, 'An_Wo_III_1310', 'Woodworthia spp', '(Nouvelle-Zélande)', 'Geckos', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1311, 'An_An_III_1311', 'Anolis agueroi', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1312, 'An_An_III_1312', 'Anolis baracoae', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1313, 'An_An_III_1313', 'Anolis barbatus', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1314, 'An_An_III_1314', 'Anolis chamaeleonides', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1315, 'An_An_III_1315', 'Anolis equestris', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1316, 'An_An_III_1316', 'Anolis guamuhaya', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1317, 'An_An_III_1317', 'Anolis luteogularis', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1318, 'An_An_III_1318', 'Anolis pigmaequestris', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1319, 'An_An_III_1319', 'Anolis porcus', '(Cuba)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1320, 'An_Eg_III_1320', 'Egernia spp.', '(Australie)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1321, 'An_Ti_III_1321', 'Tiliqua multifasciata', '(Australie)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1322, 'An_Ti_III_1322', 'Tiliqua nigrolutea', '(Australie)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1323, 'An_Ti_III_1323', 'Tiliqua occipitalis', '(Australie)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1324, 'An_Ti_III_1324', 'Tiliqua rugosa', '(Australie)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1325, 'An_Ti_III_1325', 'Tiliqua scincoides intermedia', '(Australie)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1326, 'An_Ti_III_1326', 'Tiliqua scincoides scincoides', '(Australie)', 'Anoles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1327, 'An_At_III_1327', 'Atretium schistosum', '(Inde)', 'Colubridés', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1328, 'An_Ce_III_1328', 'Cerberus rynchops', '(Inde)', 'Colubridés', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1329, 'An_Xe_III_1329', 'Xenochrophis piscator', '(Inde)', 'Colubridés', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1330, 'An_Xe_III_1330', 'Xenochrophis schnurrenbergeri', '(Inde)', 'Colubridés', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1331, 'An_Xe_III_1331', 'Xenochrophis tytleri', '(Inde)', 'Colubridés', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1332, 'An_Mi_III_1332', 'Micrurus diastema', '(Honduras)', 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1333, 'An_Mi_III_1333', 'Micrurus nigrocinctus', '(Honduras)', 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1334, 'An_Mi_III_1334', 'Micrurus ruatanus', '(Honduras)', 'Hoplocéphale de Schlegel, micrures, cobras', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1335, 'An_Cr_III_1335', 'Crotalus durissus', '(Honduras)', 'Crotale durisse, vipères', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1336, 'An_Da_III_1336', 'Daboia palaesinae', '(Israël)', 'Crotale durisse, vipères', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1337, 'An_Da_III_1337', 'Daboia russelii', '(Inde)', 'Crotale durisse, vipères', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1338, 'An_Em_III_1338', 'Emys orbicularis', '(Population de l’Ukraine) (Ukraine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1339, 'An_Gr_III_1339', 'Graptemys spp.', '(Sauf les espèces inscrites à l’Annexe II) (États-Unis d’Amérique)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1340, 'An_Ma_III_1340', 'Mauremys iversoni', '(Chine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1341, 'An_Ma_III_1341', 'Mauremys megalocephala', '(Chine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1342, 'An_Ma_III_1342', 'Mauremys pritchardi', '(Chine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1343, 'An_Ma_III_1343', 'Mauremys reevesii', '(Chine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1344, 'An_Ma_III_1344', 'Mauremys sinensis', '(Chine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1345, 'An_Oc_III_1345', 'Ocadia glyphistoma', '(Chine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1346, 'An_Oc_III_1346', 'Ocadia philippeni', '(Chine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1347, 'An_Sa_III_1347', 'Sacalia pseudocellata', '(Chine)', 'Tortues-boîtes, tortues d\'eau douce, kachugas', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1348, 'An_Ca_III_1348', 'Calyptocephalella gayi', '(Chine)', 'Crapauds du Chili', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1349, 'An_Cr_III_1349', 'Cryptobranchus alleganiensis', '(États- Unis d’Amérique)', 'Ménopome et salamandres géantes', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1350, 'An_Hy_III_1350', 'Hynobius amjiensis', NULL, 'Salamandres asiatiques', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1351, 'An_Ec_III_1351', 'Echinotriton andersoni', '#18 (Japon)', 'Tritons et salamandres', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1352, 'An_Sa_III_1352', 'Salamandra algira', '(Algérie)', 'Tritons et salamandres', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1353, 'An_Pa_III_1353', 'Paratrygon aiereba', '(Colombie)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1354, 'An_Po_III_1354', 'Potamotrygon spp.', '(Seulement les populations du Brésil qui ne sont pas inscrites à l’Annexe II) (Brésil)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1355, 'An_Po_III_1355', 'Potamotrygon constellata', '(Colombie)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1356, 'An_Po_III_1356', 'Potamotrygon magdalenae', '(Colombie)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1357, 'An_Po_III_1357', 'Potamotrygon motoro', '(Colombie)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1358, 'An_Po_III_1358', 'Potamotrygon orbignyi', '(Colombie)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1359, 'An_Po_III_1359', 'Potamotrygon schroederi', '(Colombie)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1360, 'An_Po_III_1360', 'Potamotrygon scobina', '(Colombie)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1361, 'An_Po_III_1361', 'Potamotrygon yepezi', '(Colombie)', 'Raies d’eau douce', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1362, 'An_Ho_III_1362', 'Holacanthus limbaughi', '(France)', 'Demoiselles', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1363, 'An_Is_III_1363', 'Isostichopus fuscus', '(Equateur)', 'Concombres de mer', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1364, 'An_Ca_III_1364', 'Caribena versicolor', '(Union européenne)', 'Mygales, tarentules', 'Animal', 'III', 'NON', 5, NULL);
INSERT INTO `cites_permisespece` VALUES (1365, 'An_Co_III_1365', 'Colophon spp.', '(Afrique du Sud)', 'Lucanes', 'Animal', 'III', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1366, 'An_Ag_III_1366', 'Agrias amydon boliviensis', '(État plurinational de Bolivie)', 'Papillons quatre pattes', 'Animal', 'III', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1367, 'An_Mo_III_1367', 'Morpho godartii lachaumei', '(État plurinational de Bolivie)', 'Papillons quatre pattes', 'Animal', 'III', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1368, 'An_Pr_III_1368', 'Prepona praeneste buckleyana', '(État plurinational de Bolivie)', 'Papillons quatre pattes', 'Animal', 'III', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1369, 'An_Pa_III_1369', 'Papilio phorbanta', '(Union européenne)', 'Papillons quatre pattes', 'Animal', 'III', 'NON', 7, NULL);
INSERT INTO `cites_permisespece` VALUES (1370, 'Ve_Co_III_1370', 'Corallium elatius', '(Chine)', 'Coraux rouges et roses', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1371, 'Ve_Co_III_1371', 'Corallium japonicum', '(Chine)', 'Coraux rouges et roses', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1372, 'Ve_Co_III_1372', 'Corallium konjoi', '(Chine)', 'Coraux rouges et roses', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1373, 'Ve_Co_III_1373', 'Corallium secundum', '(Chine)', 'Coraux rouges et roses', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1374, 'Ve_Co_III_1374', 'Conophytum spp.', '(Afrique du Sud)', 'Aizoacées', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1375, 'Ve_Me_III_1375', 'Mestoklema tuberosum', '(Afrique du Sud)', 'Aizoacées', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1376, 'Ve_Ra_III_1376', 'Raphionacme zeyheri', '(Afrique du Sud)', 'Pachypodes, hoodias', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1377, 'Ve_Cr_III_1377', 'Crassothonna clavifolia', '(Afrique du Sud)', 'Saussuréa, kuth', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1378, 'Ve_Ot_III_1378', 'Othonna armiana', '(Afrique du Sud)', 'Saussuréa, kuth', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1379, 'Ve_Ot_III_1379', 'Othonna cacalioides', '(Afrique du Sud)', 'Saussuréa, kuth', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1380, 'Ve_Ot_III_1380', 'Othonna euphorbioides', '(Afrique du Sud)', 'Saussuréa, kuth', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1381, 'Ve_Ty_III_1381', 'Tylecodon bodleyae', '(Afrique du Sud)', 'Orpins', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1382, 'Ve_Ty_III_1382', 'Tylecodon nolteei', '(Afrique du Sud)', 'Orpins', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1383, 'Ve_Ty_III_1383', 'Tylecodon reticulatus', '(Afrique du Sud)', 'Orpins', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1384, 'Ve_Qu_III_1384', 'Quercus mongolica', '#5 (Fédération de Russie)', 'Hêtres', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1385, 'Ve_Mo_III_1385', 'Monsonia herrei', '(Afrique du Sud)', 'Géraniacées', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1386, 'Ve_Mo_III_1386', 'Monsonia multifida', '(Afrique du Sud)', 'Géraniacées', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1387, 'Ve_Mo_III_1387', 'Monsonia patersonii', '(Afrique du Sud)', 'Géraniacées', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1388, 'Ve_Pe_III_1388', 'Pelargonium crassicaule', '(Afrique du Sud)', 'Géraniacées', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1389, 'Ve_Pe_III_1389', 'Pelargonium triste', '(Afrique du Sud)', 'Géraniacées', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1390, 'Ve_Gn_III_1390', 'Gnetum montanum', '#1 (Népal)', 'Gnétum', 'Vegetal', 'III', 'NON', 18, NULL);
INSERT INTO `cites_permisespece` VALUES (1391, 'Ve_Di_III_1391', 'Dipteryx panamensis', ' (Costa Rica, Nicaragua) <À supprimer le 25 novembre 2024>', 'Afrormosia,bois de rose, palissandre, santal, etc.', 'Vegetal', 'III', 'NON', 23, NULL);
INSERT INTO `cites_permisespece` VALUES (1392, 'Ve_Ma_III_1392', 'Magnolia liliifera var. obovata', '#1 (Népal)', 'Magnolia', 'Vegetal', 'III', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1393, 'Ve_Fr_III_1393', 'Fraxinus mandshurica', '#5 (Fédération de Russie)', 'Frênes, etc.', 'Vegetal', 'III', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1394, 'Ve_Lo_III_1394', 'Lodoicea maldivica', '#13 (Seychelles)', 'Palmiers', 'Vegetal', 'III', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1395, 'Ve_Me_III_1395', 'Meconopsis regia', '#1 (Népal)', 'Pavot de l\'Himalaya', 'Vegetal', 'III', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1396, 'Ve_Ad_III_1396', 'Adenia spinosa', '(Afrique du Sud)', 'Passiflores', 'Vegetal', 'III', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1397, 'Ve_Pi_III_1397', 'Pinus koraiensis', '#5 (Fédération de Russie)', 'Sapins et pins', 'Vegetal', 'III', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1398, 'Ve_Po_III_1398', 'Podocarpus neriifolius', '#1 (Népal)', 'Podocarpes', 'Vegetal', 'III', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1399, 'Ve_Po_III_1399', 'Portulacaria pygmaea', '(Afrique du Sud)', 'Pourpiers', 'Vegetal', 'III', 'NON', 24, NULL);
INSERT INTO `cites_permisespece` VALUES (1400, 'Ve_Te_III_1400', 'Tetracentron sinense', '#1 (Népal)', 'Tetracentracees', 'Vegetal', 'III', 'NON', 24, NULL);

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
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Fixed;

-- ----------------------------
-- Records of cites_permisespecequota
-- ----------------------------
INSERT INTO `cites_permisespecequota` VALUES (1, 0, 5200, 2, 1);

-- ----------------------------
-- Table structure for cites_permisnaturespecimens
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisnaturespecimens`;
CREATE TABLE `cites_permisnaturespecimens`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for cites_permisorganegestion
-- ----------------------------
DROP TABLE IF EXISTS `cites_permisorganegestion`;
CREATE TABLE `cites_permisorganegestion`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 10 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permissource
-- ----------------------------
INSERT INTO `cites_permissource` VALUES (1, 'NON', 'W', 'Specimens prélevés dans la nature ');
INSERT INTO `cites_permissource` VALUES (2, 'NON', 'X', 'Spécimens pris dans l’environnement marin n’étant pas sous la juridiction d’un État');
INSERT INTO `cites_permissource` VALUES (3, 'NON', 'R', 'Spécimens élevés en ranch ;\r\nspécimens d\'animaux élevés en milieu contrôlé, provenant d\'œufs ou de juvéniles prélevés dans la nature, où ils n\'auraient eu sinon que très peu de chances de survivre jusqu\'au stade adulte');
INSERT INTO `cites_permissource` VALUES (4, 'NON', 'D', 'Animaux de l\'Annexe I reproduits en captivité à des fins commerciales dans des établissements inscrits au registre du Secrétariat, ou plantes de l\'Annexe I reproduites  artificiellement à des fins commercials');
INSERT INTO `cites_permissource` VALUES (5, 'NON', 'A', 'Plantes reproduites artificiellement conformément à la résolution Conf. 11.11 (Rev. CoP18), à des fins non commerciales');
INSERT INTO `cites_permissource` VALUES (6, 'NON', 'C', 'Animaux reproduits en captivité (F2)');
INSERT INTO `cites_permissource` VALUES (7, 'NON', 'F', 'Animaux nés en captivité (F1 ou générations ultérieures) ');
INSERT INTO `cites_permissource` VALUES (8, 'NON', 'U', 'Source du spécimen inconnue, mais doit être justifiée.\r\nSource du spécimen inconnue, mais doit être justifiée.');
INSERT INTO `cites_permissource` VALUES (9, 'NON', 'I', 'Spécimens confisqués ou saisis');

-- ----------------------------
-- Table structure for cites_permistypedescription
-- ----------------------------
DROP TABLE IF EXISTS `cites_permistypedescription`;
CREATE TABLE `cites_permistypedescription`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `actifDescription` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_permistypedescription
-- ----------------------------
INSERT INTO `cites_permistypedescription` VALUES (1, 'NON', 'Vivant', 'Vivant');
INSERT INTO `cites_permistypedescription` VALUES (2, 'OUI', 'Partie', 'Partie');
INSERT INTO `cites_permistypedescription` VALUES (3, 'OUI', 'Produit', 'Produit');
INSERT INTO `cites_permistypedescription` VALUES (5, 'NON', NULL, 'Mort');

-- ----------------------------
-- Table structure for cites_permistypespecimen
-- ----------------------------
DROP TABLE IF EXISTS `cites_permistypespecimen`;
CREATE TABLE `cites_permistypespecimen`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for cites_permistypetransaction
-- ----------------------------
DROP TABLE IF EXISTS `cites_permistypetransaction`;
CREATE TABLE `cites_permistypetransaction`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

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
  PRIMARY KEY USING BTREE (`id`),
  INDEX `fk_typepiece_personne_pm` USING BTREE(`idtypepiece`)
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_personne_pm
-- ----------------------------
INSERT INTO `cites_personne_pm` VALUES (1, 'MARE', 'B.P: 6520', NULL, NULL, NULL, 'LOME-TOGO', NULL, 3, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (2, 'ADAPTATION', 'B.P: 6521', NULL, NULL, NULL, 'LOME-TOGO', NULL, 3, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (3, 'REPTILAND ', 'B.P: 6527', NULL, NULL, NULL, 'LOME-TOGO', NULL, 3, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (4, 'FEXASS', 'B.P: 6520', NULL, NULL, NULL, 'LOME-TOGO', NULL, 3, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (5, 'PAJAR', 'B.P: 65550', NULL, NULL, NULL, 'LOME-TOGO', NULL, 3, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (6, 'ARZOOTIC GARDEN', 'B.P: 7520', NULL, NULL, NULL, 'LOME-TOGO', NULL, 3, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (7, 'TOGANIM', 'B.P: 3520', NULL, NULL, NULL, 'LOME-TOGO', NULL, 3, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (8, 'REPTILAND ', 'B.P: 0520', NULL, NULL, NULL, 'LOME-TOGO', NULL, 3, 'TG', 'OUI', 'OUI');
INSERT INTO `cites_personne_pm` VALUES (10, NULL, NULL, 'KEOULA', 'Edem', '965200', 'LOME', '96522021', 2, NULL, NULL, 'OUI');

-- ----------------------------
-- Table structure for cites_prelevement
-- ----------------------------
DROP TABLE IF EXISTS `cites_prelevement`;
CREATE TABLE `cites_prelevement`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `datedebutvalidite` date DEFAULT NULL,
  `dateenregistre` datetime DEFAULT NULL,
  `datefinvalidite` date DEFAULT NULL,
  `dateval` date DEFAULT NULL,
  `datevisa` date DEFAULT NULL,
  `etat` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `suppri` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `idButtransaction` int(11) DEFAULT NULL,
  `idUser` int(11) DEFAULT NULL,
  `idUservisa` int(11) DEFAULT NULL,
  `idUserval` int(11) DEFAULT NULL,
  `idCitesParametre` int(11) DEFAULT NULL,
  `idCitesSession` int(11) DEFAULT NULL,
  `idPersonnePm` int(11) DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`),
  INDEX `FK_cites_prelevement_idPersonnePm` USING BTREE(`idPersonnePm`),
  INDEX `FK_cites_prelevement_codeEmployevisa` USING BTREE(`idUserval`),
  INDEX `FK_cites_prelevement_idCitesSession` USING BTREE(`idCitesSession`),
  INDEX `FK_cites_prelevement_codeEmployeval` USING BTREE(`idUservisa`),
  INDEX `FK_cites_prelevement_idCitesParametre` USING BTREE(`idCitesParametre`),
  INDEX `FK_cites_prelevement_idButtransaction` USING BTREE(`idButtransaction`),
  INDEX `FK_cites_prelevement_codeEmploye` USING BTREE(`idUser`)
) ENGINE = MyISAM AUTO_INCREMENT = 2 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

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
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 3 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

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
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_session
-- ----------------------------
INSERT INTO `cites_session` VALUES (1, 'OUI', '2023-09-01', '2023-09-30', 'Campagne 2022-2023', 180, 180, 180, 65000, 120000, 7, 5, 3, 1);

-- ----------------------------
-- Table structure for cites_typepiece
-- ----------------------------
DROP TABLE IF EXISTS `cites_typepiece`;
CREATE TABLE `cites_typepiece`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `libelle` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of cites_typepiece
-- ----------------------------
INSERT INTO `cites_typepiece` VALUES (1, 'CNI', 'Carte d\'identité Nationale');
INSERT INTO `cites_typepiece` VALUES (2, 'PP', 'Passport');
INSERT INTO `cites_typepiece` VALUES (3, 'AGR', 'Agrément');
INSERT INTO `cites_typepiece` VALUES (4, 'COE', 'Carte d\'opérateur écoomique');

-- ----------------------------
-- Table structure for param_agence
-- ----------------------------
DROP TABLE IF EXISTS `param_agence`;
CREATE TABLE `param_agence`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeagence` varchar(31) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  PRIMARY KEY USING BTREE (`id`)
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for param_classe
-- ----------------------------
DROP TABLE IF EXISTS `param_classe`;
CREATE TABLE `param_classe`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codeClasse` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `libelleClasse` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  `codeClasseEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `dateClasseEmploye` date DEFAULT NULL,
  `validClasseEmploye` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeClasse` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  PRIMARY KEY USING BTREE (`id`),
  INDEX `FK_bilan_departement_codeDirection` USING BTREE(`codeDirection`)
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
  `codeDiplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `libelleDiplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `dateDiplome` date DEFAULT NULL,
  `dateDeclarationDiplome` date DEFAULT NULL,
  `etablissementDiplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `specialiteDiplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEvaluation` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeTypediplome` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  `codeDirection` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `libelleDirection` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  `codeEmploye` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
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
  PRIMARY KEY USING BTREE (`id`),
  INDEX `AK_codeEmploye` USING BTREE(`codeEmploye`)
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
  `codeOccupation` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `dateOccupation` date DEFAULT NULL,
  `dateEnreg` datetime DEFAULT NULL,
  `autresMissions` text CHARACTER SET latin1 COLLATE latin1_swedish_ci,
  `validOccupation` varchar(3) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codePoste` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeTypeevaluation` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  `dateDebutParcours` datetime DEFAULT NULL,
  `dateDeclarationParcours` datetime DEFAULT NULL,
  `dateFinParcours` datetime DEFAULT NULL,
  `entiteParcours` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `posteParcours` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeEmploye` varchar(255) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`),
  INDEX `FK_param_parcoursprofessionnel_codeEmploye` USING BTREE(`codeEmploye`)
) ENGINE = MyISAM AUTO_INCREMENT = 1 CHARACTER SET = latin1 COLLATE = latin1_swedish_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for param_poste
-- ----------------------------
DROP TABLE IF EXISTS `param_poste`;
CREATE TABLE `param_poste`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codePoste` varchar(31) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `libellePoste` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `missionPoste` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeDepartement` varchar(31) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `codeDirection` varchar(31) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
  `codeTypediplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL DEFAULT '',
  `libelleTypediplome` varchar(254) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  PRIMARY KEY USING BTREE (`id`)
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
