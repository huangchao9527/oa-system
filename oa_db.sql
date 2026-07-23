/*
 Navicat Premium Data Transfer

 Source Server         : localhost
 Source Server Type    : MySQL
 Source Server Version : 80046
 Source Host           : localhost:3306
 Source Schema         : oa_db

 Target Server Type    : MySQL
 Target Server Version : 80046
 File Encoding         : 65001

 Date: 13/07/2026 19:43:13
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for act_app_appdef
-- ----------------------------
DROP TABLE IF EXISTS `act_app_appdef`;
CREATE TABLE `act_app_appdef`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `REV_` int(0) NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `VERSION_` int(0) NOT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_APP_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE,
  INDEX `ACT_IDX_APP_DEF_DPLY`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_APP_DEF_DPLY` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_app_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_appdef
-- ----------------------------

-- ----------------------------
-- Table structure for act_app_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_app_databasechangelog`;
CREATE TABLE `act_app_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(0) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_databasechangelog
-- ----------------------------
INSERT INTO `act_app_databasechangelog` VALUES ('1', 'flowable', 'org/flowable/app/db/liquibase/flowable-app-db-changelog.xml', '2026-05-26 22:23:00', 1, 'EXECUTED', '8:496fc778bdf2ab13f2e1926d0e63e0a2', 'createTable tableName=ACT_APP_DEPLOYMENT; createTable tableName=ACT_APP_DEPLOYMENT_RESOURCE; addForeignKeyConstraint baseTableName=ACT_APP_DEPLOYMENT_RESOURCE, constraintName=ACT_FK_APP_RSRC_DPL, referencedTableName=ACT_APP_DEPLOYMENT; createIndex...', '', NULL, '4.9.1', NULL, NULL, '9805380632');
INSERT INTO `act_app_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/app/db/liquibase/flowable-app-db-changelog.xml', '2026-05-26 22:23:00', 2, 'EXECUTED', '8:ccea9ebfb6c1f8367ca4dd473fcbb7db', 'modifyDataType columnName=DEPLOY_TIME_, tableName=ACT_APP_DEPLOYMENT', '', NULL, '4.9.1', NULL, NULL, '9805380632');
INSERT INTO `act_app_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/app/db/liquibase/flowable-app-db-changelog.xml', '2026-05-26 22:23:00', 3, 'EXECUTED', '8:f1f8aff320aade831944ebad24355f3d', 'createIndex indexName=ACT_IDX_APP_DEF_UNIQ, tableName=ACT_APP_APPDEF', '', NULL, '4.9.1', NULL, NULL, '9805380632');

-- ----------------------------
-- Table structure for act_app_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_app_databasechangeloglock`;
CREATE TABLE `act_app_databasechangeloglock`  (
  `ID` int(0) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_databasechangeloglock
-- ----------------------------
INSERT INTO `act_app_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_app_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_app_deployment`;
CREATE TABLE `act_app_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for act_app_deployment_resource
-- ----------------------------
DROP TABLE IF EXISTS `act_app_deployment_resource`;
CREATE TABLE `act_app_deployment_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_APP_RSRC_DPL`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_APP_RSRC_DPL` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_app_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_app_deployment_resource
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_casedef
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_casedef`;
CREATE TABLE `act_cmmn_casedef`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `REV_` int(0) NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `VERSION_` int(0) NOT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `HAS_GRAPHICAL_NOTATION_` bit(1) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `DGRM_RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `HAS_START_FORM_KEY_` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_CASE_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE,
  INDEX `ACT_IDX_CASE_DEF_DPLY`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_CASE_DEF_DPLY` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_cmmn_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_casedef
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_databasechangelog`;
CREATE TABLE `act_cmmn_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(0) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_databasechangelog
-- ----------------------------
INSERT INTO `act_cmmn_databasechangelog` VALUES ('1', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:22:59', 1, 'EXECUTED', '8:8b4b922d90b05ff27483abefc9597aa6', 'createTable tableName=ACT_CMMN_DEPLOYMENT; createTable tableName=ACT_CMMN_DEPLOYMENT_RESOURCE; addForeignKeyConstraint baseTableName=ACT_CMMN_DEPLOYMENT_RESOURCE, constraintName=ACT_FK_CMMN_RSRC_DPL, referencedTableName=ACT_CMMN_DEPLOYMENT; create...', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:22:59', 2, 'EXECUTED', '8:65e39b3d385706bb261cbeffe7533cbe', 'addColumn tableName=ACT_CMMN_CASEDEF; addColumn tableName=ACT_CMMN_DEPLOYMENT_RESOURCE; addColumn tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:22:59', 3, 'EXECUTED', '8:c01f6e802b49436b4489040da3012359', 'addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_RU_CASE_INST; createIndex indexName=ACT_IDX_PLAN_ITEM_STAGE_INST, tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableNam...', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('4', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:22:59', 4, 'EXECUTED', '8:e40d29cb79345b7fb5afd38a7f0ba8fc', 'createTable tableName=ACT_CMMN_HI_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_RU_MIL_INST; addColumn tableName=ACT_CMMN_HI_MIL_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('5', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:22:59', 5, 'EXECUTED', '8:70349de472f87368dcdec971a10311a0', 'modifyDataType columnName=DEPLOY_TIME_, tableName=ACT_CMMN_DEPLOYMENT; modifyDataType columnName=START_TIME_, tableName=ACT_CMMN_RU_CASE_INST; modifyDataType columnName=START_TIME_, tableName=ACT_CMMN_RU_PLAN_ITEM_INST; modifyDataType columnName=T...', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('6', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 6, 'EXECUTED', '8:10e82e26a7fee94c32a92099c059c18c', 'createIndex indexName=ACT_IDX_CASE_DEF_UNIQ, tableName=ACT_CMMN_CASEDEF', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('7', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 7, 'EXECUTED', '8:530bc81a1e30618ccf4a2da1f7c6c043', 'renameColumn newColumnName=CREATE_TIME_, oldColumnName=START_TIME_, tableName=ACT_CMMN_RU_PLAN_ITEM_INST; renameColumn newColumnName=CREATE_TIME_, oldColumnName=CREATED_TIME_, tableName=ACT_CMMN_HI_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_RU_P...', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('8', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 8, 'EXECUTED', '8:e8c2eb1ce28bc301efe07e0e29757781', 'addColumn tableName=ACT_CMMN_HI_PLAN_ITEM_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('9', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 9, 'EXECUTED', '8:4cb4782b9bdec5ced2a64c525aa7b3a0', 'addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_HI_PLAN_ITEM_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('10', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 10, 'EXECUTED', '8:341c16be247f5d17badc9809da8691f9', 'addColumn tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_RU_CASE_INST; createIndex indexName=ACT_IDX_CASE_INST_REF_ID_, tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_HI_CASE_INST; addColumn tableName=ACT_CMMN_HI_CASE...', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('11', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 11, 'EXECUTED', '8:d7c4da9276bcfffbfb0ebfb25e3f7b05', 'addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_HI_PLAN_ITEM_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('12', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 12, 'EXECUTED', '8:adf4ecc45f2aa9a44a5626b02e1d6f98', 'addColumn tableName=ACT_CMMN_RU_CASE_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('13', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 13, 'EXECUTED', '8:7550626f964ab5518464709408333ec1', 'addColumn tableName=ACT_CMMN_RU_PLAN_ITEM_INST; addColumn tableName=ACT_CMMN_HI_PLAN_ITEM_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('14', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 14, 'EXECUTED', '8:086b40b3a05596dcc8a8d7479922d494', 'addColumn tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_HI_CASE_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('16', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 15, 'EXECUTED', '8:a697a222ddd99dd15b36516a252f1c63', 'addColumn tableName=ACT_CMMN_RU_CASE_INST; addColumn tableName=ACT_CMMN_HI_CASE_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');
INSERT INTO `act_cmmn_databasechangelog` VALUES ('17', 'flowable', 'org/flowable/cmmn/db/liquibase/flowable-cmmn-db-changelog.xml', '2026-05-26 22:23:00', 16, 'EXECUTED', '8:d3706c5813a9b97fd2a59d12a9523946', 'createIndex indexName=ACT_IDX_HI_CASE_INST_END, tableName=ACT_CMMN_HI_CASE_INST', '', NULL, '4.9.1', NULL, NULL, '9805378698');

-- ----------------------------
-- Table structure for act_cmmn_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_databasechangeloglock`;
CREATE TABLE `act_cmmn_databasechangeloglock`  (
  `ID` int(0) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_databasechangeloglock
-- ----------------------------
INSERT INTO `act_cmmn_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_cmmn_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_deployment`;
CREATE TABLE `act_cmmn_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_deployment_resource
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_deployment_resource`;
CREATE TABLE `act_cmmn_deployment_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  `GENERATED_` bit(1) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_CMMN_RSRC_DPL`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_CMMN_RSRC_DPL` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_cmmn_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_deployment_resource
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_hi_case_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_hi_case_inst`;
CREATE TABLE `act_cmmn_hi_case_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `REV_` int(0) NOT NULL,
  `BUSINESS_KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PARENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `STATE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NULL DEFAULT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CALLBACK_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CALLBACK_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LAST_REACTIVATION_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_REACTIVATION_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `BUSINESS_STATUS_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_CASE_INST_END`(`END_TIME_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_hi_case_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_hi_mil_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_hi_mil_inst`;
CREATE TABLE `act_cmmn_hi_mil_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `REV_` int(0) NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TIME_STAMP_` datetime(3) NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_hi_mil_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_hi_plan_item_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_hi_plan_item_inst`;
CREATE TABLE `act_cmmn_hi_plan_item_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `REV_` int(0) NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `STATE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `STAGE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `IS_STAGE_` bit(1) NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ITEM_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ITEM_DEFINITION_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_AVAILABLE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_ENABLED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_DISABLED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_STARTED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_SUSPENDED_TIME_` datetime(3) NULL DEFAULT NULL,
  `COMPLETED_TIME_` datetime(3) NULL DEFAULT NULL,
  `OCCURRED_TIME_` datetime(3) NULL DEFAULT NULL,
  `TERMINATED_TIME_` datetime(3) NULL DEFAULT NULL,
  `EXIT_TIME_` datetime(3) NULL DEFAULT NULL,
  `ENDED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_UPDATED_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `ENTRY_CRITERION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `EXIT_CRITERION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `SHOW_IN_OVERVIEW_` bit(1) NULL DEFAULT NULL,
  `EXTRA_VALUE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DERIVED_CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LAST_UNAVAILABLE_TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_hi_plan_item_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_ru_case_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_ru_case_inst`;
CREATE TABLE `act_cmmn_ru_case_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `REV_` int(0) NOT NULL,
  `BUSINESS_KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PARENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `STATE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CALLBACK_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CALLBACK_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `LOCK_TIME_` datetime(3) NULL DEFAULT NULL,
  `IS_COMPLETEABLE_` bit(1) NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LAST_REACTIVATION_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_REACTIVATION_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `BUSINESS_STATUS_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_CASE_INST_CASE_DEF`(`CASE_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_CASE_INST_PARENT`(`PARENT_ID_`) USING BTREE,
  INDEX `ACT_IDX_CASE_INST_REF_ID_`(`REFERENCE_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_CASE_INST_CASE_DEF` FOREIGN KEY (`CASE_DEF_ID_`) REFERENCES `act_cmmn_casedef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_ru_case_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_ru_mil_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_ru_mil_inst`;
CREATE TABLE `act_cmmn_ru_mil_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TIME_STAMP_` datetime(3) NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_MIL_CASE_DEF`(`CASE_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_MIL_CASE_INST`(`CASE_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_MIL_CASE_DEF` FOREIGN KEY (`CASE_DEF_ID_`) REFERENCES `act_cmmn_casedef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_MIL_CASE_INST` FOREIGN KEY (`CASE_INST_ID_`) REFERENCES `act_cmmn_ru_case_inst` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_ru_mil_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_ru_plan_item_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_ru_plan_item_inst`;
CREATE TABLE `act_cmmn_ru_plan_item_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `REV_` int(0) NOT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `STAGE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `IS_STAGE_` bit(1) NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `STATE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT '',
  `ITEM_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ITEM_DEFINITION_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `IS_COMPLETEABLE_` bit(1) NULL DEFAULT NULL,
  `IS_COUNT_ENABLED_` bit(1) NULL DEFAULT NULL,
  `VAR_COUNT_` int(0) NULL DEFAULT NULL,
  `SENTRY_PART_INST_COUNT_` int(0) NULL DEFAULT NULL,
  `LAST_AVAILABLE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_ENABLED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_DISABLED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_STARTED_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_SUSPENDED_TIME_` datetime(3) NULL DEFAULT NULL,
  `COMPLETED_TIME_` datetime(3) NULL DEFAULT NULL,
  `OCCURRED_TIME_` datetime(3) NULL DEFAULT NULL,
  `TERMINATED_TIME_` datetime(3) NULL DEFAULT NULL,
  `EXIT_TIME_` datetime(3) NULL DEFAULT NULL,
  `ENDED_TIME_` datetime(3) NULL DEFAULT NULL,
  `ENTRY_CRITERION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `EXIT_CRITERION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `EXTRA_VALUE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DERIVED_CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LAST_UNAVAILABLE_TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_PLAN_ITEM_CASE_DEF`(`CASE_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_PLAN_ITEM_CASE_INST`(`CASE_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_PLAN_ITEM_STAGE_INST`(`STAGE_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_PLAN_ITEM_CASE_DEF` FOREIGN KEY (`CASE_DEF_ID_`) REFERENCES `act_cmmn_casedef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_PLAN_ITEM_CASE_INST` FOREIGN KEY (`CASE_INST_ID_`) REFERENCES `act_cmmn_ru_case_inst` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_ru_plan_item_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_cmmn_ru_sentry_part_inst
-- ----------------------------
DROP TABLE IF EXISTS `act_cmmn_ru_sentry_part_inst`;
CREATE TABLE `act_cmmn_ru_sentry_part_inst`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `REV_` int(0) NOT NULL,
  `CASE_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CASE_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PLAN_ITEM_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ON_PART_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `IF_PART_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TIME_STAMP_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_SENTRY_CASE_DEF`(`CASE_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_SENTRY_CASE_INST`(`CASE_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_SENTRY_PLAN_ITEM`(`PLAN_ITEM_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_SENTRY_CASE_DEF` FOREIGN KEY (`CASE_DEF_ID_`) REFERENCES `act_cmmn_casedef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SENTRY_CASE_INST` FOREIGN KEY (`CASE_INST_ID_`) REFERENCES `act_cmmn_ru_case_inst` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SENTRY_PLAN_ITEM` FOREIGN KEY (`PLAN_ITEM_INST_ID_`) REFERENCES `act_cmmn_ru_plan_item_inst` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_cmmn_ru_sentry_part_inst
-- ----------------------------

-- ----------------------------
-- Table structure for act_co_content_item
-- ----------------------------
DROP TABLE IF EXISTS `act_co_content_item`;
CREATE TABLE `act_co_content_item`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MIME_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TASK_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTENT_STORE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTENT_STORE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `FIELD_` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTENT_AVAILABLE_` bit(1) NULL DEFAULT b'0',
  `CREATED_` timestamp(6) NULL DEFAULT NULL,
  `CREATED_BY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LAST_MODIFIED_` timestamp(6) NULL DEFAULT NULL,
  `LAST_MODIFIED_BY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTENT_SIZE_` bigint(0) NULL DEFAULT 0,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `idx_contitem_taskid`(`TASK_ID_`) USING BTREE,
  INDEX `idx_contitem_procid`(`PROC_INST_ID_`) USING BTREE,
  INDEX `idx_contitem_scope`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_co_content_item
-- ----------------------------

-- ----------------------------
-- Table structure for act_co_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_co_databasechangelog`;
CREATE TABLE `act_co_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(0) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_co_databasechangelog
-- ----------------------------
INSERT INTO `act_co_databasechangelog` VALUES ('1', 'activiti', 'org/flowable/content/db/liquibase/flowable-content-db-changelog.xml', '2026-05-26 22:22:58', 1, 'EXECUTED', '8:7644d7165cfe799200a2abdd3419e8b6', 'createTable tableName=ACT_CO_CONTENT_ITEM; createIndex indexName=idx_contitem_taskid, tableName=ACT_CO_CONTENT_ITEM; createIndex indexName=idx_contitem_procid, tableName=ACT_CO_CONTENT_ITEM', '', NULL, '4.9.1', NULL, NULL, '9805378412');
INSERT INTO `act_co_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/content/db/liquibase/flowable-content-db-changelog.xml', '2026-05-26 22:22:58', 2, 'EXECUTED', '8:fe7b11ac7dbbf9c43006b23bbab60bab', 'addColumn tableName=ACT_CO_CONTENT_ITEM; createIndex indexName=idx_contitem_scope, tableName=ACT_CO_CONTENT_ITEM', '', NULL, '4.9.1', NULL, NULL, '9805378412');

-- ----------------------------
-- Table structure for act_co_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_co_databasechangeloglock`;
CREATE TABLE `act_co_databasechangeloglock`  (
  `ID` int(0) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_co_databasechangeloglock
-- ----------------------------
INSERT INTO `act_co_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_dmn_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_databasechangelog`;
CREATE TABLE `act_dmn_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(0) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_databasechangelog
-- ----------------------------
INSERT INTO `act_dmn_databasechangelog` VALUES ('1', 'activiti', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 1, 'EXECUTED', '8:c8701f1c71018b55029f450b2e9a10a1', 'createTable tableName=ACT_DMN_DEPLOYMENT; createTable tableName=ACT_DMN_DEPLOYMENT_RESOURCE; createTable tableName=ACT_DMN_DECISION_TABLE', '', NULL, '4.9.1', NULL, NULL, '9805377294');
INSERT INTO `act_dmn_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 2, 'EXECUTED', '8:47f94b27feb7df8a30d4e338c7bd5fb8', 'createTable tableName=ACT_DMN_HI_DECISION_EXECUTION', '', NULL, '4.9.1', NULL, NULL, '9805377294');
INSERT INTO `act_dmn_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 3, 'EXECUTED', '8:ac17eae89fbdccb6e08daf3c7797b579', 'addColumn tableName=ACT_DMN_HI_DECISION_EXECUTION', '', NULL, '4.9.1', NULL, NULL, '9805377294');
INSERT INTO `act_dmn_databasechangelog` VALUES ('4', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 4, 'EXECUTED', '8:f73aabc4529e7292c2942073d1cff6f9', 'dropColumn columnName=PARENT_DEPLOYMENT_ID_, tableName=ACT_DMN_DECISION_TABLE', '', NULL, '4.9.1', NULL, NULL, '9805377294');
INSERT INTO `act_dmn_databasechangelog` VALUES ('5', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 5, 'EXECUTED', '8:3e03528582dd4eeb4eb41f9b9539140d', 'modifyDataType columnName=DEPLOY_TIME_, tableName=ACT_DMN_DEPLOYMENT; modifyDataType columnName=START_TIME_, tableName=ACT_DMN_HI_DECISION_EXECUTION; modifyDataType columnName=END_TIME_, tableName=ACT_DMN_HI_DECISION_EXECUTION', '', NULL, '4.9.1', NULL, NULL, '9805377294');
INSERT INTO `act_dmn_databasechangelog` VALUES ('6', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 6, 'EXECUTED', '8:646c6a061e0b6e8a62e69844ff96abb0', 'createIndex indexName=ACT_IDX_DEC_TBL_UNIQ, tableName=ACT_DMN_DECISION_TABLE', '', NULL, '4.9.1', NULL, NULL, '9805377294');
INSERT INTO `act_dmn_databasechangelog` VALUES ('7', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 7, 'EXECUTED', '8:215a499ff7ae77685b55355245b8b708', 'dropIndex indexName=ACT_IDX_DEC_TBL_UNIQ, tableName=ACT_DMN_DECISION_TABLE; renameTable newTableName=ACT_DMN_DECISION, oldTableName=ACT_DMN_DECISION_TABLE; createIndex indexName=ACT_IDX_DMN_DEC_UNIQ, tableName=ACT_DMN_DECISION', '', NULL, '4.9.1', NULL, NULL, '9805377294');
INSERT INTO `act_dmn_databasechangelog` VALUES ('8', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 8, 'EXECUTED', '8:5355bee389318afed91a11702f2df032', 'addColumn tableName=ACT_DMN_DECISION', '', NULL, '4.9.1', NULL, NULL, '9805377294');
INSERT INTO `act_dmn_databasechangelog` VALUES ('9', 'flowable', 'org/flowable/dmn/db/liquibase/flowable-dmn-db-changelog.xml', '2026-05-26 22:22:57', 9, 'EXECUTED', '8:0fe82086431b1953d293f0199f805876', 'createIndex indexName=ACT_IDX_DMN_INSTANCE_ID, tableName=ACT_DMN_HI_DECISION_EXECUTION', '', NULL, '4.9.1', NULL, NULL, '9805377294');

-- ----------------------------
-- Table structure for act_dmn_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_databasechangeloglock`;
CREATE TABLE `act_dmn_databasechangeloglock`  (
  `ID` int(0) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_databasechangeloglock
-- ----------------------------
INSERT INTO `act_dmn_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_dmn_decision
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_decision`;
CREATE TABLE `act_dmn_decision`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `VERSION_` int(0) NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DECISION_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_DMN_DEC_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_decision
-- ----------------------------

-- ----------------------------
-- Table structure for act_dmn_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_deployment`;
CREATE TABLE `act_dmn_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for act_dmn_deployment_resource
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_deployment_resource`;
CREATE TABLE `act_dmn_deployment_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_deployment_resource
-- ----------------------------

-- ----------------------------
-- Table structure for act_dmn_hi_decision_execution
-- ----------------------------
DROP TABLE IF EXISTS `act_dmn_hi_decision_execution`;
CREATE TABLE `act_dmn_hi_decision_execution`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DECISION_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NULL DEFAULT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `INSTANCE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `ACTIVITY_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `FAILED_` bit(1) NULL DEFAULT b'0',
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `EXECUTION_JSON_` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_DMN_INSTANCE_ID`(`INSTANCE_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_dmn_hi_decision_execution
-- ----------------------------

-- ----------------------------
-- Table structure for act_evt_log
-- ----------------------------
DROP TABLE IF EXISTS `act_evt_log`;
CREATE TABLE `act_evt_log`  (
  `LOG_NR_` bigint(0) NOT NULL AUTO_INCREMENT,
  `TYPE_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TIME_STAMP_` timestamp(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `USER_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DATA_` longblob NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `LOCK_TIME_` timestamp(3) NULL DEFAULT NULL,
  `IS_PROCESSED_` tinyint(0) NULL DEFAULT 0,
  PRIMARY KEY (`LOG_NR_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_evt_log
-- ----------------------------

-- ----------------------------
-- Table structure for act_fo_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_databasechangelog`;
CREATE TABLE `act_fo_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(0) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_databasechangelog
-- ----------------------------
INSERT INTO `act_fo_databasechangelog` VALUES ('1', 'activiti', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2026-05-26 22:22:57', 1, 'EXECUTED', '8:033ebf9380889aed7c453927ecc3250d', 'createTable tableName=ACT_FO_FORM_DEPLOYMENT; createTable tableName=ACT_FO_FORM_RESOURCE; createTable tableName=ACT_FO_FORM_DEFINITION; createTable tableName=ACT_FO_FORM_INSTANCE', '', NULL, '4.9.1', NULL, NULL, '9805377673');
INSERT INTO `act_fo_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2026-05-26 22:22:57', 2, 'EXECUTED', '8:986365ceb40445ce3b27a8e6b40f159b', 'addColumn tableName=ACT_FO_FORM_INSTANCE', '', NULL, '4.9.1', NULL, NULL, '9805377673');
INSERT INTO `act_fo_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2026-05-26 22:22:57', 3, 'EXECUTED', '8:abf482518ceb09830ef674e52c06bf15', 'dropColumn columnName=PARENT_DEPLOYMENT_ID_, tableName=ACT_FO_FORM_DEFINITION', '', NULL, '4.9.1', NULL, NULL, '9805377673');
INSERT INTO `act_fo_databasechangelog` VALUES ('4', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2026-05-26 22:22:57', 4, 'EXECUTED', '8:2087829f22a4b2298dbf530681c74854', 'modifyDataType columnName=DEPLOY_TIME_, tableName=ACT_FO_FORM_DEPLOYMENT; modifyDataType columnName=SUBMITTED_DATE_, tableName=ACT_FO_FORM_INSTANCE', '', NULL, '4.9.1', NULL, NULL, '9805377673');
INSERT INTO `act_fo_databasechangelog` VALUES ('5', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2026-05-26 22:22:57', 5, 'EXECUTED', '8:b4be732b89e5ca028bdd520c6ad4d446', 'createIndex indexName=ACT_IDX_FORM_DEF_UNIQ, tableName=ACT_FO_FORM_DEFINITION', '', NULL, '4.9.1', NULL, NULL, '9805377673');
INSERT INTO `act_fo_databasechangelog` VALUES ('6', 'flowable', 'org/flowable/form/db/liquibase/flowable-form-db-changelog.xml', '2026-05-26 22:22:57', 6, 'EXECUTED', '8:384bbd364a649b67c3ca1bcb72fe537f', 'createIndex indexName=ACT_IDX_FORM_TASK, tableName=ACT_FO_FORM_INSTANCE; createIndex indexName=ACT_IDX_FORM_PROC, tableName=ACT_FO_FORM_INSTANCE; createIndex indexName=ACT_IDX_FORM_SCOPE, tableName=ACT_FO_FORM_INSTANCE', '', NULL, '4.9.1', NULL, NULL, '9805377673');

-- ----------------------------
-- Table structure for act_fo_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_databasechangeloglock`;
CREATE TABLE `act_fo_databasechangeloglock`  (
  `ID` int(0) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_databasechangeloglock
-- ----------------------------
INSERT INTO `act_fo_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for act_fo_form_definition
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_form_definition`;
CREATE TABLE `act_fo_form_definition`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `VERSION_` int(0) NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_FORM_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_form_definition
-- ----------------------------

-- ----------------------------
-- Table structure for act_fo_form_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_form_deployment`;
CREATE TABLE `act_fo_form_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_form_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for act_fo_form_instance
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_form_instance`;
CREATE TABLE `act_fo_form_instance`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FORM_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TASK_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `SUBMITTED_DATE_` datetime(3) NULL DEFAULT NULL,
  `SUBMITTED_BY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `FORM_VALUES_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_FORM_TASK`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_IDX_FORM_PROC`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_FORM_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_form_instance
-- ----------------------------

-- ----------------------------
-- Table structure for act_fo_form_resource
-- ----------------------------
DROP TABLE IF EXISTS `act_fo_form_resource`;
CREATE TABLE `act_fo_form_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_fo_form_resource
-- ----------------------------

-- ----------------------------
-- Table structure for act_ge_bytearray
-- ----------------------------
DROP TABLE IF EXISTS `act_ge_bytearray`;
CREATE TABLE `act_ge_bytearray`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `BYTES_` longblob NULL,
  `GENERATED_` tinyint(0) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_FK_BYTEARR_DEPL`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_BYTEARR_DEPL` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_re_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ge_bytearray
-- ----------------------------
INSERT INTO `act_ge_bytearray` VALUES ('030cd546-590f-11f1-9976-fe3dc689b494', 1, 'var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000001737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E0020000787000000001147878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('030cd548-590f-11f1-9976-fe3dc689b494', 1, 'hist.var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000001737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E0020000787000000001147878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('3844771e-7205-11f1-bdda-fe3dc689b494', 1, 'hist.var-amount', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000000737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E002000078700000000201F47878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('38687a09-7205-11f1-bdda-fe3dc689b494', 1, 'hist.var-hours', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000000737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E0020000787000000001047878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('386e6d89-7205-11f1-bdda-fe3dc689b494', 1, 'hist.var-amount', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000000737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E00200007870000000021F407878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('67052343-590e-11f1-9976-fe3dc689b494', 1, 'leave-approval.bpmn20.xml', '67052342-590e-11f1-9976-fe3dc689b494', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C220A20202020202020202020202020786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E6365220A20202020202020202020202020786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E220A20202020202020202020202020747970654C616E67756167653D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D61220A2020202020202020202020202065787072657373696F6E4C616E67756167653D22687474703A2F2F7777772E77332E6F72672F313939392F5850617468220A202020202020202020202020207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D226C656176652D617070726F76616C22206E616D653D22E8AFB7E58187E5AEA1E689B9E6B581E7A88B2220697345786563757461626C653D2274727565223E0A202020203C73746172744576656E742069643D22737461727422206E616D653D22E5BC80E5A78B22202F3E0A202020203C757365725461736B2069643D226D616E616765722D617070726F766522206E616D653D22E983A8E997A8E7BB8FE79086E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B6D616E6167657249647D22202F3E0A202020203C6578636C7573697665476174657761792069643D22676174657761793122206E616D653D22E5AEA1E689B9E7BB93E69E9C22202F3E0A202020203C757365725461736B2069643D2268722D617070726F766522206E616D653D224852E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B68725573657249647D22202F3E0A202020203C656E644576656E742069643D22656E642D617070726F76656422206E616D653D22E5AEA1E689B9E9809AE8BF8722202F3E0A202020203C656E644576656E742069643D22656E642D72656A656374656422206E616D653D22E5AEA1E689B9E9A9B3E59B9E22202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77312220736F757263655265663D22737461727422207461726765745265663D226D616E616765722D617070726F766522202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77322220736F757263655265663D226D616E616765722D617070726F766522207461726765745265663D22676174657761793122202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77332220736F757263655265663D22676174657761793122207461726765745265663D2268722D617070726F7665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D2027415050524F5645277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77342220736F757263655265663D22676174657761793122207461726765745265663D22656E642D72656A6563746564223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D202752454A454354277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77352220736F757263655265663D2268722D617070726F766522207461726765745265663D22656E642D617070726F76656422202F3E0A20203C2F70726F636573733E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('abdfacad-590f-11f1-96b2-fe3dc689b494', 1, 'hist.var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000000737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E0020000787000000001027878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('bfb8de66-7206-11f1-bdda-fe3dc689b494', 1, 'var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000000737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E0020000787000000001057878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('bfb8de68-7206-11f1-bdda-fe3dc689b494', 1, 'hist.var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000000737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E0020000787000000001057878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('d7a7314e-7204-11f1-bdda-fe3dc689b494', 1, 'overtime-approval.bpmn20.xml', 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C220A20202020202020202020202020786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E6365220A20202020202020202020202020786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E220A20202020202020202020202020747970654C616E67756167653D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D61220A2020202020202020202020202065787072657373696F6E4C616E67756167653D22687474703A2F2F7777772E77332E6F72672F313939392F5850617468220A202020202020202020202020207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D226F76657274696D652D617070726F76616C22206E616D653D22E58AA0E78FADE5AEA1E689B9E6B581E7A88B2220697345786563757461626C653D2274727565223E0A202020203C73746172744576656E742069643D22737461727422206E616D653D22E5BC80E5A78B22202F3E0A202020203C757365725461736B2069643D226D616E616765722D617070726F766522206E616D653D22E983A8E997A8E7BB8FE79086E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B6D616E6167657249647D22202F3E0A202020203C6578636C7573697665476174657761792069643D22676174657761793122206E616D653D22E5AEA1E689B9E7BB93E69E9C22202F3E0A202020203C757365725461736B2069643D2268722D617070726F766522206E616D653D224852E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B617070726F76657249647D22202F3E0A202020203C656E644576656E742069643D22656E642D617070726F76656422206E616D653D22E5AEA1E689B9E9809AE8BF8722202F3E0A202020203C656E644576656E742069643D22656E642D72656A656374656422206E616D653D22E5AEA1E689B9E9A9B3E59B9E22202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77312220736F757263655265663D22737461727422207461726765745265663D226D616E616765722D617070726F766522202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77322220736F757263655265663D226D616E616765722D617070726F766522207461726765745265663D22676174657761793122202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77332220736F757263655265663D22676174657761793122207461726765745265663D2268722D617070726F7665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D2027415050524F5645277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77342220736F757263655265663D22676174657761793122207461726765745265663D22656E642D72656A6563746564223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D202752454A454354277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77352220736F757263655265663D2268722D617070726F766522207461726765745265663D22656E642D617070726F76656422202F3E0A20203C2F70726F636573733E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('d7a7314f-7204-11f1-bdda-fe3dc689b494', 1, 'travel-approval.bpmn20.xml', 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C220A20202020202020202020202020786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E6365220A20202020202020202020202020786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E220A20202020202020202020202020747970654C616E67756167653D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D61220A2020202020202020202020202065787072657373696F6E4C616E67756167653D22687474703A2F2F7777772E77332E6F72672F313939392F5850617468220A202020202020202020202020207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D2274726176656C2D617070726F76616C22206E616D653D22E587BAE5B7AEE5AEA1E689B9E6B581E7A88B2220697345786563757461626C653D2274727565223E0A202020203C73746172744576656E742069643D22737461727422206E616D653D22E5BC80E5A78B22202F3E0A202020203C757365725461736B2069643D226D616E616765722D617070726F766522206E616D653D22E983A8E997A8E7BB8FE79086E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B6D616E6167657249647D22202F3E0A202020203C6578636C7573697665476174657761792069643D22676174657761793122206E616D653D22E5AEA1E689B9E7BB93E69E9C22202F3E0A202020203C757365725461736B2069643D2268722D617070726F766522206E616D653D224852E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B617070726F76657249647D22202F3E0A202020203C656E644576656E742069643D22656E642D617070726F76656422206E616D653D22E5AEA1E689B9E9809AE8BF8722202F3E0A202020203C656E644576656E742069643D22656E642D72656A656374656422206E616D653D22E5AEA1E689B9E9A9B3E59B9E22202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77312220736F757263655265663D22737461727422207461726765745265663D226D616E616765722D617070726F766522202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77322220736F757263655265663D226D616E616765722D617070726F766522207461726765745265663D22676174657761793122202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77332220736F757263655265663D22676174657761793122207461726765745265663D2268722D617070726F7665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D2027415050524F5645277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77342220736F757263655265663D22676174657761793122207461726765745265663D22656E642D72656A6563746564223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D202752454A454354277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77352220736F757263655265663D2268722D617070726F766522207461726765745265663D22656E642D617070726F76656422202F3E0A20203C2F70726F636573733E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('d7a73150-7204-11f1-bdda-fe3dc689b494', 1, 'expense-approval.bpmn20.xml', 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C220A20202020202020202020202020786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E6365220A20202020202020202020202020786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E220A20202020202020202020202020747970654C616E67756167653D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D61220A2020202020202020202020202065787072657373696F6E4C616E67756167653D22687474703A2F2F7777772E77332E6F72672F313939392F5850617468220A202020202020202020202020207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D22657870656E73652D617070726F76616C22206E616D653D22E68AA5E99480E5AEA1E689B9E6B581E7A88B2220697345786563757461626C653D2274727565223E0A202020203C73746172744576656E742069643D22737461727422206E616D653D22E5BC80E5A78B22202F3E0A202020203C757365725461736B2069643D226D616E616765722D617070726F766522206E616D653D22E983A8E997A8E7BB8FE79086E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B6D616E6167657249647D22202F3E0A202020203C6578636C7573697665476174657761792069643D22676174657761793122206E616D653D22E5AEA1E689B9E7BB93E69E9C22202F3E0A202020203C757365725461736B2069643D2266696E616E63652D617070726F766522206E616D653D22E8B4A2E58AA1E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B617070726F76657249647D22202F3E0A202020203C656E644576656E742069643D22656E642D617070726F76656422206E616D653D22E5AEA1E689B9E9809AE8BF8722202F3E0A202020203C656E644576656E742069643D22656E642D72656A656374656422206E616D653D22E5AEA1E689B9E9A9B3E59B9E22202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77312220736F757263655265663D22737461727422207461726765745265663D226D616E616765722D617070726F766522202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77322220736F757263655265663D226D616E616765722D617070726F766522207461726765745265663D22676174657761793122202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77332220736F757263655265663D22676174657761793122207461726765745265663D2266696E616E63652D617070726F7665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D2027415050524F5645277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77342220736F757263655265663D22676174657761793122207461726765745265663D22656E642D72656A6563746564223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D202752454A454354277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77352220736F757263655265663D2266696E616E63652D617070726F766522207461726765745265663D22656E642D617070726F76656422202F3E0A20203C2F70726F636573733E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('d7a73151-7204-11f1-bdda-fe3dc689b494', 1, 'seal-approval.bpmn20.xml', 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C220A20202020202020202020202020786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E6365220A20202020202020202020202020786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E220A20202020202020202020202020747970654C616E67756167653D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D61220A2020202020202020202020202065787072657373696F6E4C616E67756167653D22687474703A2F2F7777772E77332E6F72672F313939392F5850617468220A202020202020202020202020207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D227365616C2D617070726F76616C22206E616D653D22E794A8E7ABA0E5AEA1E689B9E6B581E7A88B2220697345786563757461626C653D2274727565223E0A202020203C73746172744576656E742069643D22737461727422206E616D653D22E5BC80E5A78B22202F3E0A202020203C757365725461736B2069643D226D616E616765722D617070726F766522206E616D653D22E983A8E997A8E7BB8FE79086E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B6D616E6167657249647D22202F3E0A202020203C6578636C7573697665476174657761792069643D22676174657761793122206E616D653D22E5AEA1E689B9E7BB93E69E9C22202F3E0A202020203C757365725461736B2069643D2261646D696E2D617070726F766522206E616D653D22E8A18CE694BFE5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B617070726F76657249647D22202F3E0A202020203C656E644576656E742069643D22656E642D617070726F76656422206E616D653D22E5AEA1E689B9E9809AE8BF8722202F3E0A202020203C656E644576656E742069643D22656E642D72656A656374656422206E616D653D22E5AEA1E689B9E9A9B3E59B9E22202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77312220736F757263655265663D22737461727422207461726765745265663D226D616E616765722D617070726F766522202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77322220736F757263655265663D226D616E616765722D617070726F766522207461726765745265663D22676174657761793122202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77332220736F757263655265663D22676174657761793122207461726765745265663D2261646D696E2D617070726F7665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D2027415050524F5645277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77342220736F757263655265663D22676174657761793122207461726765745265663D22656E642D72656A6563746564223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D202752454A454354277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77352220736F757263655265663D2261646D696E2D617070726F766522207461726765745265663D22656E642D617070726F76656422202F3E0A20203C2F70726F636573733E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('d7a73152-7204-11f1-bdda-fe3dc689b494', 1, 'purchase-approval.bpmn20.xml', 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C220A20202020202020202020202020786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E6365220A20202020202020202020202020786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E220A20202020202020202020202020747970654C616E67756167653D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D61220A2020202020202020202020202065787072657373696F6E4C616E67756167653D22687474703A2F2F7777772E77332E6F72672F313939392F5850617468220A202020202020202020202020207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D2270757263686173652D617070726F76616C22206E616D653D22E98787E8B4ADE5AEA1E689B9E6B581E7A88B2220697345786563757461626C653D2274727565223E0A202020203C73746172744576656E742069643D22737461727422206E616D653D22E5BC80E5A78B22202F3E0A202020203C757365725461736B2069643D226D616E616765722D617070726F766522206E616D653D22E983A8E997A8E7BB8FE79086E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B6D616E6167657249647D22202F3E0A202020203C6578636C7573697665476174657761792069643D22676174657761793122206E616D653D22E5AEA1E689B9E7BB93E69E9C22202F3E0A202020203C757365725461736B2069643D2266696E616E63652D617070726F766522206E616D653D22E8B4A2E58AA1E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B617070726F76657249647D22202F3E0A202020203C656E644576656E742069643D22656E642D617070726F76656422206E616D653D22E5AEA1E689B9E9809AE8BF8722202F3E0A202020203C656E644576656E742069643D22656E642D72656A656374656422206E616D653D22E5AEA1E689B9E9A9B3E59B9E22202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77312220736F757263655265663D22737461727422207461726765745265663D226D616E616765722D617070726F766522202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77322220736F757263655265663D226D616E616765722D617070726F766522207461726765745265663D22676174657761793122202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77332220736F757263655265663D22676174657761793122207461726765745265663D2266696E616E63652D617070726F7665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D2027415050524F5645277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77342220736F757263655265663D22676174657761793122207461726765745265663D22656E642D72656A6563746564223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D202752454A454354277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77352220736F757263655265663D2266696E616E63652D617070726F766522207461726765745265663D22656E642D617070726F76656422202F3E0A20203C2F70726F636573733E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('d7a73153-7204-11f1-bdda-fe3dc689b494', 1, 'leave-approval.bpmn20.xml', 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 0x3C3F786D6C2076657273696F6E3D22312E302220656E636F64696E673D225554462D38223F3E0A3C646566696E6974696F6E7320786D6C6E733D22687474703A2F2F7777772E6F6D672E6F72672F737065632F42504D4E2F32303130303532342F4D4F44454C220A20202020202020202020202020786D6C6E733A7873693D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D612D696E7374616E6365220A20202020202020202020202020786D6C6E733A666C6F7761626C653D22687474703A2F2F666C6F7761626C652E6F72672F62706D6E220A20202020202020202020202020747970654C616E67756167653D22687474703A2F2F7777772E77332E6F72672F323030312F584D4C536368656D61220A2020202020202020202020202065787072657373696F6E4C616E67756167653D22687474703A2F2F7777772E77332E6F72672F313939392F5850617468220A202020202020202020202020207461726765744E616D6573706163653D22687474703A2F2F7777772E666C6F7761626C652E6F72672F70726F63657373646566223E0A20203C70726F636573732069643D226C656176652D617070726F76616C22206E616D653D22E8AFB7E58187E5AEA1E689B9E6B581E7A88B2220697345786563757461626C653D2274727565223E0A202020203C73746172744576656E742069643D22737461727422206E616D653D22E5BC80E5A78B22202F3E0A202020203C757365725461736B2069643D226D616E616765722D617070726F766522206E616D653D22E983A8E997A8E7BB8FE79086E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B6D616E6167657249647D22202F3E0A202020203C6578636C7573697665476174657761792069643D22676174657761793122206E616D653D22E5AEA1E689B9E7BB93E69E9C22202F3E0A202020203C757365725461736B2069643D2268722D617070726F766522206E616D653D224852E5AEA1E689B92220666C6F7761626C653A61737369676E65653D22247B68725573657249647D22202F3E0A202020203C656E644576656E742069643D22656E642D617070726F76656422206E616D653D22E5AEA1E689B9E9809AE8BF8722202F3E0A202020203C656E644576656E742069643D22656E642D72656A656374656422206E616D653D22E5AEA1E689B9E9A9B3E59B9E22202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77312220736F757263655265663D22737461727422207461726765745265663D226D616E616765722D617070726F766522202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77322220736F757263655265663D226D616E616765722D617070726F766522207461726765745265663D22676174657761793122202F3E0A202020203C73657175656E6365466C6F772069643D22666C6F77332220736F757263655265663D22676174657761793122207461726765745265663D2268722D617070726F7665223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D2027415050524F5645277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77342220736F757263655265663D22676174657761793122207461726765745265663D22656E642D72656A6563746564223E0A2020202020203C636F6E646974696F6E45787072657373696F6E207873693A747970653D2274466F726D616C45787072657373696F6E223E247B617070726F76616C526573756C74203D3D202752454A454354277D3C2F636F6E646974696F6E45787072657373696F6E3E0A202020203C2F73657175656E6365466C6F773E0A202020203C73657175656E6365466C6F772069643D22666C6F77352220736F757263655265663D2268722D617070726F766522207461726765745265663D22656E642D617070726F76656422202F3E0A20203C2F70726F636573733E0A3C2F646566696E6974696F6E733E0A, 0);
INSERT INTO `act_ge_bytearray` VALUES ('e0a17e16-590e-11f1-9976-fe3dc689b494', 1, 'var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000001737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E00200007870000000011E7878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('e0a1f348-590e-11f1-9976-fe3dc689b494', 1, 'hist.var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000001737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E00200007870000000011E7878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('e0c10234-5910-11f1-96b2-fe3dc689b494', 1, 'var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000000737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E0020000787000000001027878, NULL);
INSERT INTO `act_ge_bytearray` VALUES ('e0c10236-5910-11f1-96b2-fe3dc689b494', 1, 'hist.var-duration', NULL, 0xACED0005737200146A6176612E6D6174682E426967446563696D616C54C71557F981284F0300024900057363616C654C0006696E7456616C7400164C6A6176612F6D6174682F426967496E74656765723B787200106A6176612E6C616E672E4E756D62657286AC951D0B94E08B020000787000000000737200146A6176612E6D6174682E426967496E74656765728CFC9F1FA93BFB1D030006490008626974436F756E744900096269744C656E67746849001366697273744E6F6E7A65726F427974654E756D49000C6C6F776573745365744269744900067369676E756D5B00096D61676E69747564657400025B427871007E0002FFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFE00000001757200025B42ACF317F8060854E0020000787000000001027878, NULL);

-- ----------------------------
-- Table structure for act_ge_property
-- ----------------------------
DROP TABLE IF EXISTS `act_ge_property`;
CREATE TABLE `act_ge_property`  (
  `NAME_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `VALUE_` varchar(300) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`NAME_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ge_property
-- ----------------------------
INSERT INTO `act_ge_property` VALUES ('batch.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('cfg.execution-related-entities-count', 'true', 1);
INSERT INTO `act_ge_property` VALUES ('cfg.task-related-entities-count', 'true', 1);
INSERT INTO `act_ge_property` VALUES ('common.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('entitylink.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('eventsubscription.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('identitylink.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('job.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('next.dbid', '1', 1);
INSERT INTO `act_ge_property` VALUES ('schema.history', 'create(6.8.0.0)', 1);
INSERT INTO `act_ge_property` VALUES ('schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('task.schema.version', '6.8.0.0', 1);
INSERT INTO `act_ge_property` VALUES ('variable.schema.version', '6.8.0.0', 1);

-- ----------------------------
-- Table structure for act_hi_actinst
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_actinst`;
CREATE TABLE `act_hi_actinst`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT 1,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `ACT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CALL_PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ACT_NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ACT_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `ASSIGNEE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NOT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `TRANSACTION_ORDER_` int(0) NULL DEFAULT NULL,
  `DURATION_` bigint(0) NULL DEFAULT NULL,
  `DELETE_REASON_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_ACT_INST_START`(`START_TIME_`) USING BTREE,
  INDEX `ACT_IDX_HI_ACT_INST_END`(`END_TIME_`) USING BTREE,
  INDEX `ACT_IDX_HI_ACT_INST_PROCINST`(`PROC_INST_ID_`, `ACT_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_ACT_INST_EXEC`(`EXECUTION_ID_`, `ACT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_actinst
-- ----------------------------
INSERT INTO `act_hi_actinst` VALUES ('030cd551-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('030cd552-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('030cd553-590f-11f1-9976-fe3dc689b494', 2, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'manager-approve', '030cd554-590f-11f1-9976-fe3dc689b494', NULL, '部门经理审批', 'userTask', '1', '2026-05-26 22:27:23.575', '2026-05-26 22:27:33.470', 3, 9895, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('0710b4dc-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'flow2', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:34:39.808', '2026-05-26 22:34:39.808', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('0710dbed-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'gateway1', NULL, NULL, '审批结果', 'exclusiveGateway', NULL, '2026-05-26 22:34:39.809', '2026-05-26 22:34:39.809', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('0710dbee-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'flow3', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:34:39.809', '2026-05-26 22:34:39.809', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('0710dbef-5910-11f1-96b2-fe3dc689b494', 2, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'hr-approve', '0710dbf0-5910-11f1-96b2-fe3dc689b494', NULL, 'HR审批', 'userTask', NULL, '2026-05-26 22:34:39.809', '2026-05-26 22:34:39.846', 4, 37, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('07168141-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'flow5', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:34:39.846', '2026-05-26 22:34:39.846', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('07168142-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'end-approved', NULL, NULL, '审批通过', 'endEvent', NULL, '2026-05-26 22:34:39.846', '2026-05-26 22:34:39.846', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('08f2b0c7-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'flow2', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:27:33.470', '2026-05-26 22:27:33.470', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('08f2d7d8-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'gateway1', NULL, NULL, '审批结果', 'exclusiveGateway', NULL, '2026-05-26 22:27:33.471', '2026-05-26 22:27:33.477', 2, 6, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('08f3e949-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'flow3', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:27:33.478', '2026-05-26 22:27:33.478', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('08f3e94a-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'hr-approve', '08f4105b-590f-11f1-9976-fe3dc689b494', NULL, 'HR审批', 'userTask', NULL, '2026-05-26 22:27:33.478', NULL, 4, NULL, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('38449e34-7205-11f1-bdda-fe3dc689b494', 1, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-06-27 16:50:16.962', '2026-06-27 16:50:16.965', 1, 3, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('38453a75-7205-11f1-bdda-fe3dc689b494', 1, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 16:50:16.966', '2026-06-27 16:50:16.966', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('38453a76-7205-11f1-bdda-fe3dc689b494', 2, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'manager-approve', '3847d287-7205-11f1-bdda-fe3dc689b494', NULL, '部门经理审批', 'userTask', '1', '2026-06-27 16:50:16.966', '2026-06-27 17:06:21.997', 3, 965031, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('385d2f52-7205-11f1-bdda-fe3dc689b494', 1, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-06-27 16:50:17.123', '2026-06-27 16:50:17.123', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('385d5663-7205-11f1-bdda-fe3dc689b494', 1, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 16:50:17.124', '2026-06-27 16:50:17.124', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('385d5664-7205-11f1-bdda-fe3dc689b494', 2, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'manager-approve', '385d5665-7205-11f1-bdda-fe3dc689b494', NULL, '部门经理审批', 'userTask', '1', '2026-06-27 16:50:17.124', '2026-06-27 17:06:29.913', 3, 972789, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('38628690-7205-11f1-bdda-fe3dc689b494', 1, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-06-27 16:50:17.158', '2026-06-27 16:50:17.158', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('38628691-7205-11f1-bdda-fe3dc689b494', 1, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 16:50:17.158', '2026-06-27 16:50:17.158', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('3862ada2-7205-11f1-bdda-fe3dc689b494', 2, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'manager-approve', '3862ada3-7205-11f1-bdda-fe3dc689b494', NULL, '部门经理审批', 'userTask', '1', '2026-06-27 16:50:17.159', '2026-06-27 17:06:34.586', 3, 977427, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('38687a0f-7205-11f1-bdda-fe3dc689b494', 1, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-06-27 16:50:17.197', '2026-06-27 16:50:17.197', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('38687a10-7205-11f1-bdda-fe3dc689b494', 1, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 16:50:17.197', '2026-06-27 16:50:17.197', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('38687a11-7205-11f1-bdda-fe3dc689b494', 2, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'manager-approve', '38687a12-7205-11f1-bdda-fe3dc689b494', NULL, '部门经理审批', 'userTask', '1', '2026-06-27 16:50:17.197', '2026-06-27 17:06:39.048', 3, 981851, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('386e6d8f-7205-11f1-bdda-fe3dc689b494', 1, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-06-27 16:50:17.236', '2026-06-27 16:50:17.236', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('386e6d90-7205-11f1-bdda-fe3dc689b494', 1, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 16:50:17.236', '2026-06-27 16:50:17.236', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('386e6d91-7205-11f1-bdda-fe3dc689b494', 2, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'manager-approve', '386e94a2-7205-11f1-bdda-fe3dc689b494', NULL, '部门经理审批', 'userTask', '1', '2026-06-27 16:50:17.236', '2026-06-27 17:06:43.905', 3, 986669, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('777b9028-7207-11f1-bdda-fe3dc689b494', 1, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'flow2', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:22.012', '2026-06-27 17:06:22.012', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('777bb739-7207-11f1-bdda-fe3dc689b494', 1, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'gateway1', NULL, NULL, '审批结果', 'exclusiveGateway', NULL, '2026-06-27 17:06:22.013', '2026-06-27 17:06:22.014', 2, 1, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('777bde4a-7207-11f1-bdda-fe3dc689b494', 1, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'flow3', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:22.014', '2026-06-27 17:06:22.014', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('777bde4b-7207-11f1-bdda-fe3dc689b494', 2, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'finance-approve', '777bde4c-7207-11f1-bdda-fe3dc689b494', NULL, '财务审批', 'userTask', '2', '2026-06-27 17:06:22.014', '2026-06-27 17:06:22.047', 4, 33, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7780e75f-7207-11f1-bdda-fe3dc689b494', 1, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'flow5', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:22.047', '2026-06-27 17:06:22.047', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7780e760-7207-11f1-bdda-fe3dc689b494', 1, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', 'end-approved', NULL, NULL, '审批通过', 'endEvent', NULL, '2026-06-27 17:06:22.047', '2026-06-27 17:06:22.056', 2, 9, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7c315011-7207-11f1-bdda-fe3dc689b494', 1, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'flow2', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:29.914', '2026-06-27 17:06:29.914', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7c315012-7207-11f1-bdda-fe3dc689b494', 1, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'gateway1', NULL, NULL, '审批结果', 'exclusiveGateway', NULL, '2026-06-27 17:06:29.914', '2026-06-27 17:06:29.914', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7c315013-7207-11f1-bdda-fe3dc689b494', 1, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'flow3', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:29.914', '2026-06-27 17:06:29.914', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7c315014-7207-11f1-bdda-fe3dc689b494', 2, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'hr-approve', '7c315015-7207-11f1-bdda-fe3dc689b494', NULL, 'HR审批', 'userTask', '2', '2026-06-27 17:06:29.914', '2026-06-27 17:06:29.947', 4, 33, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7c365928-7207-11f1-bdda-fe3dc689b494', 1, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'flow5', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:29.947', '2026-06-27 17:06:29.947', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7c365929-7207-11f1-bdda-fe3dc689b494', 1, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', 'end-approved', NULL, NULL, '审批通过', 'endEvent', NULL, '2026-06-27 17:06:29.947', '2026-06-27 17:06:29.947', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7efa341a-7207-11f1-bdda-fe3dc689b494', 1, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'flow2', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:34.586', '2026-06-27 17:06:34.586', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7efa5b2b-7207-11f1-bdda-fe3dc689b494', 1, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'gateway1', NULL, NULL, '审批结果', 'exclusiveGateway', NULL, '2026-06-27 17:06:34.587', '2026-06-27 17:06:34.587', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7efa5b2c-7207-11f1-bdda-fe3dc689b494', 1, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'flow3', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:34.587', '2026-06-27 17:06:34.587', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7efa5b2d-7207-11f1-bdda-fe3dc689b494', 2, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'admin-approve', '7efa5b2e-7207-11f1-bdda-fe3dc689b494', NULL, '行政审批', 'userTask', '2', '2026-06-27 17:06:34.587', '2026-06-27 17:06:34.604', 4, 17, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7efcf341-7207-11f1-bdda-fe3dc689b494', 1, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'flow5', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:34.604', '2026-06-27 17:06:34.604', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('7efcf342-7207-11f1-bdda-fe3dc689b494', 1, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', 'end-approved', NULL, NULL, '审批通过', 'endEvent', NULL, '2026-06-27 17:06:34.604', '2026-06-27 17:06:34.604', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('81a30d03-7207-11f1-bdda-fe3dc689b494', 1, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'flow2', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:39.048', '2026-06-27 17:06:39.048', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('81a30d04-7207-11f1-bdda-fe3dc689b494', 1, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'gateway1', NULL, NULL, '审批结果', 'exclusiveGateway', NULL, '2026-06-27 17:06:39.048', '2026-06-27 17:06:39.048', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('81a30d05-7207-11f1-bdda-fe3dc689b494', 1, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'flow3', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:39.048', '2026-06-27 17:06:39.048', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('81a30d06-7207-11f1-bdda-fe3dc689b494', 2, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'hr-approve', '81a30d07-7207-11f1-bdda-fe3dc689b494', NULL, 'HR审批', 'userTask', '2', '2026-06-27 17:06:39.048', '2026-06-27 17:06:39.066', 4, 18, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('81a5cc2a-7207-11f1-bdda-fe3dc689b494', 1, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'flow5', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:39.066', '2026-06-27 17:06:39.066', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('81a7c7fb-7207-11f1-bdda-fe3dc689b494', 1, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', 'end-approved', NULL, NULL, '审批通过', 'endEvent', NULL, '2026-06-27 17:06:39.079', '2026-06-27 17:06:39.080', 2, 1, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('84882b9c-7207-11f1-bdda-fe3dc689b494', 1, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'flow2', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:43.905', '2026-06-27 17:06:43.905', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('84882b9d-7207-11f1-bdda-fe3dc689b494', 1, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'gateway1', NULL, NULL, '审批结果', 'exclusiveGateway', NULL, '2026-06-27 17:06:43.905', '2026-06-27 17:06:43.905', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('84882b9e-7207-11f1-bdda-fe3dc689b494', 1, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'flow3', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:43.905', '2026-06-27 17:06:43.905', 3, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('84882b9f-7207-11f1-bdda-fe3dc689b494', 2, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'finance-approve', '84882ba0-7207-11f1-bdda-fe3dc689b494', NULL, '财务审批', 'userTask', '2', '2026-06-27 17:06:43.905', '2026-06-27 17:06:43.922', 4, 17, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('848ac3b3-7207-11f1-bdda-fe3dc689b494', 1, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'flow5', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:06:43.922', '2026-06-27 17:06:43.922', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('848ac3b4-7207-11f1-bdda-fe3dc689b494', 1, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', 'end-approved', NULL, NULL, '审批通过', 'endEvent', NULL, '2026-06-27 17:06:43.922', '2026-06-27 17:06:43.922', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('abdfacb6-590f-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:32:06.830', 1, 16, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('abe244c7-590f-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:32:06.831', '2026-05-26 22:32:06.831', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('abe244c8-590f-11f1-96b2-fe3dc689b494', 2, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', 'manager-approve', 'abe48eb9-590f-11f1-96b2-fe3dc689b494', NULL, '部门经理审批', 'userTask', '1', '2026-05-26 22:32:06.831', '2026-05-26 22:34:39.807', 3, 152976, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('bfb8de71-7206-11f1-bdda-fe3dc689b494', 1, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de70-7206-11f1-bdda-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('bfb8de72-7206-11f1-bdda-fe3dc689b494', 1, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de70-7206-11f1-bdda-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('bfb8de73-7206-11f1-bdda-fe3dc689b494', 2, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de70-7206-11f1-bdda-fe3dc689b494', 'manager-approve', 'bfb8de74-7206-11f1-bdda-fe3dc689b494', NULL, '部门经理审批', 'userTask', '2', '2026-06-27 17:01:13.713', NULL, 3, NULL, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('e0a21a61-590e-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e0a21a60-590e-11f1-9976-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-05-26 22:26:25.833', '2026-05-26 22:26:25.837', 1, 4, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('e0a46452-590e-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e0a21a60-590e-11f1-9976-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:26:25.848', '2026-05-26 22:26:25.848', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('e0a46453-590e-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e0a21a60-590e-11f1-9976-fe3dc689b494', 'manager-approve', 'e0a6ae44-590e-11f1-9976-fe3dc689b494', NULL, '部门经理审批', 'userTask', NULL, '2026-05-26 22:26:25.848', NULL, 3, NULL, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('e0c1023f-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c1023e-5910-11f1-96b2-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029', 1, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('e0c10240-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c1023e-5910-11f1-96b2-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029', 2, 0, NULL, '');
INSERT INTO `act_hi_actinst` VALUES ('e0c10241-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c1023e-5910-11f1-96b2-fe3dc689b494', 'manager-approve', 'e0c10242-5910-11f1-96b2-fe3dc689b494', NULL, '部门经理审批', 'userTask', NULL, '2026-05-26 22:40:45.029', NULL, 3, NULL, NULL, '');

-- ----------------------------
-- Table structure for act_hi_attachment
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_attachment`;
CREATE TABLE `act_hi_attachment`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `URL_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CONTENT_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_attachment
-- ----------------------------

-- ----------------------------
-- Table structure for act_hi_comment
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_comment`;
CREATE TABLE `act_hi_comment`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TIME_` datetime(3) NOT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ACTION_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `MESSAGE_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `FULL_MSG_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_comment
-- ----------------------------
INSERT INTO `act_hi_comment` VALUES ('bfbd2437-7206-11f1-bdda-fe3dc689b494', 'event', '2026-06-27 17:01:13.741', NULL, 'bfb8de74-7206-11f1-bdda-fe3dc689b494', NULL, 'AddUserLink', '2_|_assignee', NULL);

-- ----------------------------
-- Table structure for act_hi_detail
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_detail`;
CREATE TABLE `act_hi_detail`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ACT_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `VAR_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `TIME_` datetime(3) NOT NULL,
  `BYTEARRAY_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DOUBLE_` double NULL DEFAULT NULL,
  `LONG_` bigint(0) NULL DEFAULT NULL,
  `TEXT_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TEXT2_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_PROC_INST`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_ACT_INST`(`ACT_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_TIME`(`TIME_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_NAME`(`NAME_`) USING BTREE,
  INDEX `ACT_IDX_HI_DETAIL_TASK_ID`(`TASK_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_detail
-- ----------------------------

-- ----------------------------
-- Table structure for act_hi_entitylink
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_entitylink`;
CREATE TABLE `act_hi_entitylink`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `LINK_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PARENT_ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REF_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REF_SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REF_SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ROOT_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ROOT_SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HIERARCHY_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_ENT_LNK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_ENT_LNK_REF_SCOPE`(`REF_SCOPE_ID_`, `REF_SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_ENT_LNK_ROOT_SCOPE`(`ROOT_SCOPE_ID_`, `ROOT_SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_ENT_LNK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_entitylink
-- ----------------------------

-- ----------------------------
-- Table structure for act_hi_identitylink
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_identitylink`;
CREATE TABLE `act_hi_identitylink`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `GROUP_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_USER`(`USER_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_TASK`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_IDENT_LNK_PROCINST`(`PROC_INST_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_identitylink
-- ----------------------------
INSERT INTO `act_hi_identitylink` VALUES ('030cd555-590f-11f1-9976-fe3dc689b494', NULL, 'assignee', '1', '030cd554-590f-11f1-9976-fe3dc689b494', '2026-05-26 22:27:23.575', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('030cd556-590f-11f1-9976-fe3dc689b494', NULL, 'participant', '1', NULL, '2026-05-26 22:27:23.575', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('38486ec8-7205-11f1-bdda-fe3dc689b494', NULL, 'assignee', '1', '3847d287-7205-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:16.987', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('384895d9-7205-11f1-bdda-fe3dc689b494', NULL, 'participant', '1', NULL, '2026-06-27 16:50:16.988', '3842f07a-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('385d5666-7205-11f1-bdda-fe3dc689b494', NULL, 'assignee', '1', '385d5665-7205-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:17.124', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('385d5667-7205-11f1-bdda-fe3dc689b494', NULL, 'participant', '1', NULL, '2026-06-27 16:50:17.124', '385d2f4a-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('3862ada4-7205-11f1-bdda-fe3dc689b494', NULL, 'assignee', '1', '3862ada3-7205-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:17.159', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('3862ada5-7205-11f1-bdda-fe3dc689b494', NULL, 'participant', '1', NULL, '2026-06-27 16:50:17.159', '38628688-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('3868a123-7205-11f1-bdda-fe3dc689b494', NULL, 'assignee', '1', '38687a12-7205-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:17.198', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('3868a124-7205-11f1-bdda-fe3dc689b494', NULL, 'participant', '1', NULL, '2026-06-27 16:50:17.198', '38687a06-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('386e94a3-7205-11f1-bdda-fe3dc689b494', NULL, 'assignee', '1', '386e94a2-7205-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:17.237', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('386e94a4-7205-11f1-bdda-fe3dc689b494', NULL, 'participant', '1', NULL, '2026-06-27 16:50:17.237', '386e6d85-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('777bde4d-7207-11f1-bdda-fe3dc689b494', NULL, 'assignee', '2', '777bde4c-7207-11f1-bdda-fe3dc689b494', '2026-06-27 17:06:22.014', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('777bde4e-7207-11f1-bdda-fe3dc689b494', NULL, 'participant', '2', NULL, '2026-06-27 17:06:22.014', '3842f07a-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('7c315016-7207-11f1-bdda-fe3dc689b494', NULL, 'assignee', '2', '7c315015-7207-11f1-bdda-fe3dc689b494', '2026-06-27 17:06:29.914', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('7c315017-7207-11f1-bdda-fe3dc689b494', NULL, 'participant', '2', NULL, '2026-06-27 17:06:29.914', '385d2f4a-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('7efa5b2f-7207-11f1-bdda-fe3dc689b494', NULL, 'assignee', '2', '7efa5b2e-7207-11f1-bdda-fe3dc689b494', '2026-06-27 17:06:34.587', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('7efa5b30-7207-11f1-bdda-fe3dc689b494', NULL, 'participant', '2', NULL, '2026-06-27 17:06:34.587', '38628688-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('81a30d08-7207-11f1-bdda-fe3dc689b494', NULL, 'assignee', '2', '81a30d07-7207-11f1-bdda-fe3dc689b494', '2026-06-27 17:06:39.048', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('81a30d09-7207-11f1-bdda-fe3dc689b494', NULL, 'participant', '2', NULL, '2026-06-27 17:06:39.048', '38687a06-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('84882ba1-7207-11f1-bdda-fe3dc689b494', NULL, 'assignee', '2', '84882ba0-7207-11f1-bdda-fe3dc689b494', '2026-06-27 17:06:43.905', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('84882ba2-7207-11f1-bdda-fe3dc689b494', NULL, 'participant', '2', NULL, '2026-06-27 17:06:43.905', '386e6d85-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('abe4b5ca-590f-11f1-96b2-fe3dc689b494', NULL, 'assignee', '1', 'abe48eb9-590f-11f1-96b2-fe3dc689b494', '2026-05-26 22:32:06.847', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('abe4b5cb-590f-11f1-96b2-fe3dc689b494', NULL, 'participant', '1', NULL, '2026-05-26 22:32:06.847', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('bfbd2435-7206-11f1-bdda-fe3dc689b494', NULL, 'assignee', '2', 'bfb8de74-7206-11f1-bdda-fe3dc689b494', '2026-06-27 17:01:13.741', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_identitylink` VALUES ('bfbd2436-7206-11f1-bdda-fe3dc689b494', NULL, 'participant', '2', NULL, '2026-06-27 17:01:13.741', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for act_hi_procinst
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_procinst`;
CREATE TABLE `act_hi_procinst`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT 1,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `BUSINESS_KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `START_TIME_` datetime(3) NOT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `DURATION_` bigint(0) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `START_ACT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `END_ACT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUPER_PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DELETE_REASON_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CALLBACK_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CALLBACK_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROPAGATED_STAGE_INST_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `BUSINESS_STATUS_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `PROC_INST_ID_`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_PRO_INST_END`(`END_TIME_`) USING BTREE,
  INDEX `ACT_IDX_HI_PRO_I_BUSKEY`(`BUSINESS_KEY_`) USING BTREE,
  INDEX `ACT_IDX_HI_PRO_SUPER_PROCINST`(`SUPER_PROCESS_INSTANCE_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_procinst
-- ----------------------------
INSERT INTO `act_hi_procinst` VALUES ('030cd545-590f-11f1-9976-fe3dc689b494', 1, '030cd545-590f-11f1-9976-fe3dc689b494', '2', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '2026-05-26 22:27:23.575', NULL, NULL, NULL, 'start', NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('3842f07a-7205-11f1-bdda-fe3dc689b494', 2, '3842f07a-7205-11f1-bdda-fe3dc689b494', '5', 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:16.951', '2026-06-27 17:06:22.080', 965129, NULL, 'start', 'end-approved', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('385d2f4a-7205-11f1-bdda-fe3dc689b494', 2, '385d2f4a-7205-11f1-bdda-fe3dc689b494', '6', 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:17.123', '2026-06-27 17:06:29.947', 972824, NULL, 'start', 'end-approved', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('38628688-7205-11f1-bdda-fe3dc689b494', 2, '38628688-7205-11f1-bdda-fe3dc689b494', '7', 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:17.158', '2026-06-27 17:06:34.619', 977461, NULL, 'start', 'end-approved', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('38687a06-7205-11f1-bdda-fe3dc689b494', 2, '38687a06-7205-11f1-bdda-fe3dc689b494', '8', 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:17.196', '2026-06-27 17:06:39.082', 981886, NULL, 'start', 'end-approved', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('386e6d85-7205-11f1-bdda-fe3dc689b494', 2, '386e6d85-7205-11f1-bdda-fe3dc689b494', '9', 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '2026-06-27 16:50:17.236', '2026-06-27 17:06:43.938', 986702, NULL, 'start', 'end-approved', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('abdfacaa-590f-11f1-96b2-fe3dc689b494', 2, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', '3', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '2026-05-26 22:32:06.814', '2026-05-26 22:34:39.868', 153054, NULL, 'start', 'end-approved', NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('bfb8de65-7206-11f1-bdda-fe3dc689b494', 1, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', '10', 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', '2026-06-27 17:01:13.713', NULL, NULL, NULL, 'start', NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('e09f5b35-590e-11f1-9976-fe3dc689b494', 1, 'e09f5b35-590e-11f1-9976-fe3dc689b494', '1', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '2026-05-26 22:26:25.815', NULL, NULL, NULL, 'start', NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_hi_procinst` VALUES ('e0c10233-5910-11f1-96b2-fe3dc689b494', 1, 'e0c10233-5910-11f1-96b2-fe3dc689b494', '4', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '2026-05-26 22:40:45.029', NULL, NULL, NULL, 'start', NULL, NULL, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for act_hi_taskinst
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_taskinst`;
CREATE TABLE `act_hi_taskinst`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT 1,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_DEF_KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROPAGATED_STAGE_INST_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PARENT_TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ASSIGNEE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NOT NULL,
  `CLAIM_TIME_` datetime(3) NULL DEFAULT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `DURATION_` bigint(0) NULL DEFAULT NULL,
  `DELETE_REASON_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PRIORITY_` int(0) NULL DEFAULT NULL,
  `DUE_DATE_` datetime(3) NULL DEFAULT NULL,
  `FORM_KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  `LAST_UPDATED_TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_TASK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_TASK_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_TASK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_TASK_INST_PROCINST`(`PROC_INST_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_taskinst
-- ----------------------------
INSERT INTO `act_hi_taskinst` VALUES ('030cd554-590f-11f1-9976-fe3dc689b494', 2, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'manager-approve', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, '1', '2026-05-26 22:27:23.575', NULL, '2026-05-26 22:27:33.466', 9891, NULL, 50, NULL, NULL, NULL, '', '2026-05-26 22:27:33.466');
INSERT INTO `act_hi_taskinst` VALUES ('0710dbf0-5910-11f1-96b2-fe3dc689b494', 2, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'hr-approve', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, 'HR审批', NULL, NULL, NULL, NULL, '2026-05-26 22:34:39.809', NULL, '2026-05-26 22:34:39.844', 35, NULL, 50, NULL, NULL, NULL, '', '2026-05-26 22:34:39.844');
INSERT INTO `act_hi_taskinst` VALUES ('08f4105b-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'hr-approve', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, 'HR审批', NULL, NULL, NULL, NULL, '2026-05-26 22:27:33.478', NULL, NULL, NULL, NULL, 50, NULL, NULL, NULL, '', '2026-05-26 22:27:33.479');
INSERT INTO `act_hi_taskinst` VALUES ('3847d287-7205-11f1-bdda-fe3dc689b494', 2, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', NULL, 'manager-approve', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, '1', '2026-06-27 16:50:16.966', NULL, '2026-06-27 17:06:21.997', 965031, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:21.997');
INSERT INTO `act_hi_taskinst` VALUES ('385d5665-7205-11f1-bdda-fe3dc689b494', 2, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', NULL, 'manager-approve', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, '1', '2026-06-27 16:50:17.124', NULL, '2026-06-27 17:06:29.896', 972772, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:29.896');
INSERT INTO `act_hi_taskinst` VALUES ('3862ada3-7205-11f1-bdda-fe3dc689b494', 2, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', NULL, 'manager-approve', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, '1', '2026-06-27 16:50:17.159', NULL, '2026-06-27 17:06:34.570', 977411, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:34.570');
INSERT INTO `act_hi_taskinst` VALUES ('38687a12-7205-11f1-bdda-fe3dc689b494', 2, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', NULL, 'manager-approve', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, '1', '2026-06-27 16:50:17.197', NULL, '2026-06-27 17:06:39.048', 981851, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:39.048');
INSERT INTO `act_hi_taskinst` VALUES ('386e94a2-7205-11f1-bdda-fe3dc689b494', 2, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', NULL, 'manager-approve', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, '1', '2026-06-27 16:50:17.236', NULL, '2026-06-27 17:06:43.905', 986669, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:43.905');
INSERT INTO `act_hi_taskinst` VALUES ('777bde4c-7207-11f1-bdda-fe3dc689b494', 2, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', NULL, 'finance-approve', '3842f07a-7205-11f1-bdda-fe3dc689b494', '38447723-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '财务审批', NULL, NULL, NULL, '2', '2026-06-27 17:06:22.014', NULL, '2026-06-27 17:06:22.047', 33, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:22.047');
INSERT INTO `act_hi_taskinst` VALUES ('7c315015-7207-11f1-bdda-fe3dc689b494', 2, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', NULL, 'hr-approve', '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f51-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, 'HR审批', NULL, NULL, NULL, '2', '2026-06-27 17:06:29.914', NULL, '2026-06-27 17:06:29.947', 33, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:29.947');
INSERT INTO `act_hi_taskinst` VALUES ('7efa5b2e-7207-11f1-bdda-fe3dc689b494', 2, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', NULL, 'admin-approve', '38628688-7205-11f1-bdda-fe3dc689b494', '3862868f-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '行政审批', NULL, NULL, NULL, '2', '2026-06-27 17:06:34.587', NULL, '2026-06-27 17:06:34.604', 17, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:34.604');
INSERT INTO `act_hi_taskinst` VALUES ('81a30d07-7207-11f1-bdda-fe3dc689b494', 2, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', NULL, 'hr-approve', '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a0e-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, 'HR审批', NULL, NULL, NULL, '2', '2026-06-27 17:06:39.048', NULL, '2026-06-27 17:06:39.066', 18, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:39.066');
INSERT INTO `act_hi_taskinst` VALUES ('84882ba0-7207-11f1-bdda-fe3dc689b494', 2, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', NULL, 'finance-approve', '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d8e-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '财务审批', NULL, NULL, NULL, '2', '2026-06-27 17:06:43.905', NULL, '2026-06-27 17:06:43.922', 17, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:06:43.922');
INSERT INTO `act_hi_taskinst` VALUES ('abe48eb9-590f-11f1-96b2-fe3dc689b494', 2, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'manager-approve', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacb5-590f-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, '1', '2026-05-26 22:32:06.831', NULL, '2026-05-26 22:34:39.791', 152960, NULL, 50, NULL, NULL, NULL, '', '2026-05-26 22:34:39.791');
INSERT INTO `act_hi_taskinst` VALUES ('bfb8de74-7206-11f1-bdda-fe3dc689b494', 2, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', NULL, 'manager-approve', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de70-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, '2', '2026-06-27 17:01:13.713', NULL, NULL, NULL, NULL, 50, NULL, NULL, NULL, '', '2026-06-27 17:01:13.741');
INSERT INTO `act_hi_taskinst` VALUES ('e0a6ae44-590e-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'manager-approve', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e0a21a60-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, NULL, '2026-05-26 22:26:25.848', NULL, NULL, NULL, NULL, 50, NULL, NULL, NULL, '', '2026-05-26 22:26:25.864');
INSERT INTO `act_hi_taskinst` VALUES ('e0c10242-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'manager-approve', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c1023e-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, NULL, NULL, '2026-05-26 22:40:45.029', NULL, NULL, NULL, NULL, 50, NULL, NULL, NULL, '', '2026-05-26 22:40:45.029');

-- ----------------------------
-- Table structure for act_hi_tsk_log
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_tsk_log`;
CREATE TABLE `act_hi_tsk_log`  (
  `ID_` bigint(0) NOT NULL AUTO_INCREMENT,
  `TYPE_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `TIME_STAMP_` timestamp(3) NOT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DATA_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_tsk_log
-- ----------------------------

-- ----------------------------
-- Table structure for act_hi_varinst
-- ----------------------------
DROP TABLE IF EXISTS `act_hi_varinst`;
CREATE TABLE `act_hi_varinst`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT 1,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `VAR_TYPE_` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `BYTEARRAY_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DOUBLE_` double NULL DEFAULT NULL,
  `LONG_` bigint(0) NULL DEFAULT NULL,
  `TEXT_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TEXT2_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LAST_UPDATED_TIME_` datetime(3) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_PROCVAR_NAME_TYPE`(`NAME_`, `VAR_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_VAR_SCOPE_ID_TYPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_VAR_SUB_ID_TYPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_HI_PROCVAR_PROC_INST`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_PROCVAR_TASK_ID`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_IDX_HI_PROCVAR_EXE`(`EXECUTION_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_hi_varinst
-- ----------------------------
INSERT INTO `act_hi_varinst` VALUES ('030cd547-590f-11f1-9976-fe3dc689b494', 0, '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 'duration', 'serializable', NULL, NULL, NULL, '030cd548-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575');
INSERT INTO `act_hi_varinst` VALUES ('030cd549-590f-11f1-9976-fe3dc689b494', 0, '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 'hrUserId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575');
INSERT INTO `act_hi_varinst` VALUES ('030cd54a-590f-11f1-9976-fe3dc689b494', 0, '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 'leaveType', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'SICK', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575');
INSERT INTO `act_hi_varinst` VALUES ('030cd54b-590f-11f1-9976-fe3dc689b494', 0, '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 'endDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-11', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575');
INSERT INTO `act_hi_varinst` VALUES ('030cd54c-590f-11f1-9976-fe3dc689b494', 1, '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 'approvalResult', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'APPROVE', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:33.466');
INSERT INTO `act_hi_varinst` VALUES ('030cd54d-590f-11f1-9976-fe3dc689b494', 0, '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575');
INSERT INTO `act_hi_varinst` VALUES ('030cd54e-590f-11f1-9976-fe3dc689b494', 0, '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575');
INSERT INTO `act_hi_varinst` VALUES ('030cd54f-590f-11f1-9976-fe3dc689b494', 0, '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 'startDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-10', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575');
INSERT INTO `act_hi_varinst` VALUES ('3843178b-7205-11f1-bdda-fe3dc689b494', 0, '3842f07a-7205-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', NULL, 'expenseType', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'TRAVEL', NULL, '2026-06-27 16:50:16.953', '2026-06-27 16:50:16.953');
INSERT INTO `act_hi_varinst` VALUES ('3844771d-7205-11f1-bdda-fe3dc689b494', 0, '3842f07a-7205-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', NULL, 'amount', 'serializable', NULL, NULL, NULL, '3844771e-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, '2026-06-27 16:50:16.961', '2026-06-27 16:50:16.961');
INSERT INTO `act_hi_varinst` VALUES ('3844771f-7205-11f1-bdda-fe3dc689b494', 1, '3842f07a-7205-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', NULL, 'approvalResult', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'APPROVE', NULL, '2026-06-27 16:50:16.961', '2026-06-27 17:06:21.997');
INSERT INTO `act_hi_varinst` VALUES ('38447720-7205-11f1-bdda-fe3dc689b494', 0, '3842f07a-7205-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', NULL, 'approverId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, '2026-06-27 16:50:16.961', '2026-06-27 16:50:16.961');
INSERT INTO `act_hi_varinst` VALUES ('38447721-7205-11f1-bdda-fe3dc689b494', 0, '3842f07a-7205-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:16.961', '2026-06-27 16:50:16.961');
INSERT INTO `act_hi_varinst` VALUES ('38447722-7205-11f1-bdda-fe3dc689b494', 0, '3842f07a-7205-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:16.961', '2026-06-27 16:50:16.961');
INSERT INTO `act_hi_varinst` VALUES ('385d2f4b-7205-11f1-bdda-fe3dc689b494', 1, '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', NULL, 'approvalResult', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'APPROVE', NULL, '2026-06-27 16:50:17.123', '2026-06-27 17:06:29.896');
INSERT INTO `act_hi_varinst` VALUES ('385d2f4c-7205-11f1-bdda-fe3dc689b494', 0, '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', NULL, 'approverId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, '2026-06-27 16:50:17.123', '2026-06-27 16:50:17.123');
INSERT INTO `act_hi_varinst` VALUES ('385d2f4d-7205-11f1-bdda-fe3dc689b494', 0, '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', NULL, 'destination', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'Beijing', NULL, '2026-06-27 16:50:17.123', '2026-06-27 16:50:17.123');
INSERT INTO `act_hi_varinst` VALUES ('385d2f4e-7205-11f1-bdda-fe3dc689b494', 0, '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', NULL, 'days', 'integer', NULL, NULL, NULL, NULL, NULL, 3, '3', NULL, '2026-06-27 16:50:17.123', '2026-06-27 16:50:17.123');
INSERT INTO `act_hi_varinst` VALUES ('385d2f4f-7205-11f1-bdda-fe3dc689b494', 0, '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:17.123', '2026-06-27 16:50:17.123');
INSERT INTO `act_hi_varinst` VALUES ('385d2f50-7205-11f1-bdda-fe3dc689b494', 0, '385d2f4a-7205-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:17.123', '2026-06-27 16:50:17.123');
INSERT INTO `act_hi_varinst` VALUES ('38628689-7205-11f1-bdda-fe3dc689b494', 0, '38628688-7205-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', NULL, 'docName', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'Contract.pdf', NULL, '2026-06-27 16:50:17.158', '2026-06-27 16:50:17.158');
INSERT INTO `act_hi_varinst` VALUES ('3862868a-7205-11f1-bdda-fe3dc689b494', 1, '38628688-7205-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', NULL, 'approvalResult', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'APPROVE', NULL, '2026-06-27 16:50:17.158', '2026-06-27 17:06:34.570');
INSERT INTO `act_hi_varinst` VALUES ('3862868b-7205-11f1-bdda-fe3dc689b494', 0, '38628688-7205-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', NULL, 'approverId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, '2026-06-27 16:50:17.158', '2026-06-27 16:50:17.158');
INSERT INTO `act_hi_varinst` VALUES ('3862868c-7205-11f1-bdda-fe3dc689b494', 0, '38628688-7205-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', NULL, 'sealType', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'COMPANY', NULL, '2026-06-27 16:50:17.158', '2026-06-27 16:50:17.158');
INSERT INTO `act_hi_varinst` VALUES ('3862868d-7205-11f1-bdda-fe3dc689b494', 0, '38628688-7205-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:17.158', '2026-06-27 16:50:17.158');
INSERT INTO `act_hi_varinst` VALUES ('3862868e-7205-11f1-bdda-fe3dc689b494', 0, '38628688-7205-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:17.158', '2026-06-27 16:50:17.158');
INSERT INTO `act_hi_varinst` VALUES ('38687a08-7205-11f1-bdda-fe3dc689b494', 0, '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', NULL, 'hours', 'serializable', NULL, NULL, NULL, '38687a09-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, '2026-06-27 16:50:17.197', '2026-06-27 16:50:17.197');
INSERT INTO `act_hi_varinst` VALUES ('38687a0a-7205-11f1-bdda-fe3dc689b494', 1, '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', NULL, 'approvalResult', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'APPROVE', NULL, '2026-06-27 16:50:17.197', '2026-06-27 17:06:39.048');
INSERT INTO `act_hi_varinst` VALUES ('38687a0b-7205-11f1-bdda-fe3dc689b494', 0, '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', NULL, 'approverId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, '2026-06-27 16:50:17.197', '2026-06-27 16:50:17.197');
INSERT INTO `act_hi_varinst` VALUES ('38687a0c-7205-11f1-bdda-fe3dc689b494', 0, '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:17.197', '2026-06-27 16:50:17.197');
INSERT INTO `act_hi_varinst` VALUES ('38687a0d-7205-11f1-bdda-fe3dc689b494', 0, '38687a06-7205-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:17.197', '2026-06-27 16:50:17.197');
INSERT INTO `act_hi_varinst` VALUES ('386e6d86-7205-11f1-bdda-fe3dc689b494', 0, '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', NULL, 'itemName', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'Laptop', NULL, '2026-06-27 16:50:17.236', '2026-06-27 16:50:17.236');
INSERT INTO `act_hi_varinst` VALUES ('386e6d88-7205-11f1-bdda-fe3dc689b494', 0, '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', NULL, 'amount', 'serializable', NULL, NULL, NULL, '386e6d89-7205-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, '2026-06-27 16:50:17.236', '2026-06-27 16:50:17.236');
INSERT INTO `act_hi_varinst` VALUES ('386e6d8a-7205-11f1-bdda-fe3dc689b494', 1, '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', NULL, 'approvalResult', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'APPROVE', NULL, '2026-06-27 16:50:17.236', '2026-06-27 17:06:43.905');
INSERT INTO `act_hi_varinst` VALUES ('386e6d8b-7205-11f1-bdda-fe3dc689b494', 0, '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', NULL, 'approverId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, '2026-06-27 16:50:17.236', '2026-06-27 16:50:17.236');
INSERT INTO `act_hi_varinst` VALUES ('386e6d8c-7205-11f1-bdda-fe3dc689b494', 0, '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:17.236', '2026-06-27 16:50:17.236');
INSERT INTO `act_hi_varinst` VALUES ('386e6d8d-7205-11f1-bdda-fe3dc689b494', 0, '386e6d85-7205-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-06-27 16:50:17.236', '2026-06-27 16:50:17.236');
INSERT INTO `act_hi_varinst` VALUES ('abdfacac-590f-11f1-96b2-fe3dc689b494', 0, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, 'duration', 'serializable', NULL, NULL, NULL, 'abdfacad-590f-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:32:06.814');
INSERT INTO `act_hi_varinst` VALUES ('abdfacae-590f-11f1-96b2-fe3dc689b494', 0, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, 'hrUserId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:32:06.814');
INSERT INTO `act_hi_varinst` VALUES ('abdfacaf-590f-11f1-96b2-fe3dc689b494', 0, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, 'leaveType', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'ANNUAL', NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:32:06.814');
INSERT INTO `act_hi_varinst` VALUES ('abdfacb0-590f-11f1-96b2-fe3dc689b494', 0, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, 'endDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-29', NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:32:06.814');
INSERT INTO `act_hi_varinst` VALUES ('abdfacb1-590f-11f1-96b2-fe3dc689b494', 1, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, 'approvalResult', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'APPROVE', NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:34:39.791');
INSERT INTO `act_hi_varinst` VALUES ('abdfacb2-590f-11f1-96b2-fe3dc689b494', 0, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:32:06.814');
INSERT INTO `act_hi_varinst` VALUES ('abdfacb3-590f-11f1-96b2-fe3dc689b494', 0, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:32:06.814');
INSERT INTO `act_hi_varinst` VALUES ('abdfacb4-590f-11f1-96b2-fe3dc689b494', 0, 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', NULL, 'startDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-28', NULL, '2026-05-26 22:32:06.814', '2026-05-26 22:32:06.814');
INSERT INTO `act_hi_varinst` VALUES ('bfb8de67-7206-11f1-bdda-fe3dc689b494', 0, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'duration', 'serializable', NULL, NULL, NULL, 'bfb8de68-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713');
INSERT INTO `act_hi_varinst` VALUES ('bfb8de69-7206-11f1-bdda-fe3dc689b494', 0, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'hrUserId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713');
INSERT INTO `act_hi_varinst` VALUES ('bfb8de6a-7206-11f1-bdda-fe3dc689b494', 0, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'leaveType', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'ANNUAL', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713');
INSERT INTO `act_hi_varinst` VALUES ('bfb8de6b-7206-11f1-bdda-fe3dc689b494', 0, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'endDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-07-03', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713');
INSERT INTO `act_hi_varinst` VALUES ('bfb8de6c-7206-11f1-bdda-fe3dc689b494', 0, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'approvalResult', 'null', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713');
INSERT INTO `act_hi_varinst` VALUES ('bfb8de6d-7206-11f1-bdda-fe3dc689b494', 0, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713');
INSERT INTO `act_hi_varinst` VALUES ('bfb8de6e-7206-11f1-bdda-fe3dc689b494', 0, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '6', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713');
INSERT INTO `act_hi_varinst` VALUES ('bfb8de6f-7206-11f1-bdda-fe3dc689b494', 0, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'startDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-29', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713');
INSERT INTO `act_hi_varinst` VALUES ('e0a1a527-590e-11f1-9976-fe3dc689b494', 0, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'duration', 'serializable', NULL, NULL, NULL, 'e0a1f348-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, '2026-05-26 22:26:25.832', '2026-05-26 22:26:25.832');
INSERT INTO `act_hi_varinst` VALUES ('e0a1f349-590e-11f1-9976-fe3dc689b494', 0, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'hrUserId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '2026-05-26 22:26:25.832', '2026-05-26 22:26:25.832');
INSERT INTO `act_hi_varinst` VALUES ('e0a1f34a-590e-11f1-9976-fe3dc689b494', 0, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'leaveType', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'ANNUAL', NULL, '2026-05-26 22:26:25.832', '2026-05-26 22:26:25.832');
INSERT INTO `act_hi_varinst` VALUES ('e0a1f34b-590e-11f1-9976-fe3dc689b494', 0, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'endDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-03', NULL, '2026-05-26 22:26:25.832', '2026-05-26 22:26:25.832');
INSERT INTO `act_hi_varinst` VALUES ('e0a1f34c-590e-11f1-9976-fe3dc689b494', 0, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'approvalResult', 'null', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-26 22:26:25.832', '2026-05-26 22:26:25.832');
INSERT INTO `act_hi_varinst` VALUES ('e0a1f34d-590e-11f1-9976-fe3dc689b494', 0, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '2026-05-26 22:26:25.832', '2026-05-26 22:26:25.832');
INSERT INTO `act_hi_varinst` VALUES ('e0a1f34e-590e-11f1-9976-fe3dc689b494', 0, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '2026-05-26 22:26:25.832', '2026-05-26 22:26:25.832');
INSERT INTO `act_hi_varinst` VALUES ('e0a1f34f-590e-11f1-9976-fe3dc689b494', 0, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'startDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-01', NULL, '2026-05-26 22:26:25.832', '2026-05-26 22:26:25.832');
INSERT INTO `act_hi_varinst` VALUES ('e0c10235-5910-11f1-96b2-fe3dc689b494', 0, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'duration', 'serializable', NULL, NULL, NULL, 'e0c10236-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029');
INSERT INTO `act_hi_varinst` VALUES ('e0c10237-5910-11f1-96b2-fe3dc689b494', 0, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'hrUserId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029');
INSERT INTO `act_hi_varinst` VALUES ('e0c10238-5910-11f1-96b2-fe3dc689b494', 0, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'leaveType', 'string', NULL, NULL, NULL, NULL, NULL, NULL, 'OTHER', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029');
INSERT INTO `act_hi_varinst` VALUES ('e0c10239-5910-11f1-96b2-fe3dc689b494', 0, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'endDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-28', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029');
INSERT INTO `act_hi_varinst` VALUES ('e0c1023a-5910-11f1-96b2-fe3dc689b494', 0, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'approvalResult', 'null', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029');
INSERT INTO `act_hi_varinst` VALUES ('e0c1023b-5910-11f1-96b2-fe3dc689b494', 0, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'managerId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029');
INSERT INTO `act_hi_varinst` VALUES ('e0c1023c-5910-11f1-96b2-fe3dc689b494', 0, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'applicantId', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '5', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029');
INSERT INTO `act_hi_varinst` VALUES ('e0c1023d-5910-11f1-96b2-fe3dc689b494', 0, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'startDate', 'string', NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-26', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029');

-- ----------------------------
-- Table structure for act_procdef_info
-- ----------------------------
DROP TABLE IF EXISTS `act_procdef_info`;
CREATE TABLE `act_procdef_info`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `INFO_JSON_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_UNIQ_INFO_PROCDEF`(`PROC_DEF_ID_`) USING BTREE,
  INDEX `ACT_IDX_INFO_PROCDEF`(`PROC_DEF_ID_`) USING BTREE,
  INDEX `ACT_FK_INFO_JSON_BA`(`INFO_JSON_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_INFO_JSON_BA` FOREIGN KEY (`INFO_JSON_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_INFO_PROCDEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_procdef_info
-- ----------------------------

-- ----------------------------
-- Table structure for act_re_deployment
-- ----------------------------
DROP TABLE IF EXISTS `act_re_deployment`;
CREATE TABLE `act_re_deployment`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  `DEPLOY_TIME_` timestamp(3) NULL DEFAULT NULL,
  `DERIVED_FROM_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DERIVED_FROM_ROOT_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ENGINE_VERSION_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_re_deployment
-- ----------------------------
INSERT INTO `act_re_deployment` VALUES ('67052342-590e-11f1-9976-fe3dc689b494', 'SpringBootAutoDeployment', NULL, NULL, '', '2026-05-26 22:23:01.798', NULL, NULL, '67052342-590e-11f1-9976-fe3dc689b494', NULL);
INSERT INTO `act_re_deployment` VALUES ('d7a7314d-7204-11f1-bdda-fe3dc689b494', 'SpringBootAutoDeployment', NULL, NULL, '', '2026-06-27 16:47:34.869', NULL, NULL, 'd7a7314d-7204-11f1-bdda-fe3dc689b494', NULL);

-- ----------------------------
-- Table structure for act_re_model
-- ----------------------------
DROP TABLE IF EXISTS `act_re_model`;
CREATE TABLE `act_re_model`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LAST_UPDATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `VERSION_` int(0) NULL DEFAULT NULL,
  `META_INFO_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EDITOR_SOURCE_VALUE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EDITOR_SOURCE_EXTRA_VALUE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_FK_MODEL_SOURCE`(`EDITOR_SOURCE_VALUE_ID_`) USING BTREE,
  INDEX `ACT_FK_MODEL_SOURCE_EXTRA`(`EDITOR_SOURCE_EXTRA_VALUE_ID_`) USING BTREE,
  INDEX `ACT_FK_MODEL_DEPLOYMENT`(`DEPLOYMENT_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_MODEL_DEPLOYMENT` FOREIGN KEY (`DEPLOYMENT_ID_`) REFERENCES `act_re_deployment` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_MODEL_SOURCE` FOREIGN KEY (`EDITOR_SOURCE_VALUE_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_MODEL_SOURCE_EXTRA` FOREIGN KEY (`EDITOR_SOURCE_EXTRA_VALUE_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_re_model
-- ----------------------------

-- ----------------------------
-- Table structure for act_re_procdef
-- ----------------------------
DROP TABLE IF EXISTS `act_re_procdef`;
CREATE TABLE `act_re_procdef`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `VERSION_` int(0) NOT NULL,
  `DEPLOYMENT_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DGRM_RESOURCE_NAME_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HAS_START_FORM_KEY_` tinyint(0) NULL DEFAULT NULL,
  `HAS_GRAPHICAL_NOTATION_` tinyint(0) NULL DEFAULT NULL,
  `SUSPENSION_STATE_` int(0) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  `ENGINE_VERSION_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DERIVED_FROM_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DERIVED_FROM_ROOT_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DERIVED_VERSION_` int(0) NOT NULL DEFAULT 0,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_UNIQ_PROCDEF`(`KEY_`, `VERSION_`, `DERIVED_VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_re_procdef
-- ----------------------------
INSERT INTO `act_re_procdef` VALUES ('expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', 1, 'http://www.flowable.org/processdef', '报销审批流程', 'expense-approval', 1, 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 'expense-approval.bpmn20.xml', NULL, NULL, 0, 0, 1, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 1, 'http://www.flowable.org/processdef', '请假审批流程', 'leave-approval', 1, '67052342-590e-11f1-9976-fe3dc689b494', 'leave-approval.bpmn20.xml', NULL, NULL, 0, 0, 1, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', 1, 'http://www.flowable.org/processdef', '请假审批流程', 'leave-approval', 2, 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 'leave-approval.bpmn20.xml', NULL, NULL, 0, 0, 1, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', 1, 'http://www.flowable.org/processdef', '加班审批流程', 'overtime-approval', 1, 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 'overtime-approval.bpmn20.xml', NULL, NULL, 0, 0, 1, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', 1, 'http://www.flowable.org/processdef', '采购审批流程', 'purchase-approval', 1, 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 'purchase-approval.bpmn20.xml', NULL, NULL, 0, 0, 1, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', 1, 'http://www.flowable.org/processdef', '用章审批流程', 'seal-approval', 1, 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 'seal-approval.bpmn20.xml', NULL, NULL, 0, 0, 1, '', NULL, NULL, NULL, 0);
INSERT INTO `act_re_procdef` VALUES ('travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', 1, 'http://www.flowable.org/processdef', '出差审批流程', 'travel-approval', 1, 'd7a7314d-7204-11f1-bdda-fe3dc689b494', 'travel-approval.bpmn20.xml', NULL, NULL, 0, 0, 1, '', NULL, NULL, NULL, 0);

-- ----------------------------
-- Table structure for act_ru_actinst
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_actinst`;
CREATE TABLE `act_ru_actinst`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT 1,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `ACT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CALL_PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ACT_NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ACT_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `ASSIGNEE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NOT NULL,
  `END_TIME_` datetime(3) NULL DEFAULT NULL,
  `DURATION_` bigint(0) NULL DEFAULT NULL,
  `TRANSACTION_ORDER_` int(0) NULL DEFAULT NULL,
  `DELETE_REASON_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_START`(`START_TIME_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_END`(`END_TIME_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_PROC`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_PROC_ACT`(`PROC_INST_ID_`, `ACT_ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_EXEC`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_EXEC_ACT`(`EXECUTION_ID_`, `ACT_ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_ACTI_TASK`(`TASK_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_actinst
-- ----------------------------
INSERT INTO `act_ru_actinst` VALUES ('030cd551-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575', 0, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('030cd552-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:27:23.575', '2026-05-26 22:27:23.575', 0, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('030cd553-590f-11f1-9976-fe3dc689b494', 2, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'manager-approve', '030cd554-590f-11f1-9976-fe3dc689b494', NULL, '部门经理审批', 'userTask', '1', '2026-05-26 22:27:23.575', '2026-05-26 22:27:33.470', 9895, 3, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('08f2b0c7-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'flow2', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:27:33.470', '2026-05-26 22:27:33.470', 0, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('08f2d7d8-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'gateway1', NULL, NULL, '审批结果', 'exclusiveGateway', NULL, '2026-05-26 22:27:33.471', '2026-05-26 22:27:33.477', 6, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('08f3e949-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'flow3', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:27:33.478', '2026-05-26 22:27:33.478', 0, 3, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('08f3e94a-590f-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd550-590f-11f1-9976-fe3dc689b494', 'hr-approve', '08f4105b-590f-11f1-9976-fe3dc689b494', NULL, 'HR审批', 'userTask', NULL, '2026-05-26 22:27:33.478', NULL, NULL, 4, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('bfb8de71-7206-11f1-bdda-fe3dc689b494', 1, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de70-7206-11f1-bdda-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713', 0, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('bfb8de72-7206-11f1-bdda-fe3dc689b494', 1, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de70-7206-11f1-bdda-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-06-27 17:01:13.713', '2026-06-27 17:01:13.713', 0, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('bfb8de73-7206-11f1-bdda-fe3dc689b494', 2, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de70-7206-11f1-bdda-fe3dc689b494', 'manager-approve', 'bfb8de74-7206-11f1-bdda-fe3dc689b494', NULL, '部门经理审批', 'userTask', '2', '2026-06-27 17:01:13.713', NULL, NULL, 3, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('e0a21a61-590e-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e0a21a60-590e-11f1-9976-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-05-26 22:26:25.833', '2026-05-26 22:26:25.837', 4, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('e0a46452-590e-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e0a21a60-590e-11f1-9976-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:26:25.848', '2026-05-26 22:26:25.848', 0, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('e0a46453-590e-11f1-9976-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e0a21a60-590e-11f1-9976-fe3dc689b494', 'manager-approve', 'e0a6ae44-590e-11f1-9976-fe3dc689b494', NULL, '部门经理审批', 'userTask', NULL, '2026-05-26 22:26:25.848', NULL, NULL, 3, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('e0c1023f-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c1023e-5910-11f1-96b2-fe3dc689b494', 'start', NULL, NULL, '开始', 'startEvent', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029', 0, 1, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('e0c10240-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c1023e-5910-11f1-96b2-fe3dc689b494', 'flow1', NULL, NULL, NULL, 'sequenceFlow', NULL, '2026-05-26 22:40:45.029', '2026-05-26 22:40:45.029', 0, 2, NULL, '');
INSERT INTO `act_ru_actinst` VALUES ('e0c10241-5910-11f1-96b2-fe3dc689b494', 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c1023e-5910-11f1-96b2-fe3dc689b494', 'manager-approve', 'e0c10242-5910-11f1-96b2-fe3dc689b494', NULL, '部门经理审批', 'userTask', NULL, '2026-05-26 22:40:45.029', NULL, NULL, 3, NULL, '');

-- ----------------------------
-- Table structure for act_ru_deadletter_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_deadletter_job`;
CREATE TABLE `act_ru_deadletter_job`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_DEADLETTER_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_DEADLETTER_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_DEADLETTER_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_DJOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_DJOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_DJOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_DEADLETTER_JOB_EXECUTION`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_DEADLETTER_JOB_PROCESS_INSTANCE`(`PROCESS_INSTANCE_ID_`) USING BTREE,
  INDEX `ACT_FK_DEADLETTER_JOB_PROC_DEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_EXECUTION` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_PROC_DEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_DEADLETTER_JOB_PROCESS_INSTANCE` FOREIGN KEY (`PROCESS_INSTANCE_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_deadletter_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_entitylink
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_entitylink`;
CREATE TABLE `act_ru_entitylink`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `LINK_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PARENT_ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REF_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REF_SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REF_SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ROOT_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ROOT_SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HIERARCHY_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_ENT_LNK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_ENT_LNK_REF_SCOPE`(`REF_SCOPE_ID_`, `REF_SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_ENT_LNK_ROOT_SCOPE`(`ROOT_SCOPE_ID_`, `ROOT_SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_ENT_LNK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`, `LINK_TYPE_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_entitylink
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_event_subscr
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_event_subscr`;
CREATE TABLE `act_ru_event_subscr`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `EVENT_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `EVENT_NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ACTIVITY_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CONFIGURATION_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATED_` timestamp(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `LOCK_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_EVENT_SUBSCR_CONFIG_`(`CONFIGURATION_`) USING BTREE,
  INDEX `ACT_IDX_EVENT_SUBSCR_SCOPEREF_`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_EVENT_EXEC`(`EXECUTION_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_EVENT_EXEC` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_event_subscr
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_execution
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_execution`;
CREATE TABLE `act_ru_execution`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `BUSINESS_KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PARENT_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUPER_EXEC_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ROOT_PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ACT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `IS_ACTIVE_` tinyint(0) NULL DEFAULT NULL,
  `IS_CONCURRENT_` tinyint(0) NULL DEFAULT NULL,
  `IS_SCOPE_` tinyint(0) NULL DEFAULT NULL,
  `IS_EVENT_SCOPE_` tinyint(0) NULL DEFAULT NULL,
  `IS_MI_ROOT_` tinyint(0) NULL DEFAULT NULL,
  `SUSPENSION_STATE_` int(0) NULL DEFAULT NULL,
  `CACHED_ENT_STATE_` int(0) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `START_ACT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `START_TIME_` datetime(3) NULL DEFAULT NULL,
  `START_USER_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `LOCK_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `IS_COUNT_ENABLED_` tinyint(0) NULL DEFAULT NULL,
  `EVT_SUBSCR_COUNT_` int(0) NULL DEFAULT NULL,
  `TASK_COUNT_` int(0) NULL DEFAULT NULL,
  `JOB_COUNT_` int(0) NULL DEFAULT NULL,
  `TIMER_JOB_COUNT_` int(0) NULL DEFAULT NULL,
  `SUSP_JOB_COUNT_` int(0) NULL DEFAULT NULL,
  `DEADLETTER_JOB_COUNT_` int(0) NULL DEFAULT NULL,
  `EXTERNAL_WORKER_JOB_COUNT_` int(0) NULL DEFAULT NULL,
  `VAR_COUNT_` int(0) NULL DEFAULT NULL,
  `ID_LINK_COUNT_` int(0) NULL DEFAULT NULL,
  `CALLBACK_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CALLBACK_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REFERENCE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `REFERENCE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROPAGATED_STAGE_INST_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `BUSINESS_STATUS_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_EXEC_BUSKEY`(`BUSINESS_KEY_`) USING BTREE,
  INDEX `ACT_IDC_EXEC_ROOT`(`ROOT_PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_IDX_EXEC_REF_ID_`(`REFERENCE_ID_`) USING BTREE,
  INDEX `ACT_FK_EXE_PROCINST`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_FK_EXE_PARENT`(`PARENT_ID_`) USING BTREE,
  INDEX `ACT_FK_EXE_SUPER`(`SUPER_EXEC_`) USING BTREE,
  INDEX `ACT_FK_EXE_PROCDEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_EXE_PARENT` FOREIGN KEY (`PARENT_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE CASCADE ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_EXE_PROCDEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_EXE_PROCINST` FOREIGN KEY (`PROC_INST_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ACT_FK_EXE_SUPER` FOREIGN KEY (`SUPER_EXEC_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_execution
-- ----------------------------
INSERT INTO `act_ru_execution` VALUES ('030cd545-590f-11f1-9976-fe3dc689b494', 1, '030cd545-590f-11f1-9976-fe3dc689b494', '2', NULL, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, '030cd545-590f-11f1-9976-fe3dc689b494', NULL, 1, 0, 1, 0, 0, 1, NULL, '', NULL, 'start', '2026-05-26 22:27:23.575', NULL, NULL, NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('030cd550-590f-11f1-9976-fe3dc689b494', 2, '030cd545-590f-11f1-9976-fe3dc689b494', NULL, '030cd545-590f-11f1-9976-fe3dc689b494', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, '030cd545-590f-11f1-9976-fe3dc689b494', 'hr-approve', 1, 0, 0, 0, 0, 1, NULL, '', NULL, NULL, '2026-05-26 22:27:23.575', NULL, NULL, NULL, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('bfb8de65-7206-11f1-bdda-fe3dc689b494', 1, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', '10', NULL, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', NULL, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 1, 0, 1, 0, 0, 1, NULL, '', NULL, 'start', '2026-06-27 17:01:13.713', NULL, NULL, NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('bfb8de70-7206-11f1-bdda-fe3dc689b494', 1, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', NULL, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'manager-approve', 1, 0, 0, 0, 0, 1, NULL, '', NULL, NULL, '2026-06-27 17:01:13.713', NULL, NULL, NULL, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('e09f5b35-590e-11f1-9976-fe3dc689b494', 1, 'e09f5b35-590e-11f1-9976-fe3dc689b494', '1', NULL, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 1, 0, 1, 0, 0, 1, NULL, '', NULL, 'start', '2026-05-26 22:26:25.815', NULL, NULL, NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('e0a21a60-590e-11f1-9976-fe3dc689b494', 1, 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'manager-approve', 1, 0, 0, 0, 0, 1, NULL, '', NULL, NULL, '2026-05-26 22:26:25.833', NULL, NULL, NULL, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('e0c10233-5910-11f1-96b2-fe3dc689b494', 1, 'e0c10233-5910-11f1-96b2-fe3dc689b494', '4', NULL, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 1, 0, 1, 0, 0, 1, NULL, '', NULL, 'start', '2026-05-26 22:40:45.029', NULL, NULL, NULL, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_execution` VALUES ('e0c1023e-5910-11f1-96b2-fe3dc689b494', 1, 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'manager-approve', 1, 0, 0, 0, 0, 1, NULL, '', NULL, NULL, '2026-05-26 22:40:45.029', NULL, NULL, NULL, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, NULL, NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for act_ru_external_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_external_job`;
CREATE TABLE `act_ru_external_job`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `LOCK_EXP_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `RETRIES_` int(0) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_EXTERNAL_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_EXTERNAL_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_EXTERNAL_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_EJOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_EJOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_EJOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  CONSTRAINT `ACT_FK_EXTERNAL_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_EXTERNAL_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_external_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_history_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_history_job`;
CREATE TABLE `act_ru_history_job`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `LOCK_EXP_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `RETRIES_` int(0) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ADV_HANDLER_CFG_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_history_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_identitylink
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_identitylink`;
CREATE TABLE `act_ru_identitylink`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `GROUP_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `USER_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_USER`(`USER_ID_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_GROUP`(`GROUP_ID_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_IDENT_LNK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_ATHRZ_PROCEDEF`(`PROC_DEF_ID_`) USING BTREE,
  INDEX `ACT_FK_TSKASS_TASK`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_FK_IDL_PROCINST`(`PROC_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_ATHRZ_PROCEDEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_IDL_PROCINST` FOREIGN KEY (`PROC_INST_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TSKASS_TASK` FOREIGN KEY (`TASK_ID_`) REFERENCES `act_ru_task` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_identitylink
-- ----------------------------
INSERT INTO `act_ru_identitylink` VALUES ('030cd556-590f-11f1-9976-fe3dc689b494', 1, NULL, 'participant', '1', NULL, '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_identitylink` VALUES ('bfbd2436-7206-11f1-bdda-fe3dc689b494', 1, NULL, 'participant', '2', NULL, 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for act_ru_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_job`;
CREATE TABLE `act_ru_job`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `LOCK_EXP_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `RETRIES_` int(0) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_JOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_JOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_JOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_JOB_EXECUTION`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_JOB_PROCESS_INSTANCE`(`PROCESS_INSTANCE_ID_`) USING BTREE,
  INDEX `ACT_FK_JOB_PROC_DEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_JOB_EXECUTION` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_JOB_PROC_DEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_JOB_PROCESS_INSTANCE` FOREIGN KEY (`PROCESS_INSTANCE_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_suspended_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_suspended_job`;
CREATE TABLE `act_ru_suspended_job`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `RETRIES_` int(0) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_SUSPENDED_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_SUSPENDED_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_SUSPENDED_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_SJOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_SJOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_SJOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_SUSPENDED_JOB_EXECUTION`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_SUSPENDED_JOB_PROCESS_INSTANCE`(`PROCESS_INSTANCE_ID_`) USING BTREE,
  INDEX `ACT_FK_SUSPENDED_JOB_PROC_DEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_EXECUTION` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_PROC_DEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_SUSPENDED_JOB_PROCESS_INSTANCE` FOREIGN KEY (`PROCESS_INSTANCE_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_suspended_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_task
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_task`;
CREATE TABLE `act_ru_task`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROPAGATED_STAGE_INST_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PARENT_TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_DEF_KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ASSIGNEE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DELEGATION_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PRIORITY_` int(0) NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `DUE_DATE_` datetime(3) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUSPENSION_STATE_` int(0) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  `FORM_KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CLAIM_TIME_` datetime(3) NULL DEFAULT NULL,
  `IS_COUNT_ENABLED_` tinyint(0) NULL DEFAULT NULL,
  `VAR_COUNT_` int(0) NULL DEFAULT NULL,
  `ID_LINK_COUNT_` int(0) NULL DEFAULT NULL,
  `SUB_TASK_COUNT_` int(0) NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_TASK_CREATE`(`CREATE_TIME_`) USING BTREE,
  INDEX `ACT_IDX_TASK_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_TASK_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_TASK_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_TASK_EXE`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_TASK_PROCINST`(`PROC_INST_ID_`) USING BTREE,
  INDEX `ACT_FK_TASK_PROCDEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_TASK_EXE` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TASK_PROCDEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TASK_PROCINST` FOREIGN KEY (`PROC_INST_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_task
-- ----------------------------
INSERT INTO `act_ru_task` VALUES ('08f4105b-590f-11f1-9976-fe3dc689b494', 1, '030cd550-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, 'HR审批', NULL, NULL, 'hr-approve', NULL, NULL, NULL, 50, '2026-05-26 22:27:33.478', NULL, NULL, 1, '', NULL, NULL, 1, 0, 0, 0);
INSERT INTO `act_ru_task` VALUES ('bfb8de74-7206-11f1-bdda-fe3dc689b494', 2, 'bfb8de70-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, 'manager-approve', NULL, '2', NULL, 50, '2026-06-27 17:01:13.713', NULL, NULL, 1, '', NULL, NULL, 1, 0, 0, 0);
INSERT INTO `act_ru_task` VALUES ('e0a6ae44-590e-11f1-9976-fe3dc689b494', 1, 'e0a21a60-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, 'manager-approve', NULL, NULL, NULL, 50, '2026-05-26 22:26:25.848', NULL, NULL, 1, '', NULL, NULL, 1, 0, 0, 0);
INSERT INTO `act_ru_task` VALUES ('e0c10242-5910-11f1-96b2-fe3dc689b494', 1, 'e0c1023e-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, '部门经理审批', NULL, NULL, 'manager-approve', NULL, NULL, NULL, 50, '2026-05-26 22:40:45.029', NULL, NULL, 1, '', NULL, NULL, 1, 0, 0, 0);

-- ----------------------------
-- Table structure for act_ru_timer_job
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_timer_job`;
CREATE TABLE `act_ru_timer_job`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `LOCK_EXP_TIME_` timestamp(3) NULL DEFAULT NULL,
  `LOCK_OWNER_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCLUSIVE_` tinyint(1) NULL DEFAULT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROCESS_INSTANCE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_DEF_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `ELEMENT_NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_DEFINITION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CORRELATION_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `RETRIES_` int(0) NULL DEFAULT NULL,
  `EXCEPTION_STACK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `EXCEPTION_MSG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DUEDATE_` timestamp(3) NULL DEFAULT NULL,
  `REPEAT_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `HANDLER_CFG_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CUSTOM_VALUES_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` timestamp(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_TIMER_JOB_EXCEPTION_STACK_ID`(`EXCEPTION_STACK_ID_`) USING BTREE,
  INDEX `ACT_IDX_TIMER_JOB_CUSTOM_VALUES_ID`(`CUSTOM_VALUES_ID_`) USING BTREE,
  INDEX `ACT_IDX_TIMER_JOB_CORRELATION_ID`(`CORRELATION_ID_`) USING BTREE,
  INDEX `ACT_IDX_TIMER_JOB_DUEDATE`(`DUEDATE_`) USING BTREE,
  INDEX `ACT_IDX_TJOB_SCOPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_TJOB_SUB_SCOPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_TJOB_SCOPE_DEF`(`SCOPE_DEFINITION_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_TIMER_JOB_EXECUTION`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_TIMER_JOB_PROCESS_INSTANCE`(`PROCESS_INSTANCE_ID_`) USING BTREE,
  INDEX `ACT_FK_TIMER_JOB_PROC_DEF`(`PROC_DEF_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_TIMER_JOB_CUSTOM_VALUES` FOREIGN KEY (`CUSTOM_VALUES_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TIMER_JOB_EXCEPTION` FOREIGN KEY (`EXCEPTION_STACK_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TIMER_JOB_EXECUTION` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TIMER_JOB_PROC_DEF` FOREIGN KEY (`PROC_DEF_ID_`) REFERENCES `act_re_procdef` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_TIMER_JOB_PROCESS_INSTANCE` FOREIGN KEY (`PROCESS_INSTANCE_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_timer_job
-- ----------------------------

-- ----------------------------
-- Table structure for act_ru_variable
-- ----------------------------
DROP TABLE IF EXISTS `act_ru_variable`;
CREATE TABLE `act_ru_variable`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `EXECUTION_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `PROC_INST_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TASK_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `BYTEARRAY_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `DOUBLE_` double NULL DEFAULT NULL,
  `LONG_` bigint(0) NULL DEFAULT NULL,
  `TEXT_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TEXT2_` varchar(4000) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `ACT_IDX_RU_VAR_SCOPE_ID_TYPE`(`SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_IDX_RU_VAR_SUB_ID_TYPE`(`SUB_SCOPE_ID_`, `SCOPE_TYPE_`) USING BTREE,
  INDEX `ACT_FK_VAR_BYTEARRAY`(`BYTEARRAY_ID_`) USING BTREE,
  INDEX `ACT_IDX_VARIABLE_TASK_ID`(`TASK_ID_`) USING BTREE,
  INDEX `ACT_FK_VAR_EXE`(`EXECUTION_ID_`) USING BTREE,
  INDEX `ACT_FK_VAR_PROCINST`(`PROC_INST_ID_`) USING BTREE,
  CONSTRAINT `ACT_FK_VAR_BYTEARRAY` FOREIGN KEY (`BYTEARRAY_ID_`) REFERENCES `act_ge_bytearray` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_VAR_EXE` FOREIGN KEY (`EXECUTION_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `ACT_FK_VAR_PROCINST` FOREIGN KEY (`PROC_INST_ID_`) REFERENCES `act_ru_execution` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of act_ru_variable
-- ----------------------------
INSERT INTO `act_ru_variable` VALUES ('030cd547-590f-11f1-9976-fe3dc689b494', 1, 'serializable', 'duration', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, '030cd546-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('030cd549-590f-11f1-9976-fe3dc689b494', 1, 'string', 'hrUserId', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL);
INSERT INTO `act_ru_variable` VALUES ('030cd54a-590f-11f1-9976-fe3dc689b494', 1, 'string', 'leaveType', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'SICK', NULL);
INSERT INTO `act_ru_variable` VALUES ('030cd54b-590f-11f1-9976-fe3dc689b494', 1, 'string', 'endDate', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-11', NULL);
INSERT INTO `act_ru_variable` VALUES ('030cd54c-590f-11f1-9976-fe3dc689b494', 2, 'string', 'approvalResult', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'APPROVE', NULL);
INSERT INTO `act_ru_variable` VALUES ('030cd54d-590f-11f1-9976-fe3dc689b494', 1, 'string', 'managerId', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL);
INSERT INTO `act_ru_variable` VALUES ('030cd54e-590f-11f1-9976-fe3dc689b494', 1, 'string', 'applicantId', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL);
INSERT INTO `act_ru_variable` VALUES ('030cd54f-590f-11f1-9976-fe3dc689b494', 1, 'string', 'startDate', '030cd545-590f-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-10', NULL);
INSERT INTO `act_ru_variable` VALUES ('bfb8de67-7206-11f1-bdda-fe3dc689b494', 1, 'serializable', 'duration', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, 'bfb8de66-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('bfb8de69-7206-11f1-bdda-fe3dc689b494', 1, 'string', 'hrUserId', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL);
INSERT INTO `act_ru_variable` VALUES ('bfb8de6a-7206-11f1-bdda-fe3dc689b494', 1, 'string', 'leaveType', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ANNUAL', NULL);
INSERT INTO `act_ru_variable` VALUES ('bfb8de6b-7206-11f1-bdda-fe3dc689b494', 1, 'string', 'endDate', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-07-03', NULL);
INSERT INTO `act_ru_variable` VALUES ('bfb8de6c-7206-11f1-bdda-fe3dc689b494', 1, 'null', 'approvalResult', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('bfb8de6d-7206-11f1-bdda-fe3dc689b494', 1, 'string', 'managerId', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL);
INSERT INTO `act_ru_variable` VALUES ('bfb8de6e-7206-11f1-bdda-fe3dc689b494', 1, 'string', 'applicantId', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '6', NULL);
INSERT INTO `act_ru_variable` VALUES ('bfb8de6f-7206-11f1-bdda-fe3dc689b494', 1, 'string', 'startDate', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-29', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0a1a527-590e-11f1-9976-fe3dc689b494', 1, 'serializable', 'duration', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, 'e0a17e16-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('e0a1f349-590e-11f1-9976-fe3dc689b494', 1, 'string', 'hrUserId', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0a1f34a-590e-11f1-9976-fe3dc689b494', 1, 'string', 'leaveType', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ANNUAL', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0a1f34b-590e-11f1-9976-fe3dc689b494', 1, 'string', 'endDate', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-03', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0a1f34c-590e-11f1-9976-fe3dc689b494', 1, 'null', 'approvalResult', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('e0a1f34d-590e-11f1-9976-fe3dc689b494', 1, 'string', 'managerId', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0a1f34e-590e-11f1-9976-fe3dc689b494', 1, 'string', 'applicantId', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0a1f34f-590e-11f1-9976-fe3dc689b494', 1, 'string', 'startDate', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-06-01', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0c10235-5910-11f1-96b2-fe3dc689b494', 1, 'serializable', 'duration', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, 'e0c10234-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('e0c10237-5910-11f1-96b2-fe3dc689b494', 1, 'string', 'hrUserId', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0c10238-5910-11f1-96b2-fe3dc689b494', 1, 'string', 'leaveType', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'OTHER', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0c10239-5910-11f1-96b2-fe3dc689b494', 1, 'string', 'endDate', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-28', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0c1023a-5910-11f1-96b2-fe3dc689b494', 1, 'null', 'approvalResult', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `act_ru_variable` VALUES ('e0c1023b-5910-11f1-96b2-fe3dc689b494', 1, 'string', 'managerId', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0c1023c-5910-11f1-96b2-fe3dc689b494', 1, 'string', 'applicantId', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '5', NULL);
INSERT INTO `act_ru_variable` VALUES ('e0c1023d-5910-11f1-96b2-fe3dc689b494', 1, 'string', 'startDate', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-05-26', NULL);

-- ----------------------------
-- Table structure for announcement
-- ----------------------------
DROP TABLE IF EXISTS `announcement`;
CREATE TABLE `announcement`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '鏍囬?',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '鍐呭?',
  `publisher` bigint(0) NOT NULL COMMENT '鍙戝竷浜',
  `scope_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'ALL' COMMENT 'ALL/DEPT/USER',
  `scope_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鑼冨洿鍊?閮ㄩ棬ID鍒楄〃)',
  `is_top` tinyint(0) NULL DEFAULT 0 COMMENT '0=鍚?1=缃?《',
  `publish_time` datetime(0) NULL DEFAULT NULL COMMENT '鍙戝竷鏃堕棿(null=绔嬪嵆)',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `deleted` tinyint(0) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鍏?憡' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of announcement
-- ----------------------------
INSERT INTO `announcement` VALUES (1, 'System Notice', 'Welcome to OA', 1, 'ALL', NULL, 0, '2026-06-27 16:50:17', '2026-06-27 16:50:17', 0);

-- ----------------------------
-- Table structure for appr_expense
-- ----------------------------
DROP TABLE IF EXISTS `appr_expense`;
CREATE TABLE `appr_expense`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `instance_id` bigint(0) NOT NULL,
  `expense_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `amount` decimal(12, 2) NOT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `receipt_count` int(0) NULL DEFAULT 0,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_instance`(`instance_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_expense
-- ----------------------------
INSERT INTO `appr_expense` VALUES (1, 5, 'TRAVEL', 500.00, 'Business trip', 3, '2026-06-27 16:50:17');

-- ----------------------------
-- Table structure for appr_form
-- ----------------------------
DROP TABLE IF EXISTS `appr_form`;
CREATE TABLE `appr_form`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `form_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '琛ㄥ崟鍚嶇О',
  `form_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '琛ㄥ崟鏍囪瘑',
  `form_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'LEAVE/EXPENSE/TRAVEL/SEAL/OVERTIME/PURCHASE',
  `status` tinyint(0) NULL DEFAULT 1,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '瀹℃壒琛ㄥ崟瀹氫箟' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_form
-- ----------------------------
INSERT INTO `appr_form` VALUES (1, '请假申请', 'leave', 'LEAVE', 1, '2026-05-26 22:22:47');
INSERT INTO `appr_form` VALUES (2, '报销申请', 'expense', 'EXPENSE', 1, '2026-05-26 22:22:47');
INSERT INTO `appr_form` VALUES (3, '出差申请', 'travel', 'TRAVEL', 1, '2026-05-26 22:22:47');
INSERT INTO `appr_form` VALUES (4, '用章申请', 'seal', 'SEAL', 1, '2026-05-26 22:22:47');
INSERT INTO `appr_form` VALUES (5, '加班申请', 'overtime', 'OVERTIME', 1, '2026-05-26 22:22:47');
INSERT INTO `appr_form` VALUES (6, '采购申请', 'purchase', 'PURCHASE', 1, '2026-05-26 22:22:47');

-- ----------------------------
-- Table structure for appr_instance
-- ----------------------------
DROP TABLE IF EXISTS `appr_instance`;
CREATE TABLE `appr_instance`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `form_id` bigint(0) NOT NULL COMMENT '琛ㄥ崟ID',
  `process_def_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Flowable 娴佺▼瀹氫箟ID',
  `process_inst_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Flowable 娴佺▼瀹炰緥ID',
  `applicant_id` bigint(0) NOT NULL COMMENT '鐢宠?浜篒D',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '瀹℃壒鏍囬?',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'PENDING' COMMENT 'PENDING/APPROVED/REJECTED/CANCELLED',
  `summary` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '瀹℃壒鎽樿?JSON',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_applicant`(`applicant_id`) USING BTREE,
  INDEX `idx_status`(`status`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '瀹℃壒瀹炰緥' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_instance
-- ----------------------------
INSERT INTO `appr_instance` VALUES (1, 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e09f5b35-590e-11f1-9976-fe3dc689b494', 1, '超级管理员的请假申请', 'PENDING', NULL, '2026-05-26 22:26:26', '2026-05-26 22:26:25');
INSERT INTO `appr_instance` VALUES (2, 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', '030cd545-590f-11f1-9976-fe3dc689b494', 1, '超级管理员的请假申请', 'PENDING', NULL, '2026-05-26 22:27:24', '2026-05-26 22:27:23');
INSERT INTO `appr_instance` VALUES (3, 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'abdfacaa-590f-11f1-96b2-fe3dc689b494', 1, '超级管理员的请假申请', 'APPROVED', NULL, '2026-05-26 22:32:07', '2026-05-26 22:34:40');
INSERT INTO `appr_instance` VALUES (4, 1, 'leave-approval:1:671290c4-590e-11f1-9976-fe3dc689b494', 'e0c10233-5910-11f1-96b2-fe3dc689b494', 5, 'kk的请假申请', 'PENDING', NULL, '2026-05-26 22:40:45', '2026-05-26 22:40:45');
INSERT INTO `appr_instance` VALUES (5, 2, 'expense-approval:1:d7c566b6-7204-11f1-bdda-fe3dc689b494', '3842f07a-7205-11f1-bdda-fe3dc689b494', 1, 'Test Expense', 'APPROVED', NULL, '2026-06-27 16:50:17', '2026-06-27 17:06:22');
INSERT INTO `appr_instance` VALUES (6, 3, 'travel-approval:1:d7c566b5-7204-11f1-bdda-fe3dc689b494', '385d2f4a-7205-11f1-bdda-fe3dc689b494', 1, 'Beijing Trip', 'APPROVED', NULL, '2026-06-27 16:50:17', '2026-06-27 17:06:30');
INSERT INTO `appr_instance` VALUES (7, 4, 'seal-approval:1:d7c566b7-7204-11f1-bdda-fe3dc689b494', '38628688-7205-11f1-bdda-fe3dc689b494', 1, 'Seal Request', 'APPROVED', NULL, '2026-06-27 16:50:17', '2026-06-27 17:06:35');
INSERT INTO `appr_instance` VALUES (8, 5, 'overtime-approval:1:d7c53fa4-7204-11f1-bdda-fe3dc689b494', '38687a06-7205-11f1-bdda-fe3dc689b494', 1, 'Overtime', 'APPROVED', NULL, '2026-06-27 16:50:17', '2026-06-27 17:06:39');
INSERT INTO `appr_instance` VALUES (9, 6, 'purchase-approval:1:d7c566b8-7204-11f1-bdda-fe3dc689b494', '386e6d85-7205-11f1-bdda-fe3dc689b494', 1, 'Purchase', 'APPROVED', NULL, '2026-06-27 16:50:17', '2026-06-27 17:06:44');
INSERT INTO `appr_instance` VALUES (10, 1, 'leave-approval:2:d7c566b9-7204-11f1-bdda-fe3dc689b494', 'bfb8de65-7206-11f1-bdda-fe3dc689b494', 6, 'ANNUAL请假', 'PENDING', NULL, '2026-06-27 17:01:14', '2026-06-27 17:01:13');

-- ----------------------------
-- Table structure for appr_leave
-- ----------------------------
DROP TABLE IF EXISTS `appr_leave`;
CREATE TABLE `appr_leave`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `instance_id` bigint(0) NOT NULL COMMENT '关联审批实例ID',
  `leave_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'ANNUAL/SICK/PERSONAL/MARRIAGE/MATERNITY/OTHER',
  `start_date` date NOT NULL COMMENT '开始日期',
  `end_date` date NOT NULL COMMENT '结束日期',
  `duration` decimal(5, 1) NOT NULL COMMENT '请假天数',
  `reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '请假原因',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_instance`(`instance_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '请假表单数据' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_leave
-- ----------------------------
INSERT INTO `appr_leave` VALUES (1, 1, 'ANNUAL', '2026-06-01', '2026-06-03', 3.0, 'test', '2026-05-26 22:26:26');
INSERT INTO `appr_leave` VALUES (2, 2, 'SICK', '2026-06-10', '2026-06-11', 2.0, 'flu', '2026-05-26 22:27:24');
INSERT INTO `appr_leave` VALUES (3, 3, 'ANNUAL', '2026-05-28', '2026-05-29', 2.0, '个人事务需要请假', '2026-05-26 22:32:07');
INSERT INTO `appr_leave` VALUES (4, 4, 'OTHER', '2026-05-26', '2026-05-28', 2.0, 'ces', '2026-05-26 22:40:45');
INSERT INTO `appr_leave` VALUES (5, 10, 'ANNUAL', '2026-06-29', '2026-07-03', 5.0, '个人有事', '2026-06-27 17:01:14');

-- ----------------------------
-- Table structure for appr_node_record
-- ----------------------------
DROP TABLE IF EXISTS `appr_node_record`;
CREATE TABLE `appr_node_record`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `instance_id` bigint(0) NOT NULL COMMENT '关联审批实例ID',
  `node_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '节点名称',
  `task_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'Flowable任务ID',
  `approver_id` bigint(0) NULL DEFAULT NULL COMMENT '审批人ID',
  `approver_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审批人姓名',
  `action` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'APPROVE/REJECT',
  `comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '审批意见',
  `action_time` datetime(0) NULL DEFAULT NULL COMMENT '操作时间',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_instance`(`instance_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '审批节点记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_node_record
-- ----------------------------
INSERT INTO `appr_node_record` VALUES (1, 2, '部门经理审批', '030cd554-590f-11f1-9976-fe3dc689b494', 1, '超级管理员', 'APPROVE', 'agree', '2026-05-26 22:27:33', '2026-05-26 22:27:24');
INSERT INTO `appr_node_record` VALUES (2, 3, '部门经理审批', 'abe48eb9-590f-11f1-96b2-fe3dc689b494', 1, '超级管理员', 'APPROVE', '', '2026-05-26 22:34:40', '2026-05-26 22:32:07');
INSERT INTO `appr_node_record` VALUES (3, 5, '部门经理审批', '3847d287-7205-11f1-bdda-fe3dc689b494', 1, '超级管理员', 'APPROVE', '同意', '2026-06-27 17:06:22', '2026-06-27 16:50:17');
INSERT INTO `appr_node_record` VALUES (4, 6, '部门经理审批', '385d5665-7205-11f1-bdda-fe3dc689b494', 1, '超级管理员', 'APPROVE', '同意', '2026-06-27 17:06:30', '2026-06-27 16:50:17');
INSERT INTO `appr_node_record` VALUES (5, 7, '部门经理审批', '3862ada3-7205-11f1-bdda-fe3dc689b494', 1, '超级管理员', 'APPROVE', '同意', '2026-06-27 17:06:35', '2026-06-27 16:50:17');
INSERT INTO `appr_node_record` VALUES (6, 8, '部门经理审批', '38687a12-7205-11f1-bdda-fe3dc689b494', 1, '超级管理员', 'APPROVE', '同意', '2026-06-27 17:06:39', '2026-06-27 16:50:17');
INSERT INTO `appr_node_record` VALUES (7, 9, '部门经理审批', '386e94a2-7205-11f1-bdda-fe3dc689b494', 1, '超级管理员', 'APPROVE', '同意', '2026-06-27 17:06:44', '2026-06-27 16:50:17');
INSERT INTO `appr_node_record` VALUES (8, 10, 'HR审批', 'bfb8de74-7206-11f1-bdda-fe3dc689b494', 2, '黄超', NULL, NULL, NULL, '2026-06-27 17:01:14');

-- ----------------------------
-- Table structure for appr_overtime
-- ----------------------------
DROP TABLE IF EXISTS `appr_overtime`;
CREATE TABLE `appr_overtime`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `instance_id` bigint(0) NOT NULL,
  `start_time` datetime(0) NOT NULL,
  `end_time` datetime(0) NOT NULL,
  `hours` decimal(5, 2) NOT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_instance`(`instance_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_overtime
-- ----------------------------
INSERT INTO `appr_overtime` VALUES (1, 8, '2026-06-28 18:00:00', '2026-06-28 22:00:00', 4.00, 'Project deadline', '2026-06-27 16:50:17');

-- ----------------------------
-- Table structure for appr_purchase
-- ----------------------------
DROP TABLE IF EXISTS `appr_purchase`;
CREATE TABLE `appr_purchase`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `instance_id` bigint(0) NOT NULL,
  `item_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `quantity` int(0) NOT NULL DEFAULT 1,
  `estimated_amount` decimal(12, 2) NOT NULL,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_instance`(`instance_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_purchase
-- ----------------------------
INSERT INTO `appr_purchase` VALUES (1, 9, 'Laptop', 1, 8000.00, 'New employee', '2026-06-27 16:50:17');

-- ----------------------------
-- Table structure for appr_seal
-- ----------------------------
DROP TABLE IF EXISTS `appr_seal`;
CREATE TABLE `appr_seal`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `instance_id` bigint(0) NOT NULL,
  `seal_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `doc_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `copies` int(0) NULL DEFAULT 1,
  `reason` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_instance`(`instance_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_seal
-- ----------------------------
INSERT INTO `appr_seal` VALUES (1, 7, 'COMPANY', 'Contract.pdf', 2, 'Sign contract', '2026-06-27 16:50:17');

-- ----------------------------
-- Table structure for appr_travel
-- ----------------------------
DROP TABLE IF EXISTS `appr_travel`;
CREATE TABLE `appr_travel`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `instance_id` bigint(0) NOT NULL,
  `destination` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `days` int(0) NOT NULL DEFAULT 1,
  `purpose` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_instance`(`instance_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of appr_travel
-- ----------------------------
INSERT INTO `appr_travel` VALUES (1, 6, 'Beijing', '2026-07-01', '2026-07-03', 3, 'Client meeting', '2026-06-27 16:50:17');

-- ----------------------------
-- Table structure for att_clock_in
-- ----------------------------
DROP TABLE IF EXISTS `att_clock_in`;
CREATE TABLE `att_clock_in`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(0) NOT NULL COMMENT '鐢ㄦ埛ID',
  `dept_id` bigint(0) NULL DEFAULT NULL COMMENT '閮ㄩ棬ID',
  `clock_date` date NOT NULL COMMENT '鎵撳崱鏃ユ湡',
  `clock_in` datetime(0) NULL DEFAULT NULL COMMENT '涓婄彮鎵撳崱鏃堕棿',
  `clock_out` datetime(0) NULL DEFAULT NULL COMMENT '涓嬬彮鎵撳崱鏃堕棿',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'NORMAL' COMMENT 'NORMAL/LATE/EARLY/MISS',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_date`(`user_id`, `clock_date`) USING BTREE,
  INDEX `idx_dept_date`(`dept_id`, `clock_date`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鎵撳崱璁板綍' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of att_clock_in
-- ----------------------------
INSERT INTO `att_clock_in` VALUES (1, 1, NULL, '2026-05-26', '2026-05-26 21:23:18', '2026-05-26 21:23:54', 'NORMAL', '2026-05-26 21:23:18');
INSERT INTO `att_clock_in` VALUES (2, 2, 2, '2026-05-26', '2026-05-26 21:29:08', '2026-05-26 21:29:10', 'NORMAL', '2026-05-26 21:29:08');
INSERT INTO `att_clock_in` VALUES (3, 5, 5, '2026-05-26', '2026-05-26 21:48:21', '2026-05-26 21:48:35', 'NORMAL', '2026-05-26 21:48:20');
INSERT INTO `att_clock_in` VALUES (4, 1, 1, '2026-06-27', '2026-06-27 16:23:57', '2026-06-27 16:51:11', 'NORMAL', '2026-06-27 16:23:57');

-- ----------------------------
-- Table structure for att_leave_quota
-- ----------------------------
DROP TABLE IF EXISTS `att_leave_quota`;
CREATE TABLE `att_leave_quota`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(0) NOT NULL COMMENT '鐢ㄦ埛ID',
  `year` int(0) NOT NULL COMMENT '骞翠唤',
  `annual` decimal(5, 1) NULL COMMENT '骞村亣澶╂暟',
  `sick` decimal(5, 1) NULL COMMENT '鐥呭亣澶╂暟',
  `personal` decimal(5, 1) NULL COMMENT '浜嬪亣澶╂暟',
  `used_annual` decimal(5, 1) NULL COMMENT '宸茬敤骞村亣',
  `used_sick` decimal(5, 1) NULL COMMENT '宸茬敤鐥呭亣',
  `used_personal` decimal(5, 1) NULL COMMENT '宸茬敤浜嬪亣',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_year`(`user_id`, `year`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鍋囨湡棰濆害' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of att_leave_quota
-- ----------------------------
INSERT INTO `att_leave_quota` VALUES (1, 1, 2026, 0.0, 0.0, 0.0, 2.0, 0.0, 0.0);

-- ----------------------------
-- Table structure for att_schedule
-- ----------------------------
DROP TABLE IF EXISTS `att_schedule`;
CREATE TABLE `att_schedule`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '鐝??鍚嶇О',
  `start_time` time(0) NOT NULL COMMENT '涓婄彮鏃堕棿',
  `end_time` time(0) NOT NULL COMMENT '涓嬬彮鏃堕棿',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'FIXED' COMMENT 'FIXED/FLEXIBLE',
  `status` tinyint(0) NULL DEFAULT 1,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鎺掔彮琛' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of att_schedule
-- ----------------------------
INSERT INTO `att_schedule` VALUES (1, '标准白班', '09:00:00', '18:00:00', 'FIXED', 1, '2026-05-26 21:14:21');
INSERT INTO `att_schedule` VALUES (2, '弹性工作制', '08:00:00', '20:00:00', 'FLEXIBLE', 1, '2026-05-26 21:14:21');

-- ----------------------------
-- Table structure for doc_directory
-- ----------------------------
DROP TABLE IF EXISTS `doc_directory`;
CREATE TABLE `doc_directory`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(0) NULL DEFAULT 0 COMMENT '鐖剁洰褰旾D',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '鐩?綍鍚嶇О',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'DEPT' COMMENT 'DEPT/PERSONAL/SHARED',
  `dept_id` bigint(0) NULL DEFAULT NULL COMMENT '鎵?睘閮ㄩ棬',
  `create_by` bigint(0) NULL DEFAULT NULL COMMENT '鍒涘缓浜',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `deleted` tinyint(0) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鏂囨。鐩?綍' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of doc_directory
-- ----------------------------
INSERT INTO `doc_directory` VALUES (1, 0, 'Public Docs', 'SHARED', NULL, 1, '2026-06-27 16:50:17', 0);

-- ----------------------------
-- Table structure for doc_file
-- ----------------------------
DROP TABLE IF EXISTS `doc_file`;
CREATE TABLE `doc_file`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `dir_id` bigint(0) NOT NULL COMMENT '鎵?睘鐩?綍',
  `file_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '鏂囦欢鍚嶇О',
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'MinIO 瀛樺偍璺?緞',
  `file_size` bigint(0) NULL DEFAULT NULL COMMENT '鏂囦欢澶у皬(瀛楄妭)',
  `file_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鏂囦欢绫诲瀷',
  `version` int(0) NULL DEFAULT 1 COMMENT '褰撳墠鐗堟湰鍙',
  `create_by` bigint(0) NULL DEFAULT NULL COMMENT '涓婁紶浜',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `deleted` tinyint(0) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鏂囨。鏂囦欢' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of doc_file
-- ----------------------------

-- ----------------------------
-- Table structure for flw_channel_definition
-- ----------------------------
DROP TABLE IF EXISTS `flw_channel_definition`;
CREATE TABLE `flw_channel_definition`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `VERSION_` int(0) NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TYPE_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `IMPLEMENTATION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_CHANNEL_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_channel_definition
-- ----------------------------

-- ----------------------------
-- Table structure for flw_ev_databasechangelog
-- ----------------------------
DROP TABLE IF EXISTS `flw_ev_databasechangelog`;
CREATE TABLE `flw_ev_databasechangelog`  (
  `ID` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `AUTHOR` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `FILENAME` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `DATEEXECUTED` datetime(0) NOT NULL,
  `ORDEREXECUTED` int(0) NOT NULL,
  `EXECTYPE` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MD5SUM` varchar(35) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `COMMENTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TAG` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LIQUIBASE` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CONTEXTS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `LABELS` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_ev_databasechangelog
-- ----------------------------
INSERT INTO `flw_ev_databasechangelog` VALUES ('1', 'flowable', 'org/flowable/eventregistry/db/liquibase/flowable-eventregistry-db-changelog.xml', '2026-05-26 22:22:57', 1, 'EXECUTED', '8:1b0c48c9cf7945be799d868a2626d687', 'createTable tableName=FLW_EVENT_DEPLOYMENT; createTable tableName=FLW_EVENT_RESOURCE; createTable tableName=FLW_EVENT_DEFINITION; createIndex indexName=ACT_IDX_EVENT_DEF_UNIQ, tableName=FLW_EVENT_DEFINITION; createTable tableName=FLW_CHANNEL_DEFIN...', '', NULL, '4.9.1', NULL, NULL, '9805376989');
INSERT INTO `flw_ev_databasechangelog` VALUES ('2', 'flowable', 'org/flowable/eventregistry/db/liquibase/flowable-eventregistry-db-changelog.xml', '2026-05-26 22:22:57', 2, 'EXECUTED', '8:0ea825feb8e470558f0b5754352b9cda', 'addColumn tableName=FLW_CHANNEL_DEFINITION; addColumn tableName=FLW_CHANNEL_DEFINITION', '', NULL, '4.9.1', NULL, NULL, '9805376989');
INSERT INTO `flw_ev_databasechangelog` VALUES ('3', 'flowable', 'org/flowable/eventregistry/db/liquibase/flowable-eventregistry-db-changelog.xml', '2026-05-26 22:22:57', 3, 'EXECUTED', '8:3c2bb293350b5cbe6504331980c9dcee', 'customChange', '', NULL, '4.9.1', NULL, NULL, '9805376989');

-- ----------------------------
-- Table structure for flw_ev_databasechangeloglock
-- ----------------------------
DROP TABLE IF EXISTS `flw_ev_databasechangeloglock`;
CREATE TABLE `flw_ev_databasechangeloglock`  (
  `ID` int(0) NOT NULL,
  `LOCKED` bit(1) NOT NULL,
  `LOCKGRANTED` datetime(0) NULL DEFAULT NULL,
  `LOCKEDBY` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_ev_databasechangeloglock
-- ----------------------------
INSERT INTO `flw_ev_databasechangeloglock` VALUES (1, b'0', NULL, NULL);

-- ----------------------------
-- Table structure for flw_event_definition
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_definition`;
CREATE TABLE `flw_event_definition`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `VERSION_` int(0) NULL DEFAULT NULL,
  `KEY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DESCRIPTION_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE,
  UNIQUE INDEX `ACT_IDX_EVENT_DEF_UNIQ`(`KEY_`, `VERSION_`, `TENANT_ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_event_definition
-- ----------------------------

-- ----------------------------
-- Table structure for flw_event_deployment
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_deployment`;
CREATE TABLE `flw_event_deployment`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `CATEGORY_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOY_TIME_` datetime(3) NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `PARENT_DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_event_deployment
-- ----------------------------

-- ----------------------------
-- Table structure for flw_event_resource
-- ----------------------------
DROP TABLE IF EXISTS `flw_event_resource`;
CREATE TABLE `flw_event_resource`  (
  `ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `NAME_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `DEPLOYMENT_ID_` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `RESOURCE_BYTES_` longblob NULL,
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_event_resource
-- ----------------------------

-- ----------------------------
-- Table structure for flw_ru_batch
-- ----------------------------
DROP TABLE IF EXISTS `flw_ru_batch`;
CREATE TABLE `flw_ru_batch`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `TYPE_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `SEARCH_KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SEARCH_KEY2_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NOT NULL,
  `COMPLETE_TIME_` datetime(3) NULL DEFAULT NULL,
  `STATUS_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `BATCH_DOC_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_ru_batch
-- ----------------------------

-- ----------------------------
-- Table structure for flw_ru_batch_part
-- ----------------------------
DROP TABLE IF EXISTS `flw_ru_batch_part`;
CREATE TABLE `flw_ru_batch_part`  (
  `ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `REV_` int(0) NULL DEFAULT NULL,
  `BATCH_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TYPE_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  `SCOPE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SUB_SCOPE_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SCOPE_TYPE_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SEARCH_KEY_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `SEARCH_KEY2_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `CREATE_TIME_` datetime(3) NOT NULL,
  `COMPLETE_TIME_` datetime(3) NULL DEFAULT NULL,
  `STATUS_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `RESULT_DOC_ID_` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT NULL,
  `TENANT_ID_` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '',
  PRIMARY KEY (`ID_`) USING BTREE,
  INDEX `FLW_IDX_BATCH_PART`(`BATCH_ID_`) USING BTREE,
  CONSTRAINT `FLW_FK_BATCH_PART_PARENT` FOREIGN KEY (`BATCH_ID_`) REFERENCES `flw_ru_batch` (`ID_`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb3 COLLATE = utf8mb3_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of flw_ru_batch_part
-- ----------------------------

-- ----------------------------
-- Table structure for mt_booking
-- ----------------------------
DROP TABLE IF EXISTS `mt_booking`;
CREATE TABLE `mt_booking`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `room_id` bigint(0) NOT NULL COMMENT '浼氳?瀹?D',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '浼氳?鏍囬?',
  `booker_id` bigint(0) NOT NULL COMMENT '棰勭害浜',
  `start_time` datetime(0) NOT NULL COMMENT '寮??鏃堕棿',
  `end_time` datetime(0) NOT NULL COMMENT '缁撴潫鏃堕棿',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'BOOKED' COMMENT 'BOOKED/CANCELLED/CHECKED_IN',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '浼氳?棰勭害' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mt_booking
-- ----------------------------
INSERT INTO `mt_booking` VALUES (1, 1, '测试', 1, '2026-06-27 17:00:00', '2026-06-27 20:00:00', 'BOOKED', '2026-06-27 17:07:28');

-- ----------------------------
-- Table structure for mt_room
-- ----------------------------
DROP TABLE IF EXISTS `mt_room`;
CREATE TABLE `mt_room`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '浼氳?瀹ゅ悕绉',
  `location` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '浣嶇疆',
  `capacity` int(0) NULL DEFAULT 10 COMMENT '瀹归噺',
  `equipment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '璁惧?',
  `status` tinyint(0) NULL DEFAULT 1 COMMENT '0=绂佺敤 1=鍙?敤',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '浼氳?瀹' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of mt_room
-- ----------------------------
INSERT INTO `mt_room` VALUES (1, 'Room A', '3F', 10, NULL, 1, '2026-06-27 16:50:17');
INSERT INTO `mt_room` VALUES (2, '会议室A', '一楼左侧大厅', 100, '多媒体', 1, '2026-06-27 17:08:07');

-- ----------------------------
-- Table structure for notification
-- ----------------------------
DROP TABLE IF EXISTS `notification`;
CREATE TABLE `notification`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(0) NOT NULL COMMENT '鎺ユ敹浜',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'APPROVAL/ANNOUNCEMENT/AT/SYSTEM',
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '閫氱煡鏍囬?',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '閫氱煡鍐呭?',
  `is_read` tinyint(0) NULL DEFAULT 0 COMMENT '0=鏈?? 1=宸茶?',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_user_read`(`user_id`, `is_read`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '閫氱煡娑堟伅' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of notification
-- ----------------------------

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(0) NOT NULL DEFAULT 0 COMMENT '鐖堕儴闂↖D',
  `dept_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '閮ㄩ棬鍚嶇О',
  `sort` int(0) NULL DEFAULT 0 COMMENT '鎺掑簭',
  `leader_id` bigint(0) NULL DEFAULT NULL COMMENT '閮ㄩ棬璐熻矗浜篒D',
  `status` tinyint(0) NULL DEFAULT 1 COMMENT '0=鍋滅敤 1=姝ｅ父',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  `deleted` tinyint(0) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '閮ㄩ棬琛' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (1, 0, '南京红太阳股份公司', 1, 1, 1, NULL, '2026-05-25 22:04:05', 'admin', '2026-06-27 16:52:23', 0);
INSERT INTO `sys_dept` VALUES (2, 1, '信息技术部', 1, NULL, 1, NULL, '2026-05-25 22:04:05', 'admin', '2026-06-27 16:52:36', 0);
INSERT INTO `sys_dept` VALUES (3, 1, '人力资源部', 2, NULL, 1, NULL, '2026-05-25 22:04:05', 'admin', '2026-06-27 16:52:46', 0);
INSERT INTO `sys_dept` VALUES (4, 1, '财务部', 3, NULL, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_dept` VALUES (5, 1, '行政部', 4, NULL, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_dept` VALUES (6, 0, '测试部门', 0, NULL, 1, NULL, NULL, NULL, '2026-05-25 23:06:22', 0);
INSERT INTO `sys_dept` VALUES (7, 1, '贸易销售部', 5, NULL, 1, 'admin', '2026-06-27 16:53:22', 'admin', '2026-06-27 16:54:07', 0);
INSERT INTO `sys_dept` VALUES (8, 1, '采购部', 6, NULL, 1, 'admin', '2026-06-27 16:53:52', 'admin', '2026-06-27 16:53:52', 0);

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `parent_id` bigint(0) NOT NULL DEFAULT 0 COMMENT '鐖惰彍鍗旾D',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '鑿滃崟鍚嶇О',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'M=鐩?綍 C=鑿滃崟 B=鎸夐挳',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鍓嶇?璺?敱璺?緞',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鍓嶇?缁勪欢璺?緞',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鏉冮檺鏍囪瘑',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鑿滃崟鍥炬爣',
  `sort` int(0) NULL DEFAULT 0 COMMENT '鎺掑簭',
  `visible` tinyint(0) NULL DEFAULT 1 COMMENT '0=闅愯棌 1=鏄剧ず',
  `status` tinyint(0) NULL DEFAULT 1 COMMENT '0=鍋滅敤 1=姝ｅ父',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  `deleted` tinyint(0) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鑿滃崟琛' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, 0, '系统管理', 'M', '/system', NULL, NULL, 'SettingOutlined', 1, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (2, 1, '用户管理', 'C', 'user', 'system/user/index', 'system:user:list', 'UserOutlined', 1, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (3, 1, '角色管理', 'C', 'role', 'system/role/index', 'system:role:list', 'TeamOutlined', 2, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (4, 1, '菜单管理', 'C', 'menu', 'system/menu/index', 'system:menu:list', 'MenuOutlined', 3, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (5, 1, '部门管理', 'C', 'dept', 'system/dept/index', 'system:dept:list', 'ApartmentOutlined', 4, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (6, 0, '考勤管理', 'M', '/attendance', NULL, NULL, 'ClockCircleOutlined', 2, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (7, 6, '打卡记录', 'C', 'clock', 'attendance/clock/index', 'attendance:clock:list', 'FieldTimeOutlined', 1, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (8, 6, '考勤统计', 'C', 'report', 'attendance/report/index', 'attendance:report:view', 'BarChartOutlined', 2, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (9, 0, '审批管理', 'M', '/approval', NULL, NULL, 'AuditOutlined', 3, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (10, 9, '发起审批', 'C', 'apply', 'approval/apply/index', 'approval:apply:add', 'FormOutlined', 1, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (11, 9, '我的审批', 'C', 'todo', 'approval/todo/index', 'approval:todo:list', 'SolutionOutlined', 2, 1, 1, NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_menu` VALUES (12, 6, '排班管理', 'C', 'schedule', 'attendance/schedule/index', 'attendance:schedule:list', 'ScheduleOutlined', 0, 1, 1, NULL, '2026-05-26 21:13:34', NULL, '2026-05-26 21:13:34', 0);
INSERT INTO `sys_menu` VALUES (13, 6, '请假额度', 'C', 'leave', 'attendance/leave/index', 'attendance:leave:list', 'CalculatorOutlined', 3, 1, 1, NULL, '2026-05-26 21:26:23', NULL, '2026-05-26 21:26:23', 0);
INSERT INTO `sys_menu` VALUES (14, 0, '工作台', 'C', '/dashboard', 'dashboard/index', 'dashboard:view', 'DashboardOutlined', 0, 1, 1, NULL, '2026-05-26 21:42:21', NULL, '2026-05-26 21:42:21', 0);
INSERT INTO `sys_menu` VALUES (15, 0, '文档管理', 'M', '/document', NULL, NULL, 'FolderOutlined', 4, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (16, 15, '文档中心', 'C', 'index', 'document/index', 'document:list', 'FileOutlined', 1, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (17, 15, '我的文件', 'C', 'my', 'document/my', 'document:my', 'FileTextOutlined', 2, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (18, 0, '会议管理', 'M', '/meeting', NULL, NULL, 'VideoCameraOutlined', 5, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (19, 18, '会议室管理', 'C', 'room', 'meeting/room', 'meeting:room:list', 'HomeOutlined', 1, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (20, 18, '会议预约', 'C', 'booking', 'meeting/booking', 'meeting:booking:list', 'CalendarOutlined', 2, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (21, 0, '任务管理', 'M', '/task', NULL, NULL, 'ProjectOutlined', 6, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (22, 21, '我的任务', 'C', 'index', 'task/index', 'task:list', 'CarryOutOutlined', 1, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (23, 0, '公告通知', 'M', '/notice', NULL, NULL, 'BellOutlined', 7, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (24, 23, '公告管理', 'C', 'announcement', 'notice/announcement', 'notice:announcement:list', 'SoundOutlined', 1, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);
INSERT INTO `sys_menu` VALUES (25, 23, '消息中心', 'C', 'list', 'notice/list', 'notice:list', 'MailOutlined', 2, 1, 1, NULL, '2026-06-27 16:49:14', NULL, '2026-06-27 16:49:14', 0);

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '瑙掕壊鍚嶇О',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '瑙掕壊鏍囪瘑',
  `role_sort` int(0) NULL DEFAULT 0 COMMENT '鎺掑簭',
  `data_scope` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'SCOPE_SELF' COMMENT '数据范围',
  `status` tinyint(0) NULL DEFAULT 1 COMMENT '0=鍋滅敤 1=姝ｅ父',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '澶囨敞',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  `deleted` tinyint(0) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_role_key`(`role_key`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '瑙掕壊琛' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'super_admin', 1, 'SCOPE_ALL', 1, '系统内置超级管理员', NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_role` VALUES (2, '公司管理员', 'company_admin', 2, 'SCOPE_COMPANY', 1, '公司级管理者', NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_role` VALUES (3, '部门主管', 'dept_manager', 3, 'SCOPE_DEPT_AND_CHILD', 1, '部门级管理者', NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);
INSERT INTO `sys_role` VALUES (4, '普通员工', 'employee', 4, 'SCOPE_SELF', 1, '默认角色', NULL, '2026-05-25 22:04:05', NULL, '2026-05-25 22:04:05', 0);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint(0) NOT NULL,
  `menu_id` bigint(0) NOT NULL,
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '瑙掕壊-鑿滃崟鍏宠仈' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 1);
INSERT INTO `sys_role_menu` VALUES (1, 2);
INSERT INTO `sys_role_menu` VALUES (1, 3);
INSERT INTO `sys_role_menu` VALUES (1, 4);
INSERT INTO `sys_role_menu` VALUES (1, 5);
INSERT INTO `sys_role_menu` VALUES (1, 6);
INSERT INTO `sys_role_menu` VALUES (1, 7);
INSERT INTO `sys_role_menu` VALUES (1, 8);
INSERT INTO `sys_role_menu` VALUES (1, 9);
INSERT INTO `sys_role_menu` VALUES (1, 10);
INSERT INTO `sys_role_menu` VALUES (1, 11);
INSERT INTO `sys_role_menu` VALUES (1, 12);
INSERT INTO `sys_role_menu` VALUES (1, 13);
INSERT INTO `sys_role_menu` VALUES (1, 14);
INSERT INTO `sys_role_menu` VALUES (1, 15);
INSERT INTO `sys_role_menu` VALUES (1, 16);
INSERT INTO `sys_role_menu` VALUES (1, 17);
INSERT INTO `sys_role_menu` VALUES (1, 18);
INSERT INTO `sys_role_menu` VALUES (1, 19);
INSERT INTO `sys_role_menu` VALUES (1, 20);
INSERT INTO `sys_role_menu` VALUES (1, 21);
INSERT INTO `sys_role_menu` VALUES (1, 22);
INSERT INTO `sys_role_menu` VALUES (1, 23);
INSERT INTO `sys_role_menu` VALUES (1, 24);
INSERT INTO `sys_role_menu` VALUES (1, 25);
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 5);
INSERT INTO `sys_role_menu` VALUES (2, 6);
INSERT INTO `sys_role_menu` VALUES (2, 7);
INSERT INTO `sys_role_menu` VALUES (2, 8);
INSERT INTO `sys_role_menu` VALUES (2, 9);
INSERT INTO `sys_role_menu` VALUES (2, 10);
INSERT INTO `sys_role_menu` VALUES (2, 11);
INSERT INTO `sys_role_menu` VALUES (2, 12);
INSERT INTO `sys_role_menu` VALUES (2, 13);
INSERT INTO `sys_role_menu` VALUES (2, 15);
INSERT INTO `sys_role_menu` VALUES (2, 16);
INSERT INTO `sys_role_menu` VALUES (2, 17);
INSERT INTO `sys_role_menu` VALUES (2, 18);
INSERT INTO `sys_role_menu` VALUES (2, 19);
INSERT INTO `sys_role_menu` VALUES (2, 20);
INSERT INTO `sys_role_menu` VALUES (2, 21);
INSERT INTO `sys_role_menu` VALUES (2, 22);
INSERT INTO `sys_role_menu` VALUES (2, 23);
INSERT INTO `sys_role_menu` VALUES (2, 24);
INSERT INTO `sys_role_menu` VALUES (2, 25);
INSERT INTO `sys_role_menu` VALUES (3, 6);
INSERT INTO `sys_role_menu` VALUES (3, 7);
INSERT INTO `sys_role_menu` VALUES (3, 8);
INSERT INTO `sys_role_menu` VALUES (3, 9);
INSERT INTO `sys_role_menu` VALUES (3, 10);
INSERT INTO `sys_role_menu` VALUES (3, 11);
INSERT INTO `sys_role_menu` VALUES (3, 12);
INSERT INTO `sys_role_menu` VALUES (3, 13);
INSERT INTO `sys_role_menu` VALUES (3, 14);
INSERT INTO `sys_role_menu` VALUES (3, 15);
INSERT INTO `sys_role_menu` VALUES (3, 16);
INSERT INTO `sys_role_menu` VALUES (3, 17);
INSERT INTO `sys_role_menu` VALUES (3, 18);
INSERT INTO `sys_role_menu` VALUES (3, 19);
INSERT INTO `sys_role_menu` VALUES (3, 20);
INSERT INTO `sys_role_menu` VALUES (3, 21);
INSERT INTO `sys_role_menu` VALUES (3, 22);
INSERT INTO `sys_role_menu` VALUES (3, 23);
INSERT INTO `sys_role_menu` VALUES (3, 24);
INSERT INTO `sys_role_menu` VALUES (3, 25);
INSERT INTO `sys_role_menu` VALUES (4, 6);
INSERT INTO `sys_role_menu` VALUES (4, 7);
INSERT INTO `sys_role_menu` VALUES (4, 8);
INSERT INTO `sys_role_menu` VALUES (4, 10);
INSERT INTO `sys_role_menu` VALUES (4, 12);
INSERT INTO `sys_role_menu` VALUES (4, 13);
INSERT INTO `sys_role_menu` VALUES (4, 14);
INSERT INTO `sys_role_menu` VALUES (4, 15);
INSERT INTO `sys_role_menu` VALUES (4, 16);
INSERT INTO `sys_role_menu` VALUES (4, 17);
INSERT INTO `sys_role_menu` VALUES (4, 18);
INSERT INTO `sys_role_menu` VALUES (4, 19);
INSERT INTO `sys_role_menu` VALUES (4, 20);
INSERT INTO `sys_role_menu` VALUES (4, 21);
INSERT INTO `sys_role_menu` VALUES (4, 22);
INSERT INTO `sys_role_menu` VALUES (4, 23);
INSERT INTO `sys_role_menu` VALUES (4, 24);
INSERT INTO `sys_role_menu` VALUES (4, 25);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `employee_id` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '工号',
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '鐧诲綍璐﹀彿',
  `password` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT 'BCrypt 鍔犲瘑瀵嗙爜',
  `real_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鐪熷疄濮撳悕',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '閭??',
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鎵嬫満鍙',
  `dept_id` bigint(0) NULL DEFAULT NULL COMMENT '鎵?睘閮ㄩ棬ID',
  `avatar` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '澶村儚URL',
  `status` tinyint(0) NULL DEFAULT 1 COMMENT '0=绂佺敤 1=姝ｅ父',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '澶囨敞',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鍒涘缓浜',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '鏇存柊浜',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0) ON UPDATE CURRENT_TIMESTAMP(0),
  `deleted` tinyint(0) NULL DEFAULT 0 COMMENT '0=鏈?垹闄?1=宸插垹闄',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username`) USING BTREE,
  UNIQUE INDEX `uk_employee_id`(`employee_id`) USING BTREE,
  INDEX `idx_dept_id`(`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鐢ㄦ埛琛' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 'A001', 'admin', '$2b$10$mbn3BRlCtiteHjGfLVkFCOAMdGiuZgYVsEsWMsH3qs297wVUVnAra', '超级管理员', NULL, NULL, 1, NULL, 1, NULL, NULL, '2026-05-25 22:03:21', NULL, '2026-05-26 23:02:31', 0);
INSERT INTO `sys_user` VALUES (2, 'A002', 'wongchiu', '$2a$10$uyXNV4Ma1IJ0Uf5i3JUfAuZcUNJDpGP753MNPiU8J8AcaGoyqTXdy', '黄超', '1123456@kk.com', '17788889999', 2, NULL, 1, NULL, NULL, NULL, NULL, '2026-05-26 23:02:43', 0);
INSERT INTO `sys_user` VALUES (3, 'A003', 'testuser3', '$2a$10$9i.8SDqNDhKfoLJmVDWZIOQZ7/D6uPjuR6x04rwpGdCN8kv2af4UK', 'test', NULL, NULL, NULL, NULL, 1, NULL, NULL, NULL, 'wongchiu', '2026-05-26 23:02:43', 1);
INSERT INTO `sys_user` VALUES (5, 'A005', 'kk', '$2a$10$0tNyfwySKMYXG/eEce5PxuASmwmEaAj/oE7MCH0n8O.xKJuhAf2/O', 'kk', '123@kk.com', '12566665555', 5, NULL, 1, NULL, 'admin', '2026-05-26 21:30:48', 'admin', '2026-05-26 23:02:43', 0);
INSERT INTO `sys_user` VALUES (6, '010001', '周杰伦', '$2a$10$YB/RtiYbYjtcuIQFxy54MeE5xGZX8OV.PvkziICKpcWvHe/HZyy96', '周杰伦', 'hh@gmail.com', '18898536651', 3, NULL, 1, NULL, 'admin', '2026-06-27 16:55:46', 'admin', '2026-06-27 16:55:46', 0);
INSERT INTO `sys_user` VALUES (7, '010002', '林宥嘉', '$2a$10$YaDtF6DSF4sXD9iZZBsM1O/1to/38F3aevfpKLVjGGy/Oi8V0qxnG', '林宥嘉', 'll@gmail.com', '18898536652', 3, NULL, 1, NULL, 'admin', '2026-06-27 16:58:53', 'admin', '2026-06-27 16:58:53', 0);
INSERT INTO `sys_user` VALUES (8, '010003', '张学友', '$2a$10$na870oYskiD.xH8IawSdBeAIYA3vwpz0GkzJ8pJCQOrinjDKt.1ai', '张学友', '44@gmail.com', '18898536653', 5, NULL, 1, NULL, 'admin', '2026-06-27 16:59:50', 'admin', '2026-06-27 16:59:50', 0);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint(0) NOT NULL,
  `role_id` bigint(0) NOT NULL,
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '鐢ㄦ埛-瑙掕壊鍏宠仈' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (1, 2);
INSERT INTO `sys_user_role` VALUES (2, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (2, 3);
INSERT INTO `sys_user_role` VALUES (2, 4);
INSERT INTO `sys_user_role` VALUES (5, 4);
INSERT INTO `sys_user_role` VALUES (6, 4);
INSERT INTO `sys_user_role` VALUES (7, 3);
INSERT INTO `sys_user_role` VALUES (8, 3);

-- ----------------------------
-- Table structure for task_info
-- ----------------------------
DROP TABLE IF EXISTS `task_info`;
CREATE TABLE `task_info`  (
  `id` bigint(0) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
  `creator_id` bigint(0) NOT NULL,
  `assignee_id` bigint(0) NULL DEFAULT NULL,
  `priority` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'MEDIUM',
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'PENDING',
  `deadline` datetime(0) NULL DEFAULT NULL,
  `completed_time` datetime(0) NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
  `update_time` datetime(0) NULL DEFAULT NULL,
  `deleted` tinyint(0) NULL DEFAULT 0,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_creator`(`creator_id`) USING BTREE,
  INDEX `idx_assignee`(`assignee_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of task_info
-- ----------------------------
INSERT INTO `task_info` VALUES (1, 'Test Task', 'Content', 1, NULL, 'HIGH', 'PENDING', NULL, NULL, '2026-06-27 16:50:17', NULL, 0);

SET FOREIGN_KEY_CHECKS = 1;
