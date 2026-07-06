/*
 Navicat Premium Data Transfer

 Source Server         : 本地MySQL-老丁
 Source Server Type    : MySQL
 Source Server Version : 50717
 Source Host           : localhost:3306
 Source Schema         : pms

 Target Server Type    : MySQL
 Target Server Version : 50717
 File Encoding         : 65001

 Date: 22/01/2024 16:13:54
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for asset_building
-- ----------------------------
DROP TABLE IF EXISTS `asset_building`;
CREATE TABLE `asset_building`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `block_id` bigint(20) NULL DEFAULT NULL COMMENT '商圈编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '楼栋名称',
  `number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '楼栋号',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '楼栋表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of asset_building
-- ----------------------------
INSERT INTO `asset_building` VALUES (1, 1, 'B26栋', 'B26', '2023-03-04 11:52:49', NULL, '2023-03-19 23:05:55', 'admin');
INSERT INTO `asset_building` VALUES (2, 1, 'B27栋', 'B27', '2023-03-04 14:15:33', NULL, NULL, NULL);
INSERT INTO `asset_building` VALUES (3, 1, 'B22栋', 'B22', '2023-03-04 14:15:52', NULL, NULL, NULL);
INSERT INTO `asset_building` VALUES (4, 1, 'A8栋', 'A8', '2023-03-04 14:16:12', NULL, NULL, NULL);
INSERT INTO `asset_building` VALUES (5, 2, 'A座', 'A', '2023-03-04 14:16:32', NULL, NULL, NULL);
INSERT INTO `asset_building` VALUES (6, 2, 'B座', 'B', '2023-03-04 14:16:43', NULL, NULL, NULL);
INSERT INTO `asset_building` VALUES (7, 2, 'C座', 'C', '2023-03-04 14:16:57', NULL, NULL, NULL);
INSERT INTO `asset_building` VALUES (8, 3, 'A区1栋', 'A1', '2023-03-04 14:17:20', NULL, '2023-03-16 23:02:56', 'admin');
INSERT INTO `asset_building` VALUES (9, 3, 'B区1栋', 'B1', '2023-03-04 14:17:35', NULL, '2023-03-16 23:03:00', 'admin');

-- ----------------------------
-- Table structure for asset_house
-- ----------------------------
DROP TABLE IF EXISTS `asset_house`;
CREATE TABLE `asset_house`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '房号',
  `name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '完整编号=block_code-building_code-floor-code',
  `block_id` bigint(20) NULL DEFAULT NULL COMMENT '商圈编号',
  `building_id` bigint(20) NULL DEFAULT NULL COMMENT '楼栋编号',
  `floor` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '楼层',
  `state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态--对应字典表asset_house_state',
  `state_end_time` datetime(0) NULL DEFAULT NULL COMMENT '状态结束时间',
  `owner_id` bigint(11) NULL DEFAULT NULL COMMENT '当前拥有单位的业主ID',
  `state_company` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '绑定的单位',
  `building_square` decimal(10, 2) NULL DEFAULT NULL COMMENT '占地面积',
  `use_square` decimal(10, 2) NULL DEFAULT NULL COMMENT '使用面积',
  `rent_fee` decimal(10, 2) NULL DEFAULT NULL COMMENT '租金',
  `remark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商铺|单位表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of asset_house
-- ----------------------------
INSERT INTO `asset_house` VALUES (1, '101', 'JRG-B26-1-101', 1, 1, '1', 'empty', NULL, NULL, '', 1000.00, 800.00, 100000.00, '无', '2023-03-04 16:21:48', 'admin', '2023-03-19 23:21:26', 'admin');
INSERT INTO `asset_house` VALUES (2, '102', 'JRG-B26-1-102', 1, 1, '1', 'rented', '2027-01-01 00:00:00', 5, '雷欧教育', 200.00, 180.00, 45000.00, NULL, '2023-03-06 16:38:13', 'admin', '2024-01-18 16:55:50', 'admin');
INSERT INTO `asset_house` VALUES (3, '103', 'JRG-B26-1-103', 1, 1, '1', 'empty', NULL, NULL, NULL, 300.00, 250.00, NULL, NULL, '2023-03-06 16:38:35', 'admin', '2024-01-18 09:58:11', 'admin');
INSERT INTO `asset_house` VALUES (4, '104', 'JRG-B26-1-104', 1, 1, '1', 'empty', NULL, NULL, NULL, 400.00, 300.00, 28000.00, NULL, '2023-03-06 16:38:57', 'admin', '2023-03-16 23:07:38', 'admin');
INSERT INTO `asset_house` VALUES (5, '201', 'JRG-B26-2-201', 1, 1, '2', 'empty', NULL, NULL, NULL, 200.00, 180.00, 7000.00, NULL, '2023-03-06 16:39:21', 'admin', '2023-03-16 23:07:42', 'admin');
INSERT INTO `asset_house` VALUES (6, '202', 'JRG-B26-2-202', 1, 1, '2', 'empty', NULL, NULL, NULL, 200.00, 180.00, 14000.00, NULL, '2023-03-06 16:39:40', 'admin', '2023-03-16 23:07:45', 'admin');

-- ----------------------------
-- Table structure for asset_house_block
-- ----------------------------
DROP TABLE IF EXISTS `asset_house_block`;
CREATE TABLE `asset_house_block`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '商圈编号',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '商圈名',
  `address` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '商圈地址',
  `remark` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `house_unique_index`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '商圈|小区表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of asset_house_block
-- ----------------------------
INSERT INTO `asset_house_block` VALUES (1, 'JRG', '光谷金融港', '光谷大道109号', '无', '2023-03-04 10:47:51', NULL, '2023-03-16 23:02:23', 'admin');
INSERT INTO `asset_house_block` VALUES (2, 'MGC', '当代梦工厂', '光谷大道108号', '无', '2023-03-04 11:03:01', NULL, '2023-03-16 23:02:35', 'admin');
INSERT INTO `asset_house_block` VALUES (3, 'RJY', '光谷软件园', '关山大道100号', '无', '2023-03-04 11:03:28', NULL, '2023-03-16 23:02:42', 'admin');

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------
INSERT INTO `gen_table` VALUES (1, 'asset_house_block', '商圈表', NULL, NULL, 'AssetHouseBlock', 'crud', 'element-ui', 'com.leige.asset', 'asset', 'block', '商圈管理', 'leige', '0', '/', '{\"parentMenuId\":1061}', 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51', NULL);
INSERT INTO `gen_table` VALUES (2, 'asset_building', '楼栋表', NULL, NULL, 'AssetBuilding', 'crud', 'element-ui', 'com.leige.asset', 'asset', 'building', '楼栋管理', 'leige', '0', '/', '{\"parentMenuId\":\"1061\"}', 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15', NULL);
INSERT INTO `gen_table` VALUES (3, 'asset_house', '商铺|单位表', NULL, NULL, 'AssetHouse', 'crud', 'element-ui', 'com.leige.asset', 'asset', 'house', '商铺管理', 'leige', '0', '/', '{\"parentMenuId\":1061}', 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54', NULL);
INSERT INTO `gen_table` VALUES (4, 'owner_user', '业主信息表', NULL, NULL, 'OwnerUser', 'crud', 'element-ui', 'com.leige.owner', 'owner', 'user', '业主信息', 'leige', '0', '/', '{\"parentMenuId\":1080}', 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38', NULL);
INSERT INTO `gen_table` VALUES (5, 'pay_fee_item', '收费项', NULL, NULL, 'PayFeeItem', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'feeItem', '收费项目管理', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23', NULL);
INSERT INTO `gen_table` VALUES (6, 'pay_deposit', '押金表', NULL, NULL, 'PayDeposit', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'deposit', '押金管理', 'leige', '0', '/', '{\"parentMenuId\":\"1087\"}', 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55', NULL);
INSERT INTO `gen_table` VALUES (7, 'pay_temp', '临时收费表', NULL, NULL, 'PayTemp', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'temp', '临时收费', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56', NULL);
INSERT INTO `gen_table` VALUES (8, 'pay_prestore', '预存表', NULL, NULL, 'PayPrestore', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'prestore', '预存', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37', NULL);
INSERT INTO `gen_table` VALUES (9, 'pay_prestore_account', '预存款余额账户', NULL, NULL, 'PayPrestoreAccount', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'account', '预存款余额账户', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06', NULL);
INSERT INTO `gen_table` VALUES (10, 'pay_fee_setting', '默认收费项', NULL, NULL, 'PayFeeSetting', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'setting', '默认收费项', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-16 14:32:10', '', '2024-01-16 14:32:34', NULL);
INSERT INTO `gen_table` VALUES (11, 'pay_contract', '出租出售合同', NULL, NULL, 'PayContract', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'contract', '出租出售合同', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46', NULL);
INSERT INTO `gen_table` VALUES (12, 'pay_contract_fee', '合同收费项目', NULL, NULL, 'PayContractFee', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'fee', '合同收费项目', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11', NULL);
INSERT INTO `gen_table` VALUES (13, 'pay_order', '订单表', NULL, NULL, 'PayOrder', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'order', '订单项目', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44', NULL);
INSERT INTO `gen_table` VALUES (14, 'pay_trade_order', '支付订单表', NULL, NULL, 'PayTradeOrder', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'order', '支付订单', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-19 08:59:56', '', '2024-01-19 09:00:33', NULL);
INSERT INTO `gen_table` VALUES (15, 'pay_trade_order_item', '支付订单详情表', NULL, NULL, 'PayTradeOrderItem', 'crud', 'element-ui', 'com.leige.pay', 'pay', 'item', '支付订单详情', 'leige', '0', '/', '{\"parentMenuId\":1087}', 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:49', NULL);

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint(20) NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int(11) NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 214 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
INSERT INTO `gen_table_column` VALUES (1, 1, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, '1', NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (2, 1, 'code', '商圈编号', 'varchar(50)', 'String', 'code', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (3, 1, 'name', '商圈名', 'varchar(100)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (4, 1, 'address', '商圈地址', 'varchar(200)', 'String', 'address', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (5, 1, 'remark', '备注', 'varchar(1000)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 5, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (6, 1, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, '1', NULL, 'EQ', 'datetime', '', 6, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (7, 1, 'create_by', '创建人', 'varchar(50)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (8, 1, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (9, 1, 'update_by', '修改人', 'varchar(50)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2024-01-13 11:13:13', '', '2024-01-13 11:15:51');
INSERT INTO `gen_table_column` VALUES (10, 2, 'id', '编号', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, '1', NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15');
INSERT INTO `gen_table_column` VALUES (11, 2, 'block_id', '商圈名称', 'bigint(20)', 'Long', 'blockId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', '', 2, 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15');
INSERT INTO `gen_table_column` VALUES (12, 2, 'name', '楼栋名称', 'varchar(100)', 'String', 'name', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15');
INSERT INTO `gen_table_column` VALUES (13, 2, 'number', '楼栋号', 'varchar(20)', 'String', 'number', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15');
INSERT INTO `gen_table_column` VALUES (14, 2, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, '1', NULL, 'EQ', 'datetime', '', 5, 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15');
INSERT INTO `gen_table_column` VALUES (15, 2, 'create_by', '创建人', 'varchar(20)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15');
INSERT INTO `gen_table_column` VALUES (16, 2, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15');
INSERT INTO `gen_table_column` VALUES (17, 2, 'update_by', '修改人', 'varchar(20)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2024-01-13 14:23:32', '', '2024-01-13 14:27:15');
INSERT INTO `gen_table_column` VALUES (18, 3, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (19, 3, 'code', '房号', 'varchar(10)', 'String', 'code', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (20, 3, 'name', '完整编号', 'varchar(20)', 'String', 'name', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (21, 3, 'block_id', '商圈编号', 'bigint(20)', 'Long', 'blockId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (22, 3, 'building_id', '楼栋编号', 'bigint(20)', 'Long', 'buildingId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (23, 3, 'floor', '楼层', 'varchar(10)', 'String', 'floor', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (24, 3, 'state', '状态', 'varchar(10)', 'String', 'state', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'select', 'asset_house_state', 7, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (25, 3, 'state_end_time', '状态结束时间', 'datetime', 'Date', 'stateEndTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 8, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (26, 3, 'owner_id', '当前拥有单位的业主ID', 'bigint(11)', 'Long', 'ownerId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (27, 3, 'state_company', '绑定的单位', 'varchar(100)', 'String', 'stateCompany', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (28, 3, 'building_square', '占地面积', 'decimal(10,2)', 'BigDecimal', 'buildingSquare', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (29, 3, 'use_square', '使用面积', 'decimal(10,2)', 'BigDecimal', 'useSquare', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (30, 3, 'rent_fee', '租金', 'decimal(10,2)', 'BigDecimal', 'rentFee', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (31, 3, 'remark', '备注', 'varchar(100)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'input', '', 14, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (32, 3, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 15, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (33, 3, 'create_by', '创建人', 'varchar(20)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 16, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (34, 3, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 17, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (35, 3, 'update_by', '修改人', 'varchar(20)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 18, 'admin', '2024-01-13 15:57:47', '', '2024-01-13 16:02:54');
INSERT INTO `gen_table_column` VALUES (36, 4, 'id', '用户ID', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (37, 4, 'union_id', '微信unionId', 'varchar(28)', 'String', 'unionId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (38, 4, 'open_id', '微信openId', 'varchar(28)', 'String', 'openId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (39, 4, 'token', '登录标识', 'varchar(20)', 'String', 'token', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (40, 4, 'company', '公司名', 'varchar(200)', 'String', 'company', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (41, 4, 'username', '真实姓名', 'varchar(30)', 'String', 'username', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 6, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (42, 4, 'identity', '身份证号', 'varchar(18)', 'String', 'identity', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (43, 4, 'nick_name', '用户昵称', 'varchar(30)', 'String', 'nickName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 8, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (44, 4, 'user_type', '用户类型（00系统用户）', 'varchar(2)', 'String', 'userType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 9, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (45, 4, 'email', '用户邮箱', 'varchar(50)', 'String', 'email', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (46, 4, 'phone', '手机号码', 'varchar(11)', 'String', 'phone', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (47, 4, 'sex', '用户性别（0男 1女 2未知）', 'char(1)', 'String', 'sex', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 12, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (48, 4, 'avatar', '头像地址', 'varchar(100)', 'String', 'avatar', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (49, 4, 'status', '帐号状态（0正常 1停用）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 14, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (50, 4, 'rented_count', '在租的数量', 'int(11)', 'Long', 'rentedCount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (51, 4, 'own_count', '拥有的数量', 'int(11)', 'Long', 'ownCount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (52, 4, 'is_bind', '0未绑定，1已绑定', 'char(1)', 'String', 'isBind', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (53, 4, 'remark', '备注', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 18, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (54, 4, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 19, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (55, 4, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 20, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (56, 4, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 21, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (57, 4, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 22, 'admin', '2024-01-15 09:09:07', '', '2024-01-15 09:09:38');
INSERT INTO `gen_table_column` VALUES (58, 5, 'id', '主键', 'bigint(50)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (59, 5, 'type', '收费项分类字典表', 'varchar(50)', 'String', 'type', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 2, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (60, 5, 'name', '收费项目名', 'varchar(100)', 'String', 'name', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (61, 5, 'price', '单价', 'decimal(10,4)', 'BigDecimal', 'price', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (62, 5, 'num_type', '数量', 'varchar(50)', 'String', 'numType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 5, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (63, 5, 'period', '费用周期(月为单位)字典表', 'int(2)', 'Integer', 'period', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (64, 5, 'formula', '费用计算公式字典表', 'varchar(50)', 'String', 'formula', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (65, 5, 'formula_expression', '自定义', 'varchar(1000)', 'String', 'formulaExpression', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 8, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (66, 5, 'late_fee_enable', '是否产生滞纳金', 'char(1)', 'String', 'lateFeeEnable', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (67, 5, 'late_fee_days', '滞纳金延迟多久收', 'int(11)', 'Long', 'lateFeeDays', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (68, 5, 'late_fee_rate', '滞纳金比例', 'varchar(255)', 'String', 'lateFeeRate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (69, 5, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (70, 5, 'create_by', '创建用户', 'varchar(50)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 13, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (71, 5, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 14, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (72, 5, 'update_by', '修改用户', 'varchar(50)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 15, 'admin', '2024-01-15 10:12:49', '', '2024-01-15 10:13:23');
INSERT INTO `gen_table_column` VALUES (73, 6, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (74, 6, 'resource_name', '资源名', 'varchar(50)', 'String', 'resourceName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (75, 6, 'resource_id', '资源id', 'bigint(20)', 'Long', 'resourceId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (76, 6, 'block', '商圈', 'bigint(20)', 'Long', 'block', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (77, 6, 'fee_item_id', '收费项目ID', 'bigint(20)', 'Long', 'feeItemId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (78, 6, 'fee_item_name', '收费项名', 'varchar(50)', 'String', 'feeItemName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 6, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (79, 6, 'fee_user', '客户姓名', 'varchar(50)', 'String', 'feeUser', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 7, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (80, 6, 'amt', '金额', 'decimal(10,2)', 'BigDecimal', 'amt', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (81, 6, 'pay_type', '付款方式 字典表', 'char(10)', 'String', 'payType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 9, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (82, 6, 'refund_type', '退费方式', 'varchar(50)', 'String', 'refundType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 10, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (83, 6, 'operate_user', '收款人', 'varchar(50)', 'String', 'operateUser', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (84, 6, 'operate_time', '收款时间', 'datetime', 'Date', 'operateTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 12, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (85, 6, 'refund_user', '退款人', 'varchar(50)', 'String', 'refundUser', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (86, 6, 'refund_time', '退款时间', 'datetime', 'Date', 'refundTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 14, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (87, 6, 'remark', '备注', 'varchar(200)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'input', '', 15, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (88, 6, 'pay_no', '支付单号', 'varchar(200)', 'String', 'payNo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (89, 6, 'refund_no', '退款单号', 'varchar(200)', 'String', 'refundNo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (90, 6, 'state', '状态', 'varchar(10)', 'String', 'state', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (91, 6, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 19, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (92, 6, 'create_by', '创建用户', 'varchar(50)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 20, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (93, 6, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 21, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (94, 6, 'update_by', '修改用户', 'varchar(50)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 22, 'admin', '2024-01-15 11:05:50', '', '2024-01-15 11:06:55');
INSERT INTO `gen_table_column` VALUES (95, 7, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (96, 7, 'resource_name', '资源名', 'varchar(50)', 'String', 'resourceName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (97, 7, 'resource_id', '资源id', 'bigint(20)', 'Long', 'resourceId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (98, 7, 'block', '商铺区域', 'bigint(20)', 'Long', 'block', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (99, 7, 'fee_item_id', '收费项目ID', 'bigint(20)', 'Long', 'feeItemId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (100, 7, 'fee_item_name', '收费项名', 'varchar(50)', 'String', 'feeItemName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 6, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (101, 7, 'fee_user', '客户姓名', 'varchar(50)', 'String', 'feeUser', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 7, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (102, 7, 'amt', '金额', 'decimal(10,2)', 'BigDecimal', 'amt', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (103, 7, 'pay_type', '付款方式', 'varchar(50)', 'String', 'payType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 9, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (104, 7, 'refund_type', '退费方式', 'varchar(50)', 'String', 'refundType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 10, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (105, 7, 'operate_user', '收款人', 'varchar(50)', 'String', 'operateUser', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (106, 7, 'operate_time', '收款时间', 'datetime', 'Date', 'operateTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 12, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (107, 7, 'refund_user', '退款人', 'varchar(50)', 'String', 'refundUser', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (108, 7, 'refund_time', '退款时间', 'date', 'Date', 'refundTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 14, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (109, 7, 'remark', '备注', 'varchar(200)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'input', '', 15, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (110, 7, 'pay_no', '支付单号', 'varchar(200)', 'String', 'payNo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (111, 7, 'refund_no', '退款单号', 'varchar(200)', 'String', 'refundNo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 17, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (112, 7, 'state', '状态', 'varchar(10)', 'String', 'state', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 18, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (113, 7, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 19, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (114, 7, 'create_by', '创建用户', 'varchar(50)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 20, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (115, 7, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 21, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (116, 7, 'update_by', '修改用户', 'varchar(50)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 22, 'admin', '2024-01-15 16:06:12', '', '2024-01-15 16:06:56');
INSERT INTO `gen_table_column` VALUES (117, 8, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (118, 8, 'fee_user_id', '客户ID', 'bigint(20)', 'Long', 'feeUserId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (119, 8, 'fee_user_name', '客户姓名', 'varchar(50)', 'String', 'feeUserName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (120, 8, 'amt', '发生金额', 'decimal(10,2)', 'BigDecimal', 'amt', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (121, 8, 'pay_type', '付款方式', 'varchar(50)', 'String', 'payType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 5, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (122, 8, 'type', '类型pay,refund', 'varchar(10)', 'String', 'type', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 6, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (123, 8, 'state', '订单状态', 'char(1)', 'String', 'state', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (124, 8, 'remark', '备注', 'varchar(200)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'input', '', 8, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (125, 8, 'order_no', '支付单号', 'varchar(200)', 'String', 'orderNo', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 9, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (126, 8, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (127, 8, 'create_by', '创建用户', 'varchar(50)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (128, 8, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (129, 8, 'update_by', '修改用户', 'varchar(50)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 13, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:30:37');
INSERT INTO `gen_table_column` VALUES (130, 9, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06');
INSERT INTO `gen_table_column` VALUES (131, 9, 'fee_user_id', '业主ID', 'bigint(20)', 'Long', 'feeUserId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06');
INSERT INTO `gen_table_column` VALUES (132, 9, 'fee_user_name', '业主名称', 'varchar(100)', 'String', 'feeUserName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06');
INSERT INTO `gen_table_column` VALUES (133, 9, 'amt', '总金额', 'decimal(10,2)', 'BigDecimal', 'amt', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06');
INSERT INTO `gen_table_column` VALUES (134, 9, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 5, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06');
INSERT INTO `gen_table_column` VALUES (135, 9, 'create_by', '创建用户', 'varchar(50)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 6, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06');
INSERT INTO `gen_table_column` VALUES (136, 9, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 7, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06');
INSERT INTO `gen_table_column` VALUES (137, 9, 'update_by', '修改用户', 'varchar(50)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2024-01-15 16:25:41', '', '2024-01-15 16:31:06');
INSERT INTO `gen_table_column` VALUES (138, 10, 'fee_item_id', '收费项ID', 'bigint(20)', 'Long', 'feeItemId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-16 14:32:10', '', '2024-01-16 14:32:34');
INSERT INTO `gen_table_column` VALUES (139, 10, 'type', '出租还是出售默认项(rented/sale)', 'varchar(10)', 'String', 'type', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'select', '', 2, 'admin', '2024-01-16 14:32:10', '', '2024-01-16 14:32:34');
INSERT INTO `gen_table_column` VALUES (140, 11, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (141, 11, 'code', '合同编号HT202303091212125612', 'varchar(50)', 'String', 'code', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (142, 11, 'house_id', '商铺ID', 'bigint(20)', 'Long', 'houseId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (143, 11, 'house_name', '商铺完整编号', 'varchar(255)', 'String', 'houseName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (144, 11, 'owner_id', '业主id', 'bigint(20)', 'Long', 'ownerId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (145, 11, 'owner_name', '业主姓名', 'varchar(255)', 'String', 'ownerName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 6, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (146, 11, 'owner_company', '业主公司名', 'varchar(255)', 'String', 'ownerCompany', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (147, 11, 'contract_type', '合同类型(sale/rented)', 'varchar(50)', 'String', 'contractType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 8, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (148, 11, 'rent_fee', '租金|销售额', 'decimal(11,2)', 'BigDecimal', 'rentFee', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (149, 11, 'begin_date', '开始使用时间', 'datetime', 'Date', 'beginDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 10, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (150, 11, 'period', '合约有效时间', 'varchar(20)', 'String', 'period', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (151, 11, 'end_date', '结束使用时间', 'datetime', 'Date', 'endDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 12, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (152, 11, 'user_trade', '从事的行业', 'varchar(50)', 'String', 'userTrade', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (153, 11, 'user_trade_detail', '行业的详细描述', 'varchar(200)', 'String', 'userTradeDetail', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (154, 11, 'state', '标志（1正常 2,撤销,3代表结束）', 'char(1)', 'String', 'state', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (155, 11, 'create_by', '创建用户', 'varchar(50)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 16, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (156, 11, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 17, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (157, 11, 'update_by', '修改用户', 'varchar(50)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 18, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (158, 11, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 19, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:18:46');
INSERT INTO `gen_table_column` VALUES (159, 12, 'id', '主键', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (160, 12, 'fee_item_id', '收费项id', 'bigint(20)', 'Long', 'feeItemId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (161, 12, 'contract_id', '合同ID', 'varchar(50)', 'String', 'contractId', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (162, 12, 'begin_date', '计费开始时间', 'date', 'Date', 'beginDate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 4, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (163, 12, 'end_date', '收费结束时间', 'date', 'Date', 'endDate', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (164, 12, 'next_bill_date', '下次计费时间', 'date', 'Date', 'nextBillDate', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (165, 12, 'times', '费用的征收次数', 'int(11)', 'Long', 'times', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (166, 12, 'create_by', '创建用户', 'varchar(50)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 8, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (167, 12, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 9, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (168, 12, 'update_by', '修改用户', 'varchar(50)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 10, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (169, 12, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 11, 'admin', '2024-01-16 16:17:59', '', '2024-01-16 16:19:11');
INSERT INTO `gen_table_column` VALUES (170, 13, 'id', 'ID', 'bigint(20)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (171, 13, 'order_id', '订单号', 'varchar(100)', 'String', 'orderId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (172, 13, 'item_name', '收费项目名', 'varchar(100)', 'String', 'itemName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (173, 13, 'begin_time', '起收时间', 'datetime', 'Date', 'beginTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 4, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (174, 13, 'end_time', '到期时间', 'datetime', 'Date', 'endTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 5, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (175, 13, 'pay_time', '支付时间', 'datetime', 'Date', 'payTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 6, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (176, 13, 'price', '单价', 'decimal(10,2)', 'BigDecimal', 'price', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (177, 13, 'num', '数量', 'int(11)', 'Long', 'num', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (178, 13, 'amt', '总金额', 'decimal(10,2)', 'BigDecimal', 'amt', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (179, 13, 'pay_type', '支付类型', 'varchar(10)', 'String', 'payType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 10, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (180, 13, 'pay_state', '支付状态', 'varchar(10)', 'String', 'payState', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (181, 13, 'house_id', '商铺ID', 'bigint(20)', 'Long', 'houseId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (182, 13, 'contract_id', '合同编号', 'bigint(20)', 'Long', 'contractId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (183, 13, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 14, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (184, 13, 'create_by', '创建人', 'varchar(100)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 15, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (185, 13, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 16, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (186, 13, 'update_by', '修改人', 'varchar(100)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 17, 'admin', '2024-01-18 14:18:04', '', '2024-01-18 14:18:44');
INSERT INTO `gen_table_column` VALUES (187, 14, 'id', '支付订单号', 'varchar(30)', 'String', 'id', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (188, 14, 'owner_id', '业主ID', 'bigint(11)', 'Long', 'ownerId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (189, 14, 'owner_name', '业主姓名', 'varchar(20)', 'String', 'ownerName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (190, 14, 'app_id', '应用ID', 'varchar(64)', 'String', 'appId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (191, 14, 'pay_type', '支付方式代码fee_method_options', 'varchar(20)', 'String', 'payType', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 5, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (192, 14, 'total_amount', '订单总额', 'decimal(15,2)', 'BigDecimal', 'totalAmount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (193, 14, 'receivable_amount', '实际支付金额', 'decimal(15,2)', 'BigDecimal', 'receivableAmount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (194, 14, 'yes_no', '是否代扣(Y/N)', 'char(1)', 'String', 'yesNo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (195, 14, 'withhold_amount', '代扣金额', 'decimal(15,2)', 'BigDecimal', 'withholdAmount', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 9, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (196, 14, 'state', '支付状态: 0-订单生成, 1-支付中, 2-支付成功, 3-支付失败, 4-已撤销, 5-已退款, 6-订单关闭', 'varchar(6)', 'String', 'state', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 10, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (197, 14, 'subject', '商品标题', 'varchar(64)', 'String', 'subject', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (198, 14, 'body', '商品描述信息', 'varchar(256)', 'String', 'body', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 12, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (199, 14, 'open_id', '渠道用户标识,如微信openId,支付宝账号', 'varchar(64)', 'String', 'openId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 13, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (200, 14, 'trade_no', '第三第支付的订单ID', 'varchar(30)', 'String', 'tradeNo', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 14, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (201, 14, 'err_code', '渠道支付错误码', 'varchar(128)', 'String', 'errCode', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 15, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (202, 14, 'err_msg', '渠道支付错误描述', 'varchar(256)', 'String', 'errMsg', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 16, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (203, 14, 'success_time', '订单支付成功时间', 'datetime', 'Date', 'successTime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 17, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (204, 14, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 18, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (205, 14, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 19, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (206, 14, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 20, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (207, 14, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 21, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:33');
INSERT INTO `gen_table_column` VALUES (208, 15, 'order_id', 'pay_order里面的order_id', 'varchar(100)', 'String', 'orderId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:49');
INSERT INTO `gen_table_column` VALUES (209, 15, 'trade_id', '订单表的ID', 'varchar(30)', 'String', 'tradeId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:49');
INSERT INTO `gen_table_column` VALUES (210, 15, 'item_name', '收费项目名', 'varchar(100)', 'String', 'itemName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:49');
INSERT INTO `gen_table_column` VALUES (211, 15, 'price', '单价', 'decimal(10,2)', 'BigDecimal', 'price', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:49');
INSERT INTO `gen_table_column` VALUES (212, 15, 'num', '数量', 'int(11)', 'Long', 'num', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:49');
INSERT INTO `gen_table_column` VALUES (213, 15, 'amt', '总金额', 'decimal(10,2)', 'BigDecimal', 'amt', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2024-01-19 08:59:57', '', '2024-01-19 09:00:49');

-- ----------------------------
-- Table structure for oa_complaints
-- ----------------------------
DROP TABLE IF EXISTS `oa_complaints`;
CREATE TABLE `oa_complaints`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `owner_id` bigint(20) NULL DEFAULT NULL COMMENT '业主Id',
  `no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '单号',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '标题',
  `apply_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '投诉人电话',
  `apply_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '投诉人姓名',
  `apply_category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类',
  `apply_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '投诉内容',
  `apply_requirements` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '投诉人的诉求',
  `apply_house` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '申请的商户编号',
  `apply_time` datetime(0) NULL DEFAULT NULL COMMENT '申请时间',
  `apply_img` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '图片',
  `app_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '受理说明',
  `app_time` datetime(0) NULL DEFAULT NULL COMMENT '受理时间',
  `confirm_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '问题确认备注',
  `assignee_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '领单人员',
  `assignee_user_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '领单人',
  `assignee_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '处理备注',
  `complaints_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `owner_score` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '客户评价分数',
  `owner_score_remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '客户评价内容',
  `return_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回访状态',
  `return_result` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回访结果',
  `return_remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回访意见',
  `end_time` datetime(0) NULL DEFAULT NULL COMMENT '工单结束时间',
  `time_consum` bigint(20) NULL DEFAULT NULL COMMENT '总耗时',
  `priority` int(11) NULL DEFAULT NULL COMMENT '优先级',
  `state` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '工单状态',
  `client` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据来源',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '投诉工单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of oa_complaints
-- ----------------------------
INSERT INTO `oa_complaints` VALUES (4, NULL, '1749321327928139776', '商铺【JRG-B26-1-101】发起的投诉工单', '15902715421', 'XXXX', 'service', '物业不作为', '物业不作为', 'JRG-B26-1-101', '2024-01-22 14:41:20', '/profile/upload/2024/01/22/静态表情包5_20240122144117A002.jpg', '已受理', '2024-01-22 14:41:35', '和XX达成一致', '2', '智慧物业', NULL, 'complete', '40', '克', 'has_visit', '20', '12312321', '2024-01-22 14:42:06', 0, NULL, NULL, 'web_property_owner', '', 'admin', '2024-01-22 14:41:20', '', '2024-01-22 14:41:35');

-- ----------------------------
-- Table structure for oa_repair
-- ----------------------------
DROP TABLE IF EXISTS `oa_repair`;
CREATE TABLE `oa_repair`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `owner_id` bigint(20) NULL DEFAULT NULL COMMENT '业主Id',
  `no` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报修单号',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报修标题',
  `apply_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报修电话',
  `apply_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报修者姓名',
  `apply_category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '维修对象分类',
  `apply_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报修的内容',
  `apply_house` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报修商户编号',
  `apply_time` datetime(0) NULL DEFAULT NULL COMMENT '报修时间',
  `apply_img` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '报修图片',
  `appointment_time` datetime(0) NULL DEFAULT NULL COMMENT '预约时间',
  `app_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '受理说明',
  `app_time` datetime(0) NULL DEFAULT NULL COMMENT '受理时间',
  `confirm_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '问题确认备注',
  `repair_user` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '指派维修人员',
  `repair_user_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '维修人员姓名',
  `repair_materials_fee` decimal(10, 2) NULL DEFAULT NULL COMMENT '维修材料费用',
  `repair_service_fee` decimal(10, 2) NULL DEFAULT NULL COMMENT '维修服务费用',
  `repair_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修理备注',
  `owner_score_remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评价备注',
  `owner_score` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '评价分数',
  `repair_state` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  `return_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回访状态',
  `return_result` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回访结果',
  `return_remark` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '回访意见',
  `end_time` datetime(0) NULL DEFAULT NULL COMMENT '工单结束时间',
  `time_consum` bigint(20) NULL DEFAULT NULL COMMENT '总耗时',
  `priority` int(11) NULL DEFAULT NULL COMMENT '优先级',
  `client` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '数据来源',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP(0) COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '维修工单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of oa_repair
-- ----------------------------
INSERT INTO `oa_repair` VALUES (3, NULL, '1749319826774155264', '商铺【JRG-B26-1-101】发起的报修工单', '15222311211', '张三', 'circuit', '没电了', 'JRG-B26-1-101', '2024-01-22 14:35:22', '/profile/upload/2024/01/22/静态表情6_20240122143513A001.jpg', '2024-01-22 00:00:00', '已受理，安排XXX人员上门处理', '2024-01-22 14:36:01', '可以了', '2', '智慧物业', 0.00, 0.00, '已维修完成', '牛皮', '100', 'complete', 'has_visit', '100', '业主评价高', '2024-01-22 14:37:04', 0, NULL, 'web_property_owner', '', 'admin', '2024-01-22 14:35:22', '', '2024-01-22 14:36:00');

-- ----------------------------
-- Table structure for owner_user
-- ----------------------------
DROP TABLE IF EXISTS `owner_user`;
CREATE TABLE `owner_user`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `union_id` varchar(28) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信unionId',
  `open_id` varchar(28) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信openId',
  `token` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '登录标识',
  `company` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '公司名',
  `username` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '真实姓名',
  `identity` varchar(18) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '身份证号',
  `nick_name` varchar(30) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `status` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `rented_count` int(11) NULL DEFAULT 0 COMMENT '在租的数量',
  `own_count` int(11) NULL DEFAULT 0 COMMENT '拥有的数量',
  `is_bind` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '0' COMMENT '0未绑定，1已绑定',
  `remark` varchar(500) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `owner_user_idcard_unique`(`identity`) USING BTREE,
  UNIQUE INDEX `owner_user_phone_unique`(`phone`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '业主信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of owner_user
-- ----------------------------
INSERT INTO `owner_user` VALUES (1, NULL, NULL, NULL, '星空时尚', '李四', '140702198701087057', NULL, '00', '', '13671354740', '0', '', '0', 1, 0, '0', NULL, 'admin', '2022-02-24 08:25:25', 'admin', '2022-06-30 09:49:54');
INSERT INTO `owner_user` VALUES (2, NULL, NULL, NULL, '新东方集团', '新东方业主', '140702198102035623', NULL, '00', '', '13651256985', '0', '', '0', 0, 0, '0', NULL, 'admin', '2022-06-27 19:24:02', 'admin', '2022-06-29 17:54:18');
INSERT INTO `owner_user` VALUES (3, NULL, NULL, NULL, '好丽友代理商', '李东东', '140702196502035623', NULL, '00', '', '13651256236', '0', '', '0', 0, 0, '0', NULL, 'admin', '2022-06-27 19:24:42', 'admin', '2022-06-28 09:14:37');
INSERT INTO `owner_user` VALUES (4, NULL, NULL, NULL, 'xx服务公司（菜鸟驿站）', '张老三', '140702198803062365', NULL, '00', '', '13651258125', '0', '', '0', 0, 0, '0', NULL, 'admin', '2022-06-27 19:28:17', 'admin', '2022-06-28 09:14:12');
INSERT INTO `owner_user` VALUES (5, NULL, NULL, NULL, '雷欧教育', '雷哥', '412311333322221432', 'LEO', '00', '12331232@qq.com', '15902378715', '0', '', '0', 1, 0, '0', '无', '', '2024-01-15 09:16:47', '', '2024-01-18 09:58:58');

-- ----------------------------
-- Table structure for park
-- ----------------------------
DROP TABLE IF EXISTS `park`;
CREATE TABLE `park`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '停车场名字',
  `image` varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '停车场照片',
  `start_business_hours` bigint(20) UNSIGNED NULL DEFAULT 0 COMMENT '开始营业时间',
  `end_business_hours` bigint(20) UNSIGNED NULL DEFAULT 0 COMMENT '结束营业时间',
  `parking_space_number` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '车位数',
  `used_parking_space_number` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '已用车位数',
  `address` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '停车场地址',
  `phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '手机',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '状态(0-正常/1-车位已满/2-暂停营业)',
  `rule_id` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '收费规则',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `start_business_hours`(`start_business_hours`, `end_business_hours`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '停车场表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of park
-- ----------------------------
INSERT INTO `park` VALUES (1, '可欣小区停车场', '/profile/upload/2024/01/22/静态表情6_20240122101541A001.jpg', 0, 0, 320, 4, '双凤大道221号附近', '13525654525', 0, '1', '', NULL, 'admin', '2024-01-22 10:15:47');
INSERT INTO `park` VALUES (2, '万隆小区停车场', '/profile/upload/2023/03/08/1_20230308104958A004.png', 0, 0, 200, 1, '湖北省武汉市蔡甸区三角湖路8号', '13625687458', 0, '3', '', NULL, 'admin', '2023-03-08 10:50:02');
INSERT INTO `park` VALUES (3, '方弟弟停车场', '/profile/upload/2023/03/08/105489535_p0_master1200_20230308104206A002.jpg', 0, 0, 0, 0, '光谷天地12号', '12345632894', 0, '1', '', '2023-03-08 10:43:03', '', NULL);

-- ----------------------------
-- Table structure for park_car
-- ----------------------------
DROP TABLE IF EXISTS `park_car`;
CREATE TABLE `park_car`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `number_plate` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '车牌号',
  `park_id` bigint(20) NOT NULL COMMENT '当前停车场',
  `phone` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `state` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '当前状态（in,out）',
  `type` int(11) NULL DEFAULT NULL COMMENT '入场放行方式(0-未知/1-自动抬杆/2-人工抬杆/3-手机放行，断电断网时)',
  `start_time` datetime(0) NULL DEFAULT NULL,
  `end_time` datetime(0) NULL DEFAULT NULL,
  `remark` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `user` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户姓名',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `number_plate`(`number_plate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '车辆表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of park_car
-- ----------------------------
INSERT INTO `park_car` VALUES (1, '鄂A12345', 1, '12345678900', 'out', 2, '2023-03-09 00:00:00', '2023-03-11 00:00:00', NULL, '', '2023-03-09 23:06:01', '', '2023-03-10 08:56:19', 'lisi');
INSERT INTO `park_car` VALUES (2, '鄂A65432', 3, '12343456436435', 'in', 2, '2023-03-10 00:00:00', NULL, NULL, '', '2023-03-09 23:10:55', '', NULL, 'wangwu');

-- ----------------------------
-- Table structure for park_car_inout_log_record
-- ----------------------------
DROP TABLE IF EXISTS `park_car_inout_log_record`;
CREATE TABLE `park_car_inout_log_record`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `number_plate` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '车牌号',
  `park_id` bigint(20) NOT NULL COMMENT '当前停车场',
  `phone` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `state` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '当前状态（in,out）',
  `type` int(11) NULL DEFAULT NULL COMMENT '入场放行方式(0-未知/1-自动抬杆/2-人工抬杆/3-手机放行，断电断网时)',
  `owner_id` bigint(20) NULL DEFAULT NULL COMMENT '业主Id',
  `owner_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '业主名字',
  `user` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户姓名(外来)',
  `checkpoint_id` bigint(20) NULL DEFAULT NULL COMMENT '匝道id',
  `checkpoint_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '匝道口名字',
  `start_time` datetime(0) NULL DEFAULT NULL,
  `end_time` datetime(0) NULL DEFAULT NULL,
  `remark` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `number_plate`(`number_plate`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '车辆表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of park_car_inout_log_record
-- ----------------------------
INSERT INTO `park_car_inout_log_record` VALUES (1, '鄂A12345', 1, '18732476328', 'out', 2, NULL, NULL, 'wangwu', 1, '东门', '2023-03-08 09:49:12', '2023-03-10 09:49:16', 'XXX', 'admin', '2023-03-10 09:49:29', '', NULL);

-- ----------------------------
-- Table structure for park_charge_record
-- ----------------------------
DROP TABLE IF EXISTS `park_charge_record`;
CREATE TABLE `park_charge_record`  (
  `id` bigint(20) NOT NULL COMMENT 'id',
  `number_plate` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '车牌号',
  `uid` bigint(20) NOT NULL COMMENT '用户id(使用场景:申请临时通行时会标记用户)',
  `park_id` bigint(20) NULL DEFAULT NULL COMMENT '停车场id',
  `in_time` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '进场时间',
  `out_time` bigint(20) UNSIGNED NULL DEFAULT 0 COMMENT '出场时间',
  `in_release_type` tinyint(3) UNSIGNED NULL DEFAULT 1 COMMENT '入场放行方式(0-未知/1-自动抬杆/2-人工抬杆/3-手机放行，断电断网时)',
  `out_release_type` tinyint(3) UNSIGNED NULL DEFAULT 1 COMMENT '出场放行方式(0-未知/1-自动抬杆/2-人工抬杆/3-手机放行，断电断网时)',
  `in_check_point_id` bigint(20) NULL DEFAULT NULL COMMENT '入口id',
  `out_check_point_id` bigint(20) NULL DEFAULT NULL COMMENT '出口id',
  `state` varchar(16) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '当前状态(in 在场内， out已出场)',
  `order_id` bigint(20) NULL DEFAULT NULL COMMENT '支付的订单号',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `park_pay_content` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '付费内容',
  `park_pay_type` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '付费方式',
  `park_pay_fee` decimal(10, 2) NULL DEFAULT NULL COMMENT '付费金额',
  `park_pay_state` int(11) NULL DEFAULT NULL COMMENT '支付状态(0 已支付，1未支付)',
  `park_pay_time` datetime(0) NULL DEFAULT NULL COMMENT '支付成功的时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `number_plate`(`number_plate`) USING BTREE,
  INDEX `car_park_id`(`park_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '车辆出入及收费记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for park_charging_rules
-- ----------------------------
DROP TABLE IF EXISTS `park_charging_rules`;
CREATE TABLE `park_charging_rules`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '规则名',
  `free_min` int(11) NOT NULL COMMENT '免费分钟',
  `first_min` int(11) NOT NULL COMMENT '首段收费时间',
  `first_money` decimal(10, 2) NOT NULL COMMENT '首段收费金额',
  `after_step_min` int(11) NOT NULL COMMENT '超过首段间隔时间',
  `after_step_money` decimal(10, 2) NOT NULL COMMENT '超过首段收费金额',
  `last_min` int(11) NOT NULL COMMENT '尾段开始时间',
  `last_step_min` int(11) NOT NULL COMMENT '尾段间隔时间',
  `last_step_money` decimal(10, 2) NOT NULL COMMENT '尾段间隔收费',
  `max_money` decimal(10, 2) NOT NULL COMMENT '24小时收费上限',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '停车场计费规则表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of park_charging_rules
-- ----------------------------
INSERT INTO `park_charging_rules` VALUES (1, '通用收费规则', 60, 120, 5.00, 60, 1.00, 480, 60, 1.00, 20.00, 'admin', '2022-06-01 11:51:41', 'admin', '2022-06-01 11:51:41');
INSERT INTO `park_charging_rules` VALUES (3, '规则1', 100, 100, 100.00, 50, 200.00, 50, 100, 100.00, 1000.00, '', '2023-03-08 10:32:25', '', NULL);

-- ----------------------------
-- Table structure for park_checkpoint
-- ----------------------------
DROP TABLE IF EXISTS `park_checkpoint`;
CREATE TABLE `park_checkpoint`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '(关卡/出入口)名称',
  `car_park_id` bigint(20) NOT NULL COMMENT '停车场id',
  `position_describe` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT '' COMMENT '位置描述',
  `floor` tinyint(4) NOT NULL COMMENT '所在楼层',
  `mode` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '模式(0-完全无人值守/1-半自动/2-完全人工值守)',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '卡点状态(0-正常/1-关闭通行)',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `car_park_id`(`car_park_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '道闸表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of park_checkpoint
-- ----------------------------
INSERT INTO `park_checkpoint` VALUES (1, '西B出口', 1, 'eee', 0, 0, 0, '', NULL, 'admin', '2023-03-08 14:33:49');
INSERT INTO `park_checkpoint` VALUES (2, '南一入口', 1, '', 1, 0, 0, '', NULL, '', NULL);
INSERT INTO `park_checkpoint` VALUES (3, '二号门入口', 2, '江汉大学大门入口', 0, 0, 0, '', NULL, '', NULL);
INSERT INTO `park_checkpoint` VALUES (4, '一号出口', 2, '', 0, 0, 0, '', NULL, 'admin', '2022-06-11 10:35:56');

-- ----------------------------
-- Table structure for park_device
-- ----------------------------
DROP TABLE IF EXISTS `park_device`;
CREATE TABLE `park_device`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '设备名',
  `car_park_id` bigint(20) NOT NULL COMMENT '停车场id',
  `bar_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '设备条形码',
  `brand` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '品牌',
  `model` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '型号',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '0-已下线/1-正常/2-故障维护',
  `last_online_time` bigint(20) UNSIGNED NULL DEFAULT NULL COMMENT '最近上线时间',
  `link_mode` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '连接模式',
  `type` tinyint(3) UNSIGNED NOT NULL COMMENT '1-匝道/2-相机',
  `checkpoint_id` bigint(20) NOT NULL COMMENT '关卡(出入口)id',
  `direction` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '方向',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `car_park_id`(`car_park_id`) USING BTREE,
  INDEX `bar_code`(`bar_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '停车场设备表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of park_device
-- ----------------------------
INSERT INTO `park_device` VALUES (1, '天天停车场设备', 3, '123456789', '天天牌', 'X1111', 1, NULL, 'MQ', 1, 2, 'out', '', '2023-03-08 16:47:04', '', '2023-03-08 16:47:11');
INSERT INTO `park_device` VALUES (2, 'www', 1, '111', '11', '11', 1, NULL, 'MQ', 2, 1, 'out', '', '2023-03-08 17:21:38', '', NULL);

-- ----------------------------
-- Table structure for pay_contract
-- ----------------------------
DROP TABLE IF EXISTS `pay_contract`;
CREATE TABLE `pay_contract`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `code` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '合同编号HT202303091212125612',
  `house_id` bigint(20) NULL DEFAULT NULL COMMENT '商铺ID',
  `house_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '商铺完整编号',
  `owner_id` bigint(20) NULL DEFAULT NULL COMMENT '业主id',
  `owner_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '业主姓名',
  `owner_company` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '业主公司名',
  `contract_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '合同类型(sale/rented)',
  `rent_fee` decimal(11, 2) NULL DEFAULT NULL COMMENT '租金|销售额',
  `begin_date` datetime(0) NULL DEFAULT NULL COMMENT '开始使用时间',
  `period` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '合约有效时间',
  `end_date` datetime(0) NULL DEFAULT NULL COMMENT '结束使用时间',
  `user_trade` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '从事的行业',
  `user_trade_detail` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '行业的详细描述',
  `state` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '标志（1正常 2,撤销,3代表结束）',
  `create_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建用户',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改用户',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '出租出售合同' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_contract
-- ----------------------------
INSERT INTO `pay_contract` VALUES (3, 'TH-1747800716361797632', 2, 'JRG-B26-1-102', 5, '雷哥', '雷欧教育', 'rented', 45000.00, '2024-01-01 00:00:00', '36', '2027-01-01 00:00:00', 'IT', 'IT', '1', 'admin', '2024-01-18 09:58:58', 'admin', '2024-01-18 09:58:58');

-- ----------------------------
-- Table structure for pay_contract_fee
-- ----------------------------
DROP TABLE IF EXISTS `pay_contract_fee`;
CREATE TABLE `pay_contract_fee`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `fee_item_id` bigint(20) NOT NULL COMMENT '收费项id',
  `contract_id` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '合同ID',
  `begin_date` date NOT NULL COMMENT '计费开始时间',
  `end_date` date NULL DEFAULT NULL COMMENT '收费结束时间',
  `next_bill_date` date NOT NULL COMMENT '下次计费时间',
  `times` int(11) NOT NULL DEFAULT 0 COMMENT '费用的征收次数',
  `create_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建用户',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改用户',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 20 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '合同收费项目' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_contract_fee
-- ----------------------------
INSERT INTO `pay_contract_fee` VALUES (13, 1, '3', '2024-01-01', '2027-01-01', '2024-04-01', 1, 'admin', '2024-01-18 09:58:58', 'admin', '2024-01-18 09:58:58');
INSERT INTO `pay_contract_fee` VALUES (14, 2, '3', '2024-01-01', '2027-01-01', '2024-02-01', 1, 'admin', '2024-01-18 09:58:58', 'admin', '2024-01-18 09:58:58');
INSERT INTO `pay_contract_fee` VALUES (15, 3, '3', '2024-01-01', '2027-01-01', '2025-01-01', 1, 'admin', '2024-01-18 09:58:58', 'admin', '2024-01-18 09:58:58');
INSERT INTO `pay_contract_fee` VALUES (16, 4, '3', '2024-01-01', '2027-01-01', '2024-02-01', 1, 'admin', '2024-01-18 09:58:58', 'admin', '2024-01-18 09:58:58');
INSERT INTO `pay_contract_fee` VALUES (17, 5, '3', '2024-01-01', '2027-01-01', '2024-04-01', 1, 'admin', '2024-01-18 09:58:58', 'admin', '2024-01-18 09:58:58');
INSERT INTO `pay_contract_fee` VALUES (18, 6, '3', '2024-01-01', '2027-01-01', '2024-02-01', 1, 'admin', '2024-01-18 09:58:58', 'admin', '2024-01-18 09:58:58');
INSERT INTO `pay_contract_fee` VALUES (19, 7, '3', '2024-01-01', '2027-01-01', '2024-04-01', 1, 'admin', '2024-01-18 09:58:58', 'admin', '2024-01-18 09:58:58');

-- ----------------------------
-- Table structure for pay_deposit
-- ----------------------------
DROP TABLE IF EXISTS `pay_deposit`;
CREATE TABLE `pay_deposit`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `resource_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '资源名',
  `resource_id` bigint(20) NULL DEFAULT NULL COMMENT '资源id',
  `block` bigint(20) NULL DEFAULT NULL COMMENT '商圈',
  `fee_item_id` bigint(20) NULL DEFAULT NULL COMMENT '收费项目ID',
  `fee_item_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收费项名',
  `fee_user` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户姓名',
  `amt` decimal(10, 2) NULL DEFAULT NULL COMMENT '金额',
  `pay_type` char(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '付款方式 字典表',
  `refund_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '退费方式',
  `operate_user` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收款人',
  `operate_time` datetime(0) NULL DEFAULT NULL COMMENT '收款时间',
  `refund_user` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '退款人',
  `refund_time` datetime(0) NULL DEFAULT NULL COMMENT '退款时间',
  `remark` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `pay_no` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '支付单号',
  `refund_no` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '退款单号',
  `state` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT 'payed' COMMENT '状态',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建用户',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '押金表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_deposit
-- ----------------------------
INSERT INTO `pay_deposit` VALUES (1, 'JRG-B26-1-101', 1, 1, 8, '装修保证金', '李明', 1000.00, 'cash', 'cash', 'admin', '2023-03-23 00:00:00', 'admin', '2023-03-23 23:23:47', '11', '', '', '5', '2023-03-23 23:14:04', NULL, '2023-03-23 23:23:47', NULL);
INSERT INTO `pay_deposit` VALUES (2, NULL, NULL, NULL, 8, '装修保证金', '李四', 2000.00, 'aliPay', 'aliPay', 'admin', '2023-03-23 00:00:00', 'admin', '2023-03-23 23:24:14', '1111', '', '', '5', '2023-03-23 23:14:45', NULL, '2023-03-23 23:24:14', NULL);
INSERT INTO `pay_deposit` VALUES (3, 'JRG-B26-1-101', 1, 1, 8, '装修保证金', '张三', 3000.00, 'cash', 'cash', 'admin', '2024-01-15 11:34:43', 'admin', '2024-01-15 11:38:42', '已退款', '', 'DEPOSIT-REFUND1705289921781', '5', '2024-01-15 11:28:26', 'admin', '2024-01-15 11:38:42', 'admin');
INSERT INTO `pay_deposit` VALUES (4, 'JRG-B26-1-101', 1, 1, 13, '履约保证金', '李四', 2000.00, 'cash', 'cash', 'admin', '2024-01-15 15:11:34', 'admin', '2024-01-15 15:11:39', '无', 'DEPOSIT-1746792171625480192', 'DEPOSIT-REFUND-1746792242060427264', '5', '2024-01-15 15:11:22', 'admin', '2024-01-15 15:11:39', 'admin');

-- ----------------------------
-- Table structure for pay_fee_item
-- ----------------------------
DROP TABLE IF EXISTS `pay_fee_item`;
CREATE TABLE `pay_fee_item`  (
  `id` bigint(50) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收费项分类字典表',
  `name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收费项目名',
  `price` decimal(10, 4) NULL DEFAULT NULL COMMENT '单价',
  `num_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '数量',
  `period` int(2) NULL DEFAULT NULL COMMENT '费用周期(月为单位)字典表',
  `formula` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '费用计算公式字典表',
  `formula_expression` varchar(1000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '自定义',
  `late_fee_enable` char(1) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '是否产生滞纳金',
  `late_fee_days` int(11) NULL DEFAULT NULL COMMENT '滞纳金延迟多久收',
  `late_fee_rate` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '滞纳金比例',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建用户',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收费项' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_fee_item
-- ----------------------------
INSERT INTO `pay_fee_item` VALUES (1, 'house', '空调使用费', 800.0000, 'flat', 3, 'base', '', 'Y', 60, '6', '2021-11-05 16:37:53', NULL, '2023-03-10 15:52:21', NULL);
INSERT INTO `pay_fee_item` VALUES (2, 'house', '公共区域水费', 100.0000, 'flat', 1, 'base', '', 'N', 0, '0', '2021-11-05 16:27:17', NULL, '2023-03-10 15:53:39', NULL);
INSERT INTO `pay_fee_item` VALUES (3, 'house', '取暖费', 35.0000, 'use_area', 12, 'base', '', 'N', 0, '0', '2021-11-05 16:43:41', NULL, '2023-03-11 08:50:18', NULL);
INSERT INTO `pay_fee_item` VALUES (4, 'house', '维修服务费', 200.0000, 'flat', 1, 'base', '', 'N', 0, '0', '2021-11-05 16:59:17', NULL, '2023-03-10 15:52:52', NULL);
INSERT INTO `pay_fee_item` VALUES (5, 'house', '物业费', 20.0000, 'building_area', 3, 'base', NULL, 'N', NULL, NULL, '2023-03-10 15:51:07', NULL, NULL, NULL);
INSERT INTO `pay_fee_item` VALUES (6, 'house', '公共区域电费', 200.0000, 'flat', 1, 'base', '', 'N', 0, '0', '2021-11-05 16:31:16', NULL, '2023-03-10 15:53:47', NULL);
INSERT INTO `pay_fee_item` VALUES (7, 'house', '房屋租金', 0.0000, 'rent_fee', 3, 'base', NULL, 'N', NULL, NULL, '2023-03-11 08:49:14', NULL, '2023-03-11 08:50:41', NULL);
INSERT INTO `pay_fee_item` VALUES (8, 'deposit', '装修保证金', 10000.0000, 'flat', NULL, NULL, NULL, NULL, NULL, NULL, '2023-03-06 11:52:33', NULL, '2023-03-06 14:12:21', NULL);
INSERT INTO `pay_fee_item` VALUES (9, 'temp', '装修垃圾清运费', 0.0000, 'flat', NULL, NULL, NULL, NULL, NULL, NULL, '2023-03-06 14:11:17', NULL, NULL, NULL);
INSERT INTO `pay_fee_item` VALUES (10, 'temp', '装修违章罚款', 0.0000, 'flat', NULL, NULL, NULL, NULL, NULL, NULL, '2023-03-06 14:11:29', NULL, NULL, NULL);
INSERT INTO `pay_fee_item` VALUES (11, 'temp', '物业违章罚款', 0.0000, 'flat', NULL, NULL, NULL, NULL, NULL, NULL, '2023-03-06 14:11:42', NULL, NULL, NULL);
INSERT INTO `pay_fee_item` VALUES (12, 'temp', '场地占用费', 0.0000, 'flat', NULL, NULL, NULL, NULL, NULL, NULL, '2023-03-06 14:12:04', NULL, NULL, NULL);
INSERT INTO `pay_fee_item` VALUES (13, 'deposit', '履约保证金', 10000.0000, 'flat', NULL, NULL, NULL, NULL, NULL, NULL, '2023-03-06 14:12:56', NULL, NULL, NULL);

-- ----------------------------
-- Table structure for pay_fee_setting
-- ----------------------------
DROP TABLE IF EXISTS `pay_fee_setting`;
CREATE TABLE `pay_fee_setting`  (
  `fee_item_id` bigint(20) NOT NULL COMMENT '收费项ID',
  `type` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '出租还是出售默认项(rented/sale)',
  PRIMARY KEY (`fee_item_id`, `type`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '默认收费项' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_fee_setting
-- ----------------------------
INSERT INTO `pay_fee_setting` VALUES (1, 'rented');
INSERT INTO `pay_fee_setting` VALUES (2, 'rented');
INSERT INTO `pay_fee_setting` VALUES (2, 'sale');
INSERT INTO `pay_fee_setting` VALUES (4, 'sale');
INSERT INTO `pay_fee_setting` VALUES (5, 'sale');

-- ----------------------------
-- Table structure for pay_order
-- ----------------------------
DROP TABLE IF EXISTS `pay_order`;
CREATE TABLE `pay_order`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `order_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单号',
  `item_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收费项目名',
  `begin_time` datetime(0) NULL DEFAULT NULL COMMENT '起收时间',
  `end_time` datetime(0) NULL DEFAULT NULL COMMENT '到期时间',
  `pay_time` datetime(0) NULL DEFAULT NULL COMMENT '支付时间',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '单价',
  `num` int(11) NULL DEFAULT NULL COMMENT '数量',
  `amt` decimal(10, 2) NULL DEFAULT NULL COMMENT '总金额',
  `pay_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付类型',
  `pay_state` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'nopay' COMMENT '支付状态',
  `house_id` bigint(20) NULL DEFAULT NULL COMMENT '商铺ID',
  `contract_id` bigint(20) NULL DEFAULT NULL COMMENT '合同编号',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '创建人',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_order
-- ----------------------------
INSERT INTO `pay_order` VALUES (1, '1747875383839768576', '空调使用费', '2024-01-01 00:00:00', '2024-04-01 00:00:00', '2024-01-20 10:45:57', 800.00, 3, 2400.00, 'aliPay', '2', 2, 3, '2024-01-18 14:55:40', 'admin', '2024-01-18 14:55:40', 'admin');
INSERT INTO `pay_order` VALUES (2, '1747875669786443776', '公共区域水费', '2024-01-01 00:00:00', '2024-02-01 00:00:00', '2024-01-20 10:45:57', 100.00, 1, 100.00, 'aliPay', '2', 2, 3, '2024-01-18 14:56:48', 'admin', '2024-01-18 14:56:48', 'admin');
INSERT INTO `pay_order` VALUES (3, '1747875669807415296', '取暖费', '2024-01-01 00:00:00', '2025-01-01 00:00:00', '2024-01-20 10:45:57', 35.00, 12, 75600.00, 'aliPay', '2', 2, 3, '2024-01-18 14:56:48', 'admin', '2024-01-18 14:56:48', 'admin');
INSERT INTO `pay_order` VALUES (4, '1747875669824192512', '维修服务费', '2024-01-01 00:00:00', '2024-02-01 00:00:00', '2024-01-20 10:45:57', 200.00, 1, 200.00, 'aliPay', '2', 2, 3, '2024-01-18 14:56:48', 'admin', '2024-01-18 14:56:48', 'admin');
INSERT INTO `pay_order` VALUES (5, '1747875669840969728', '物业费', '2024-01-01 00:00:00', '2024-04-01 00:00:00', '2024-01-20 10:45:57', 20.00, 3, 12000.00, 'aliPay', '2', 2, 3, '2024-01-18 14:56:48', 'admin', '2024-01-18 14:56:48', 'admin');
INSERT INTO `pay_order` VALUES (6, '1747875669849358336', '公共区域电费', '2024-01-01 00:00:00', '2024-02-01 00:00:00', '2024-01-20 10:45:57', 200.00, 1, 200.00, 'aliPay', '2', 2, 3, '2024-01-18 14:56:48', 'admin', '2024-01-18 14:56:48', 'admin');
INSERT INTO `pay_order` VALUES (7, '1747875669866135552', '房屋租金', '2024-01-01 00:00:00', '2024-04-01 00:00:00', '2024-01-20 10:45:57', 45000.00, 3, 135000.00, 'aliPay', '2', 2, 3, '2024-01-18 14:56:48', 'admin', '2024-01-18 14:56:48', 'admin');

-- ----------------------------
-- Table structure for pay_prestore
-- ----------------------------
DROP TABLE IF EXISTS `pay_prestore`;
CREATE TABLE `pay_prestore`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `fee_user_id` bigint(20) NULL DEFAULT NULL COMMENT '客户ID',
  `fee_user_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户姓名',
  `amt` decimal(10, 2) NULL DEFAULT NULL COMMENT '发生金额',
  `pay_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '付款方式',
  `type` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型pay,refund',
  `state` char(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '订单状态',
  `remark` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `order_no` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '支付单号',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建用户',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 78 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '预存表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_prestore
-- ----------------------------
INSERT INTO `pay_prestore` VALUES (77, 5, '雷哥', 200.00, 'cash', 'withhold', '2', NULL, 'YC-1748164589765988352', '2024-01-19 10:04:52', 'admin', NULL, NULL);

-- ----------------------------
-- Table structure for pay_prestore_account
-- ----------------------------
DROP TABLE IF EXISTS `pay_prestore_account`;
CREATE TABLE `pay_prestore_account`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `fee_user_id` bigint(20) NULL DEFAULT NULL COMMENT '业主ID',
  `fee_user_name` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '业主名称',
  `amt` decimal(10, 2) NULL DEFAULT NULL COMMENT '总金额',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建用户',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 22 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '预存款余额账户' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_prestore_account
-- ----------------------------
INSERT INTO `pay_prestore_account` VALUES (19, 1, '李四', 1000.00, '2024-01-15 16:59:54', 'admin', '2024-01-15 17:00:56', 'admin');
INSERT INTO `pay_prestore_account` VALUES (20, 5, '雷哥', 9800.00, '2024-01-16 09:19:11', 'admin', '2024-01-16 10:34:43', 'admin');
INSERT INTO `pay_prestore_account` VALUES (21, 2, '新东方业主', 0.00, '2024-01-16 09:23:24', 'admin', NULL, NULL);

-- ----------------------------
-- Table structure for pay_temp
-- ----------------------------
DROP TABLE IF EXISTS `pay_temp`;
CREATE TABLE `pay_temp`  (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `resource_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '资源名',
  `resource_id` bigint(20) NULL DEFAULT NULL COMMENT '资源id',
  `block` bigint(20) NULL DEFAULT NULL COMMENT '商铺区域',
  `fee_item_id` bigint(20) NULL DEFAULT NULL COMMENT '收费项目ID',
  `fee_item_name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收费项名',
  `fee_user` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '客户姓名',
  `amt` decimal(10, 2) NULL DEFAULT NULL COMMENT '金额',
  `pay_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '付款方式',
  `refund_type` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '退费方式',
  `operate_user` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '收款人',
  `operate_time` datetime(0) NULL DEFAULT NULL COMMENT '收款时间',
  `refund_user` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '退款人',
  `refund_time` date NULL DEFAULT NULL COMMENT '退款时间',
  `remark` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '备注',
  `pay_no` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '支付单号',
  `refund_no` varchar(200) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '退款单号',
  `state` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '状态',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `create_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '创建用户',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '修改时间',
  `update_by` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '修改用户',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '临时收费表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_temp
-- ----------------------------
INSERT INTO `pay_temp` VALUES (1, 'JRG-B26-1-101', 1, 1, 9, '装修垃圾清运费', '小明', 12000.00, 'cash', 'cash', 'admin', '2023-03-23 00:00:00', 'admin', '2023-03-23', NULL, '', '', '5', '2023-03-23 23:42:11', 'admin', '2023-03-23 23:43:28', NULL);
INSERT INTO `pay_temp` VALUES (2, 'JRG-B26-1-101', 1, 1, 9, '装修垃圾清运费', '张三', 1000.00, 'cash', 'cash', 'admin', '2024-01-15 16:15:52', 'admin', '2024-01-15', 'FQ', 'DEPOSIT-1746808367808704512', 'LS-REFUND-1746808558125248512', '5', '2024-01-15 16:15:44', 'admin', '2024-01-15 16:16:29', 'admin');

-- ----------------------------
-- Table structure for pay_trade_order
-- ----------------------------
DROP TABLE IF EXISTS `pay_trade_order`;
CREATE TABLE `pay_trade_order`  (
  `id` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '支付订单号',
  `owner_id` bigint(11) NULL DEFAULT NULL COMMENT '业主ID',
  `owner_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '业主姓名',
  `app_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '应用ID',
  `pay_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '支付方式代码fee_method_options',
  `total_amount` decimal(15, 2) NULL DEFAULT NULL COMMENT '订单总额',
  `receivable_amount` decimal(15, 2) NULL DEFAULT NULL COMMENT '实际支付金额',
  `yes_no` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '是否代扣(Y/N)',
  `withhold_amount` decimal(15, 2) NULL DEFAULT NULL COMMENT '代扣金额',
  `state` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '支付状态: 0-订单生成, 1-支付中, 2-支付成功, 3-支付失败, 4-已撤销, 5-已退款, 6-订单关闭',
  `subject` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品标题',
  `body` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '商品描述信息',
  `open_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '渠道用户标识,如微信openId,支付宝账号',
  `trade_no` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '第三第支付的订单ID',
  `err_code` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '渠道支付错误码',
  `err_msg` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '渠道支付错误描述',
  `success_time` datetime(0) NULL DEFAULT NULL COMMENT '订单支付成功时间',
  `create_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '支付订单表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_trade_order
-- ----------------------------
INSERT INTO `pay_trade_order` VALUES ('OD-1748164449139363840', 5, '雷哥', NULL, 'cash', 2500.00, 2500.00, 'N', 0.00, '2', '商铺[JRG-B26-1-102]的[空调使用费][公共区域水费]缴费订单', '|空调使用费||公共区域水费|', NULL, NULL, NULL, NULL, '2024-01-19 10:04:19', 'admin', '2024-01-19 10:04:19', '', NULL);
INSERT INTO `pay_trade_order` VALUES ('OD-1748164589694685184', 5, '雷哥', NULL, 'cash', 200.00, 0.00, 'Y', 200.00, '2', '商铺[JRG-B26-1-102]的[维修服务费]缴费订单', '|维修服务费|', NULL, NULL, NULL, NULL, '2024-01-19 10:04:52', 'admin', '2024-01-19 10:04:52', '', NULL);
INSERT INTO `pay_trade_order` VALUES ('OD-1748189294505971712', 5, '雷哥', NULL, 'aliPay', 12200.00, 12200.00, 'N', 0.00, '2', '商铺[JRG-B26-1-102]的[物业费][公共区域电费]缴费订单', '|物业费||公共区域电费|', NULL, '2024012022001482990501949454', NULL, NULL, '2024-01-20 10:45:57', 'admin', '2024-01-19 11:43:02', '', NULL);

-- ----------------------------
-- Table structure for pay_trade_order_item
-- ----------------------------
DROP TABLE IF EXISTS `pay_trade_order_item`;
CREATE TABLE `pay_trade_order_item`  (
  `order_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'pay_order里面的order_id',
  `trade_id` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '订单表的ID',
  `item_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '收费项目名',
  `price` decimal(10, 2) NULL DEFAULT NULL COMMENT '单价',
  `num` int(11) NULL DEFAULT NULL COMMENT '数量',
  `amt` decimal(10, 2) NULL DEFAULT NULL COMMENT '总金额',
  PRIMARY KEY (`order_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '支付订单详情表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of pay_trade_order_item
-- ----------------------------
INSERT INTO `pay_trade_order_item` VALUES ('1747875383839768576', 'OD-1748164449139363840', '空调使用费', 800.00, 3, 2400.00);
INSERT INTO `pay_trade_order_item` VALUES ('1747875669786443776', 'OD-1748164449139363840', '公共区域水费', 100.00, 1, 100.00);
INSERT INTO `pay_trade_order_item` VALUES ('1747875669824192512', 'OD-1748164589694685184', '维修服务费', 200.00, 1, 200.00);
INSERT INTO `pay_trade_order_item` VALUES ('1747875669840969728', 'OD-1748189294505971712', '物业费', 20.00, 3, 12000.00);
INSERT INTO `pay_trade_order_item` VALUES ('1747875669849358336', 'OD-1748189294505971712', '公共区域电费', 200.00, 1, 200.00);

-- ----------------------------
-- Table structure for qrtz_blob_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_blob_triggers`;
CREATE TABLE `qrtz_blob_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `blob_data` blob NULL COMMENT '存放持久化Trigger对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_blob_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Blob类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_calendars
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_calendars`;
CREATE TABLE `qrtz_calendars`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '日历名称',
  `calendar` blob NOT NULL COMMENT '存放持久化calendar对象',
  PRIMARY KEY (`sched_name`, `calendar_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '日历信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_cron_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_cron_triggers`;
CREATE TABLE `qrtz_cron_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `cron_expression` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'cron表达式',
  `time_zone_id` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '时区',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_cron_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = 'Cron类型的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_fired_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_fired_triggers`;
CREATE TABLE `qrtz_fired_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `entry_id` varchar(95) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例id',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度器实例名',
  `fired_time` bigint(13) NOT NULL COMMENT '触发的时间',
  `sched_time` bigint(13) NOT NULL COMMENT '定时器制定的时间',
  `priority` int(11) NOT NULL COMMENT '优先级',
  `state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '任务组名',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否并发',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '是否接受恢复执行',
  PRIMARY KEY (`sched_name`, `entry_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '已触发的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_job_details
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_job_details`;
CREATE TABLE `qrtz_job_details`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `job_class_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '执行任务类名称',
  `is_durable` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否持久化',
  `is_nonconcurrent` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否并发',
  `is_update_data` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否更新数据',
  `requests_recovery` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '是否接受恢复执行',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '任务详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_locks
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_locks`;
CREATE TABLE `qrtz_locks`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `lock_name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '悲观锁名称',
  PRIMARY KEY (`sched_name`, `lock_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '存储的悲观锁信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_paused_trigger_grps
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_paused_trigger_grps`;
CREATE TABLE `qrtz_paused_trigger_grps`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  PRIMARY KEY (`sched_name`, `trigger_group`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '暂停的触发器表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_scheduler_state
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_scheduler_state`;
CREATE TABLE `qrtz_scheduler_state`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `instance_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '实例名称',
  `last_checkin_time` bigint(13) NOT NULL COMMENT '上次检查时间',
  `checkin_interval` bigint(13) NOT NULL COMMENT '检查间隔时间',
  PRIMARY KEY (`sched_name`, `instance_name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '调度器状态表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_simple_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simple_triggers`;
CREATE TABLE `qrtz_simple_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `repeat_count` bigint(7) NOT NULL COMMENT '重复的次数统计',
  `repeat_interval` bigint(12) NOT NULL COMMENT '重复的间隔时间',
  `times_triggered` bigint(10) NOT NULL COMMENT '已经触发的次数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simple_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '简单触发器的信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_simprop_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_simprop_triggers`;
CREATE TABLE `qrtz_simprop_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_name的外键',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_triggers表trigger_group的外键',
  `str_prop_1` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第一个参数',
  `str_prop_2` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第二个参数',
  `str_prop_3` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'String类型的trigger的第三个参数',
  `int_prop_1` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第一个参数',
  `int_prop_2` int(11) NULL DEFAULT NULL COMMENT 'int类型的trigger的第二个参数',
  `long_prop_1` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第一个参数',
  `long_prop_2` bigint(20) NULL DEFAULT NULL COMMENT 'long类型的trigger的第二个参数',
  `dec_prop_1` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第一个参数',
  `dec_prop_2` decimal(13, 4) NULL DEFAULT NULL COMMENT 'decimal类型的trigger的第二个参数',
  `bool_prop_1` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第一个参数',
  `bool_prop_2` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT 'Boolean类型的trigger的第二个参数',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  CONSTRAINT `qrtz_simprop_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `trigger_name`, `trigger_group`) REFERENCES `qrtz_triggers` (`sched_name`, `trigger_name`, `trigger_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '同步机制的行锁表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for qrtz_triggers
-- ----------------------------
DROP TABLE IF EXISTS `qrtz_triggers`;
CREATE TABLE `qrtz_triggers`  (
  `sched_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调度名称',
  `trigger_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的名字',
  `trigger_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器所属组的名字',
  `job_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_name的外键',
  `job_group` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'qrtz_job_details表job_group的外键',
  `description` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '相关介绍',
  `next_fire_time` bigint(13) NULL DEFAULT NULL COMMENT '上一次触发时间（毫秒）',
  `prev_fire_time` bigint(13) NULL DEFAULT NULL COMMENT '下一次触发时间（默认为-1表示不触发）',
  `priority` int(11) NULL DEFAULT NULL COMMENT '优先级',
  `trigger_state` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器状态',
  `trigger_type` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '触发器的类型',
  `start_time` bigint(13) NOT NULL COMMENT '开始时间',
  `end_time` bigint(13) NULL DEFAULT NULL COMMENT '结束时间',
  `calendar_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日程表名称',
  `misfire_instr` smallint(2) NULL DEFAULT NULL COMMENT '补偿执行的策略',
  `job_data` blob NULL COMMENT '存放持久化job对象',
  PRIMARY KEY (`sched_name`, `trigger_name`, `trigger_group`) USING BTREE,
  INDEX `sched_name`(`sched_name`, `job_name`, `job_group`) USING BTREE,
  CONSTRAINT `qrtz_triggers_ibfk_1` FOREIGN KEY (`sched_name`, `job_name`, `job_group`) REFERENCES `qrtz_job_details` (`sched_name`, `job_name`, `job_group`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '触发器详细信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int(5) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2024-01-12 15:07:23', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2024-01-12 15:07:23', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2024-01-12 15:07:23', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2024-01-12 15:07:23', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2024-01-12 15:07:23', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2024-01-12 15:07:23', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '前缀-押金收费订单ID', 'pay.deposit.prefix.yj', 'DEPOSIT-', 'Y', 'admin', '2024-01-15 15:07:39', '', NULL, '前缀-押金收费订单ID');
INSERT INTO `sys_config` VALUES (8, '前缀-押金退费订单ID', 'refund.deposit.prefix.yj', 'DEPOSIT-REFUND-', 'Y', 'admin', '2024-01-15 15:08:12', 'admin', '2024-01-15 15:08:19', NULL);
INSERT INTO `sys_config` VALUES (9, '前缀-临时收费订单ID', 'pay.temp.prefix.ls', 'LS-PAY-', 'Y', 'admin', '2024-01-15 16:05:36', '', NULL, NULL);
INSERT INTO `sys_config` VALUES (10, '前缀-临时退费订单ID', 'refund.temp.prefix.ls', 'LS-REFUND-', 'Y', 'admin', '2024-01-15 16:05:53', 'admin', '2024-01-15 16:05:59', NULL);
INSERT INTO `sys_config` VALUES (11, '前缀-费用预存添加ID', 'pay.store.prefix.yc', 'YC-', 'Y', 'admin', '2024-01-15 16:43:51', '', NULL, NULL);
INSERT INTO `sys_config` VALUES (12, '前缀-费用预存退费ID', 'refund.store.prefix.tf', 'TF-', 'Y', 'admin', '2024-01-15 16:44:07', '', NULL, NULL);
INSERT INTO `sys_config` VALUES (13, '前缀-合同ID', 'pay.contract.prefix.ht', 'TH-', 'Y', 'admin', '2024-01-16 16:44:37', '', NULL, '前缀-合同ID');
INSERT INTO `sys_config` VALUES (14, '前缀-支付订单ID', 'pay.trade.prefix.trade', 'OD-', 'Y', 'admin', '2024-01-19 09:21:03', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 110 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '智慧物业科技', 0, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '智慧物业', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int(4) NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 125 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (30, 1, '空置', 'empty', 'asset_house_state', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', '空置');
INSERT INTO `sys_dict_data` VALUES (31, 2, '已出租', 'rented', 'asset_house_state', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', '已出租');
INSERT INTO `sys_dict_data` VALUES (32, 3, '已出售', 'sale', 'asset_house_state', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', '已出售');
INSERT INTO `sys_dict_data` VALUES (33, 1, '常规收费项', 'house', 'fee_type_options', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', '常规收费项');
INSERT INTO `sys_dict_data` VALUES (34, 2, '临时收费项', 'temp', 'fee_type_options', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (35, 3, '押金类收费项', 'deposit', 'fee_type_options', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (36, 1, '单价*数量', 'base', 'fee_formula_options', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (37, 2, '自定义', 'expression', 'fee_formula_options', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (38, 1, '按户数收费', 'flat', 'fee_num_type_optionis', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (39, 2, '按人口数收费', 'people', 'fee_num_type_optionis', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (40, 3, '按楼层收费', 'floor', 'fee_num_type_optionis', NULL, 'info', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', 'floor');
INSERT INTO `sys_dict_data` VALUES (41, 4, '按占地面积收费', 'building_area', 'fee_num_type_optionis', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (42, 5, '按使用面积收费', 'use_area', 'fee_num_type_optionis', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', 'use_area');
INSERT INTO `sys_dict_data` VALUES (43, 6, '按走表数量', 'meter', 'fee_num_type_optionis', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', 'meter');
INSERT INTO `sys_dict_data` VALUES (44, 7, '按租金收费', 'rent_fee', 'fee_num_type_optionis', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (45, 1, '不适用', 'N', 'fee_late_enable_options', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (46, 2, '适用', 'Y', 'fee_late_enable_options', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (47, 1, '1个月', '1', 'fee_period_options', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (48, 2, '3个月', '3', 'fee_period_options', NULL, 'info', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (49, 3, '6个月', '6', 'fee_period_options', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (50, 4, '12个月', '12', 'fee_period_options', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', '12个月');
INSERT INTO `sys_dict_data` VALUES (51, 1, '现金', 'cash', 'fee_method_options', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (52, 2, '微信支付', 'weixi', 'fee_method_options', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (53, 3, '支付宝', 'aliPay', 'fee_method_options', NULL, 'info', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', 'aliPay');
INSERT INTO `sys_dict_data` VALUES (54, 4, '刷卡', 'cardPay', 'fee_method_options', NULL, 'info', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', 'cardPay');
INSERT INTO `sys_dict_data` VALUES (55, 5, '转账', 'transferPay', 'fee_method_options', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', 'transferPay');
INSERT INTO `sys_dict_data` VALUES (56, 6, '小程序微信支付', 'miniapp_weixin', 'fee_method_options', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', '小程序微信支付');
INSERT INTO `sys_dict_data` VALUES (57, 0, '订单生成', '0', 'pay_order_state', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (58, 1, '支付中', '1', 'pay_order_state', NULL, 'info', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (59, 2, '支付成功', '2', 'pay_order_state', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (60, 3, '支付失败', '3', 'pay_order_state', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (61, 4, '已撤销', '4', 'pay_order_state', NULL, 'info', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (62, 5, '已退款', '5', 'pay_order_state', NULL, 'info', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (63, 6, '订单关闭', '6', 'pay_order_state', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (64, 1, '预存', 'pay', 'fee_prestore_type_options', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (65, 2, '退回', 'refund', 'fee_prestore_type_options', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (66, 1, '正常', '1', 'pay_contract_state', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (67, 2, '撤销', '2', 'pay_contract_state', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (68, 3, '结束', '3', 'pay_contract_state', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (69, 1, '出租', 'rented', 'pay_contract_type', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (70, 2, '出售', 'sale', 'pay_contract_type', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (71, 3, '代扣', 'withhold', 'fee_prestore_type_options', NULL, 'danger', 'N', '0', 'admin', '2024-01-19 09:22:13', '', NULL, '代扣');
INSERT INTO `sys_dict_data` VALUES (72, 1, '正常', '0', 'park_state', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (73, 2, '车位已满', '1', 'park_state', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (74, 3, '暂停营业', '2', 'park_state', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (75, 1, '正常', '0', 'park_point_status', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (76, 2, '关闭通行', '1', 'park_point_status', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (77, 1, '完全无人值守', '0', 'park_check_point_mode', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (78, 2, '半自动', '1', 'park_check_point_mode', NULL, 'info', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (79, 3, '完全人工值守', '2', 'park_check_point_mode', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (80, 1, '已下线', '0', 'device_status', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', '0-已下线');
INSERT INTO `sys_dict_data` VALUES (81, 2, '正常', '1', 'device_status', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', '1-正常');
INSERT INTO `sys_dict_data` VALUES (82, 3, '故障维护', '2', 'device_status', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', '3-故障维护');
INSERT INTO `sys_dict_data` VALUES (83, 1, '匝道', '1', 'device_type', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (84, 2, '相机', '2', 'device_type', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (85, 1, '未知', '0', 'park_car_in_type', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (86, 2, '自动抬杠', '1', 'park_car_in_type', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (87, 3, '人工抬杆', '2', 'park_car_in_type', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (88, 4, '手机放行', '3', 'park_car_in_type', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (89, 1, '未知', '0', 'park_car_out_type', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (90, 2, '自动抬杆', '1', 'park_car_out_type', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (91, 3, '人工抬杆', '2', 'park_car_out_type', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (92, 4, '手机放行', '3', 'park_car_out_type', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (93, 1, '在场内', 'in', 'park_car_state', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (94, 0, '已离场', 'out', 'park_car_state', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (95, 0, '水暖', 'water', 'repair_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (96, 1, '电路', 'circuit', 'repair_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (97, 2, '电器', 'electrical_goods', 'repair_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (98, 3, '门窗', 'door_window', 'repair_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (99, 5, '公共设施', 'public_facilities', 'repair_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (100, 0, '公司派遣', 'web_company', 'flow_client', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (101, 0, '业主报修', 'web_property_owner', 'flow_client', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (102, 0, '小程序报修', 'mini_program', 'flow_client', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (103, 0, '待受理', 'apply', 'repair_state', '', 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (104, 1, '待现场确认', 'unconfirmed', 'repair_state', 'el-tag--primary', 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (105, 2, '维修中', 'repairing', 'repair_state', 'el-tag--primary', 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (106, 3, '待评价', 'score', 'repair_state', 'el-tag--primary', 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (107, 0, '完成', 'complete', 'repair_state', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (108, 1, '已撤销', 'cancel', 'repair_state', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (109, 0, '非常满意', '100', 'return_result', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (110, 1, '比较满意', '80', 'return_result', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (111, 2, '满意', '60', 'return_result', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (112, 3, '不满意', '40', 'return_result', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (113, 4, '非常不满意', '20', 'return_result', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (114, 5, '未回访', 'un_visit', 'return_state', 'el-tag--success', 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (115, 6, '已回访', 'has_visit', 'return_state', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (116, 0, '设施设备', 'facilities', 'complaints_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (117, 1, '突发事件', 'event', 'complaints_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (118, 2, '物业服务', 'service', 'complaints_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (119, 3, '物业收费', 'fee', 'complaints_category', NULL, 'default', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (120, 0, '待受理', 'apply', 'complaints_state', NULL, 'warning', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (121, 1, '处理中', 'processing', 'complaints_state', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (122, 2, '待评价', 'score', 'complaints_state', NULL, 'primary', 'N', '0', 'admin', '2023-03-09 22:19:09', 'admin', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (123, 3, '完成', 'complete', 'complaints_state', NULL, 'success', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);
INSERT INTO `sys_dict_data` VALUES (124, 4, '已撤销', 'cancel', 'complaints_state', NULL, 'danger', 'N', '0', 'admin', '2023-03-09 22:19:09', '', '2023-03-09 22:19:09', NULL);

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 37 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` VALUES (11, '商铺状态', 'asset_house_state', '0', 'admin', '2023-03-04 14:42:29', '', NULL, '商铺状态');
INSERT INTO `sys_dict_type` VALUES (12, '费用类型', 'fee_type_options', '0', 'admin', '2023-03-06 11:04:38', '', NULL, '费用类型');
INSERT INTO `sys_dict_type` VALUES (13, '费用计算公式', 'fee_formula_options', '0', 'admin', '2023-03-06 11:05:25', '', NULL, '费用计算公式');
INSERT INTO `sys_dict_type` VALUES (14, '收费类型', 'fee_num_type_optionis', '0', 'admin', '2023-03-06 11:06:05', 'admin', '2023-03-06 11:07:57', '收费类型');
INSERT INTO `sys_dict_type` VALUES (15, '滞纳金类型', 'fee_late_enable_options', '0', 'admin', '2023-03-06 11:10:00', '', NULL, '滞纳金类型');
INSERT INTO `sys_dict_type` VALUES (16, '计算周期', 'fee_period_options', '0', 'admin', '2023-03-06 11:10:33', '', NULL, '计算周期');
INSERT INTO `sys_dict_type` VALUES (17, '收退费方式', 'fee_method_options', '0', 'admin', '2023-03-06 15:13:43', '', NULL, '收费方式');
INSERT INTO `sys_dict_type` VALUES (18, '订单支付状态', 'pay_order_state', '0', 'admin', '2023-03-13 21:44:54', '', NULL, '订单支付状态');
INSERT INTO `sys_dict_type` VALUES (19, '预存类型', 'fee_prestore_type_options', '0', 'admin', '2023-03-06 22:49:29', '', NULL, '预存支付方式');
INSERT INTO `sys_dict_type` VALUES (20, '合同状态', 'pay_contract_state', '0', 'admin', '2023-03-10 14:41:04', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (21, '合同类型', 'pay_contract_type', '0', 'admin', '2023-03-09 12:01:27', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (22, '停车场状态', 'park_state', '0', 'admin', '2023-03-08 09:53:22', '', NULL, '停车场状态');
INSERT INTO `sys_dict_type` VALUES (23, '匝道卡点状态', 'park_point_status', '0', 'admin', '2023-03-08 11:13:21', '', NULL, '匝道卡点状态');
INSERT INTO `sys_dict_type` VALUES (24, '匝道卡口模式', 'park_check_point_mode', '0', 'admin', '2023-03-08 14:20:51', '', NULL, '匝道卡口模式');
INSERT INTO `sys_dict_type` VALUES (25, '匝道设备状态', 'device_status', '0', 'admin', '2023-03-08 14:50:05', '', NULL, '匝道设备状态(0-已下线/1-正常/2-故障维护)');
INSERT INTO `sys_dict_type` VALUES (26, '匝道类型', 'device_type', '0', 'admin', '2023-03-08 14:52:59', '', NULL, '匝道类型(1闸刀2相机)');
INSERT INTO `sys_dict_type` VALUES (27, '车辆入场方式', 'park_car_in_type', '0', 'admin', '2023-03-09 22:16:59', 'admin', '2023-03-09 22:20:31', NULL);
INSERT INTO `sys_dict_type` VALUES (28, '车辆出场方式', 'park_car_out_type', '0', 'admin', '2023-03-09 22:24:38', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (29, '车辆当前状态', 'park_car_state', '0', 'admin', '2023-03-09 22:26:48', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (30, '维修类型', 'repair_category', '0', 'admin', '2023-01-06 15:08:58', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (31, '工单来源', 'flow_client', '0', 'admin', '2023-01-06 10:48:44', 'admin', '2023-01-06 10:48:56', NULL);
INSERT INTO `sys_dict_type` VALUES (32, '维修进度', 'repair_state', '0', 'admin', '2023-01-06 10:55:27', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (33, '回访状态', 'return_state', '0', 'admin', '2023-01-06 15:08:42', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (34, '回访结果', 'return_result', '0', 'admin', '2023-01-06 15:08:58', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (35, '投诉类型', 'complaints_category', '0', 'admin', '2023-01-24 11:23:33', '', NULL, NULL);
INSERT INTO `sys_dict_type` VALUES (36, '投诉工单状态', 'complaints_state', '0', 'admin', '2023-01-24 14:42:56', '', NULL, NULL);

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2024-01-12 15:07:23', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2024-01-12 15:07:23', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2024-01-12 15:07:23', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime(0) NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status`) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 137 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-12 15:20:01');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-12 16:12:43');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-13 09:57:16');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-13 11:07:51');
INSERT INTO `sys_logininfor` VALUES (104, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-13 11:50:41');
INSERT INTO `sys_logininfor` VALUES (105, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '退出成功', '2024-01-13 11:54:16');
INSERT INTO `sys_logininfor` VALUES (106, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-13 11:55:31');
INSERT INTO `sys_logininfor` VALUES (107, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-13 14:23:20');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-13 15:42:33');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-13 15:57:39');
INSERT INTO `sys_logininfor` VALUES (110, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '1', '验证码已失效', '2024-01-15 09:08:03');
INSERT INTO `sys_logininfor` VALUES (111, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-15 09:08:06');
INSERT INTO `sys_logininfor` VALUES (112, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-15 10:03:30');
INSERT INTO `sys_logininfor` VALUES (113, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-15 11:05:43');
INSERT INTO `sys_logininfor` VALUES (114, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-15 15:06:38');
INSERT INTO `sys_logininfor` VALUES (115, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-15 16:05:12');
INSERT INTO `sys_logininfor` VALUES (116, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-15 18:10:01');
INSERT INTO `sys_logininfor` VALUES (117, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-16 03:33:47');
INSERT INTO `sys_logininfor` VALUES (118, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-16 08:40:40');
INSERT INTO `sys_logininfor` VALUES (119, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-16 14:08:32');
INSERT INTO `sys_logininfor` VALUES (120, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-16 15:14:33');
INSERT INTO `sys_logininfor` VALUES (121, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-18 08:37:20');
INSERT INTO `sys_logininfor` VALUES (122, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-18 11:17:11');
INSERT INTO `sys_logininfor` VALUES (123, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-18 14:07:08');
INSERT INTO `sys_logininfor` VALUES (124, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-18 16:42:17');
INSERT INTO `sys_logininfor` VALUES (125, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-19 08:45:39');
INSERT INTO `sys_logininfor` VALUES (126, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-19 09:45:35');
INSERT INTO `sys_logininfor` VALUES (127, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-19 10:42:50');
INSERT INTO `sys_logininfor` VALUES (128, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '退出成功', '2024-01-19 10:44:05');
INSERT INTO `sys_logininfor` VALUES (129, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-19 11:32:34');
INSERT INTO `sys_logininfor` VALUES (130, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '1', '验证码错误', '2024-01-20 10:08:42');
INSERT INTO `sys_logininfor` VALUES (131, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-20 10:08:46');
INSERT INTO `sys_logininfor` VALUES (132, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-20 14:08:59');
INSERT INTO `sys_logininfor` VALUES (133, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-22 08:39:12');
INSERT INTO `sys_logininfor` VALUES (134, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-22 09:54:54');
INSERT INTO `sys_logininfor` VALUES (135, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-22 14:09:07');
INSERT INTO `sys_logininfor` VALUES (136, 'admin', '127.0.0.1', '内网IP', 'Chrome 12', 'Windows 10', '0', '登录成功', '2024-01-22 16:10:12');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint(20) NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int(4) NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '路由参数',
  `is_frame` int(1) NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int(1) NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1172 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2024-01-12 15:07:22', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2024-01-12 15:07:22', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2024-01-12 15:07:22', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2024-01-12 15:07:22', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2024-01-12 15:07:22', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2024-01-12 15:07:22', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2024-01-12 15:07:22', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2024-01-12 15:07:22', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2024-01-12 15:07:22', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2024-01-12 15:07:22', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2024-01-12 15:07:22', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2024-01-12 15:07:22', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2024-01-12 15:07:22', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2024-01-12 15:07:22', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2024-01-12 15:07:22', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2024-01-12 15:07:22', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2024-01-12 15:07:22', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2024-01-12 15:07:22', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2024-01-12 15:07:22', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2024-01-12 15:07:22', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2024-01-12 15:07:22', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2024-01-12 15:07:22', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2024-01-12 15:07:22', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1061, '资产管理', 0, 4, 'asset', NULL, NULL, 1, 0, 'M', '0', '0', NULL, '资产', 'admin', '2024-01-13 11:10:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1062, '商圈管理', 1061, 1, 'block', 'asset/block/index', NULL, 1, 0, 'C', '0', '0', 'asset:block:list', '商业区', 'admin', '2024-01-13 11:19:19', 'admin', '2024-01-13 11:19:50', '商圈管理菜单');
INSERT INTO `sys_menu` VALUES (1063, '商圈管理查询', 1062, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:block:query', '#', 'admin', '2024-01-13 11:19:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1064, '商圈管理新增', 1062, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:block:add', '#', 'admin', '2024-01-13 11:19:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1065, '商圈管理修改', 1062, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:block:edit', '#', 'admin', '2024-01-13 11:19:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1066, '商圈管理删除', 1062, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:block:remove', '#', 'admin', '2024-01-13 11:19:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1067, '商圈管理导出', 1062, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:block:export', '#', 'admin', '2024-01-13 11:19:19', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1068, '楼栋管理', 1061, 2, 'building', 'asset/building/index', NULL, 1, 0, 'C', '0', '0', 'asset:building:list', '楼栋管理', 'admin', '2024-01-13 14:28:24', 'admin', '2024-01-13 14:30:36', '楼栋管理菜单');
INSERT INTO `sys_menu` VALUES (1069, '楼栋管理查询', 1068, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:building:query', '#', 'admin', '2024-01-13 14:28:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1070, '楼栋管理新增', 1068, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:building:add', '#', 'admin', '2024-01-13 14:28:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1071, '楼栋管理修改', 1068, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:building:edit', '#', 'admin', '2024-01-13 14:28:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1072, '楼栋管理删除', 1068, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:building:remove', '#', 'admin', '2024-01-13 14:28:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1073, '楼栋管理导出', 1068, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:building:export', '#', 'admin', '2024-01-13 14:28:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1074, '商铺管理', 1061, 3, 'house', 'asset/house/index', NULL, 1, 0, 'C', '0', '0', 'asset:house:list', '商铺管理', 'admin', '2024-01-13 16:03:53', 'admin', '2024-01-13 16:05:49', '商铺管理菜单');
INSERT INTO `sys_menu` VALUES (1075, '商铺管理查询', 1074, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:house:query', '#', 'admin', '2024-01-13 16:03:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1076, '商铺管理新增', 1074, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:house:add', '#', 'admin', '2024-01-13 16:03:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1077, '商铺管理修改', 1074, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:house:edit', '#', 'admin', '2024-01-13 16:03:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1078, '商铺管理删除', 1074, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:house:remove', '#', 'admin', '2024-01-13 16:03:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1079, '商铺管理导出', 1074, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'asset:house:export', '#', 'admin', '2024-01-13 16:03:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1080, '业主管理', 0, 5, 'owner', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'user', 'admin', '2024-01-15 09:08:52', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1081, '业主信息', 1080, 1, 'user', 'owner/user/index', NULL, 1, 0, 'C', '0', '0', 'owner:user:list', 'people', 'admin', '2024-01-15 09:12:43', 'admin', '2024-01-15 09:13:00', '业主信息菜单');
INSERT INTO `sys_menu` VALUES (1082, '业主信息查询', 1081, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'owner:user:query', '#', 'admin', '2024-01-15 09:12:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1083, '业主信息新增', 1081, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'owner:user:add', '#', 'admin', '2024-01-15 09:12:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1084, '业主信息修改', 1081, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'owner:user:edit', '#', 'admin', '2024-01-15 09:12:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1085, '业主信息删除', 1081, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'owner:user:remove', '#', 'admin', '2024-01-15 09:12:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1086, '业主信息导出', 1081, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'owner:user:export', '#', 'admin', '2024-01-15 09:12:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1087, '收费管理', 0, 6, 'pay', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'server', 'admin', '2024-01-15 10:03:51', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1088, '收费项目管理', 1087, 1, 'feeItem', 'pay/feeItem/index', NULL, 1, 0, 'C', '0', '0', 'pay:feeItem:list', 'color', 'admin', '2024-01-15 10:16:43', 'admin', '2024-01-15 10:17:55', '收费项目管理菜单');
INSERT INTO `sys_menu` VALUES (1089, '收费项目管理查询', 1088, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:feeItem:query', '#', 'admin', '2024-01-15 10:16:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1090, '收费项目管理新增', 1088, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:feeItem:add', '#', 'admin', '2024-01-15 10:16:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1091, '收费项目管理修改', 1088, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:feeItem:edit', '#', 'admin', '2024-01-15 10:16:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1092, '收费项目管理删除', 1088, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:feeItem:remove', '#', 'admin', '2024-01-15 10:16:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1093, '收费项目管理导出', 1088, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:feeItem:export', '#', 'admin', '2024-01-15 10:16:43', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1094, '押金管理', 1087, 2, 'deposit', 'pay/deposit/index', NULL, 1, 0, 'C', '0', '0', 'pay:deposit:list', 'clipboard', 'admin', '2024-01-15 11:07:58', 'admin', '2024-01-15 16:08:44', '押金管理菜单');
INSERT INTO `sys_menu` VALUES (1095, '押金管理查询', 1094, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:deposit:query', '#', 'admin', '2024-01-15 11:07:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1096, '押金管理新增', 1094, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:deposit:add', '#', 'admin', '2024-01-15 11:07:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1097, '押金管理修改', 1094, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:deposit:edit', '#', 'admin', '2024-01-15 11:07:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1098, '押金管理删除', 1094, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:deposit:remove', '#', 'admin', '2024-01-15 11:07:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1099, '押金管理导出', 1094, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:deposit:export', '#', 'admin', '2024-01-15 11:07:58', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1100, '临时收费', 1087, 3, 'temp', 'pay/temp/index', NULL, 1, 0, 'C', '0', '0', 'pay:temp:list', 'component', 'admin', '2024-01-15 16:07:52', 'admin', '2024-01-15 16:08:40', '临时收费菜单');
INSERT INTO `sys_menu` VALUES (1101, '临时收费查询', 1100, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:temp:query', '#', 'admin', '2024-01-15 16:07:52', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1102, '临时收费新增', 1100, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:temp:add', '#', 'admin', '2024-01-15 16:07:52', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1103, '临时收费修改', 1100, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:temp:edit', '#', 'admin', '2024-01-15 16:07:52', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1104, '临时收费删除', 1100, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:temp:remove', '#', 'admin', '2024-01-15 16:07:52', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1105, '临时收费导出', 1100, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:temp:export', '#', 'admin', '2024-01-15 16:07:52', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1106, '费用预存', 1087, 4, 'prestore', 'pay/prestore/index', NULL, 1, 0, 'C', '0', '0', 'pay:prestore:list', 'clipboard', 'admin', '2024-01-15 16:33:02', 'admin', '2024-01-15 16:36:42', '预存菜单');
INSERT INTO `sys_menu` VALUES (1107, '预存查询', 1106, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:prestore:query', '#', 'admin', '2024-01-15 16:33:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1108, '预存新增', 1106, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:prestore:add', '#', 'admin', '2024-01-15 16:33:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1109, '预存修改', 1106, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:prestore:edit', '#', 'admin', '2024-01-15 16:33:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1110, '预存删除', 1106, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:prestore:remove', '#', 'admin', '2024-01-15 16:33:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1111, '预存导出', 1106, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:prestore:export', '#', 'admin', '2024-01-15 16:33:02', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1112, '租售合同管理', 1087, 5, 'contract', 'pay/contract/index', NULL, 1, 0, 'C', '0', '0', 'pay:contrac:list', 'component', 'admin', '2023-03-07 23:17:43', 'admin', '2023-03-07 23:20:35', '');
INSERT INTO `sys_menu` VALUES (1113, '租售合同管理查询', 1112, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:contract:query', '#', 'admin', '2024-01-16 16:12:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1114, '租售合同管理新增', 1112, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:contract:add', '#', 'admin', '2024-01-16 16:12:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1115, '租售合同管理修改', 1112, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:contract:edit', '#', 'admin', '2024-01-16 16:12:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1116, '租售合同管理删除', 1112, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:contract:remove', '#', 'admin', '2024-01-16 16:12:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1117, '租售合同管理导出', 1112, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'pay:contract:export', '#', 'admin', '2024-01-16 16:12:14', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1118, '撤销合同', 1112, 6, '', NULL, NULL, 1, 0, 'F', '0', '0', 'pay:contract:cancel', '#', 'admin', '2024-01-18 09:45:44', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1119, '生成收费订单', 1087, 6, 'bill', 'pay/bill/index', NULL, 1, 0, 'C', '0', '0', NULL, 'clipboard', 'admin', '2023-03-10 16:37:28', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1120, '收银台', 1087, 7, 'order', 'pay/order/index', NULL, 1, 0, 'C', '0', '0', NULL, 'icon', 'admin', '2023-03-11 15:35:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1121, '收费订单管理', 1087, 7, 'tradeOrder', 'pay/tradeOrder/index', NULL, 1, 0, 'C', '0', '0', NULL, 'icon', 'admin', '2023-03-11 15:35:18', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1122, '无感停车收费', 0, 7, 'park', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'redis-list', 'admin', '2023-03-08 09:06:35', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1123, '停车场计费规则', 1122, 2, 'park', 'park/park/index', NULL, 1, 0, 'C', '0', '0', 'park:park:list', 'color', 'admin', '2023-03-08 09:36:04', 'admin', '2023-03-13 10:43:18', '停车场计费规则菜单');
INSERT INTO `sys_menu` VALUES (1124, '停车场计费规则查询', 1123, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:park:query', '#', 'admin', '2023-03-08 09:36:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1125, '停车场计费规则新增', 1123, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:park:add', '#', 'admin', '2023-03-08 09:36:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1126, '停车场计费规则修改', 1123, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:park:edit', '#', 'admin', '2023-03-08 09:36:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1127, '停车场计费规则删除', 1123, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:park:remove', '#', 'admin', '2023-03-08 09:36:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1128, '停车场计费规则导出', 1123, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:park:export', '#', 'admin', '2023-03-08 09:36:04', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1129, '停车场管理', 1122, 1, 'parkingLoat', 'park/parkingLoat/index', NULL, 1, 0, 'C', '0', '0', 'park:parkingLoat:list', 'component', 'admin', '2023-03-08 09:59:25', 'admin', '2023-03-08 10:02:46', '停车场菜单');
INSERT INTO `sys_menu` VALUES (1130, '停车场查询', 1129, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:parkingLoat:query', '#', 'admin', '2023-03-08 09:59:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1131, '停车场新增', 1129, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:parkingLoat:add', '#', 'admin', '2023-03-08 09:59:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1132, '停车场修改', 1129, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:parkingLoat:edit', '#', 'admin', '2023-03-08 09:59:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1133, '停车场删除', 1129, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:parkingLoat:remove', '#', 'admin', '2023-03-08 09:59:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1134, '停车场导出', 1129, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:parkingLoat:export', '#', 'admin', '2023-03-08 09:59:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1135, '道闸管理', 1122, 3, 'checkpoint', 'park/checkpoint/index', NULL, 1, 0, 'C', '0', '0', 'park:checkpoint:list', 'button', 'admin', '2023-03-08 11:19:12', 'admin', '2023-03-13 10:43:29', '道闸管理菜单');
INSERT INTO `sys_menu` VALUES (1136, '道闸管理查询', 1135, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:checkpoint:query', '#', 'admin', '2023-03-08 11:19:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1137, '道闸管理新增', 1135, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:checkpoint:add', '#', 'admin', '2023-03-08 11:19:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1138, '道闸管理修改', 1135, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:checkpoint:edit', '#', 'admin', '2023-03-08 11:19:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1139, '道闸管理删除', 1135, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:checkpoint:remove', '#', 'admin', '2023-03-08 11:19:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1140, '道闸管理导出', 1135, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:checkpoint:export', '#', 'admin', '2023-03-08 11:19:12', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1141, '匝道设备管理', 1122, 4, 'device', 'park/device/index', NULL, 1, 0, 'C', '0', '0', 'park:device:list', 'dashboard', 'admin', '2023-03-08 15:24:24', 'admin', '2023-03-13 10:43:34', '匝道设备管理菜单');
INSERT INTO `sys_menu` VALUES (1142, '匝道设备管理查询', 1141, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:device:query', '#', 'admin', '2023-03-08 15:24:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1143, '匝道设备管理新增', 1141, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:device:add', '#', 'admin', '2023-03-08 15:24:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1144, '匝道设备管理修改', 1141, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:device:edit', '#', 'admin', '2023-03-08 15:24:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1145, '匝道设备管理删除', 1141, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:device:remove', '#', 'admin', '2023-03-08 15:24:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1146, '匝道设备管理导出', 1141, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:device:export', '#', 'admin', '2023-03-08 15:24:24', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1147, '场内车辆', 1122, 5, 'car', 'park/car/index', NULL, 1, 0, 'C', '0', '0', 'park:car:list', 'build', 'admin', '2023-03-09 22:45:48', 'admin', '2023-03-13 10:43:40', '场内车辆菜单');
INSERT INTO `sys_menu` VALUES (1148, '场内车辆查询', 1147, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:car:query', '#', 'admin', '2023-03-09 22:45:48', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1149, '场内车辆新增', 1147, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:car:add', '#', 'admin', '2023-03-09 22:45:48', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1150, '场内车辆修改', 1147, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:car:edit', '#', 'admin', '2023-03-09 22:45:48', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1151, '场内车辆删除', 1147, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:car:remove', '#', 'admin', '2023-03-09 22:45:48', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1152, '场内车辆导出', 1147, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:car:export', '#', 'admin', '2023-03-09 22:45:48', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1153, '车辆通行记录', 1122, 6, 'record', 'park/record/index', NULL, 1, 0, 'C', '0', '0', 'park:record:list', 'monitor', 'admin', '2023-03-10 09:33:29', 'admin', '2023-03-13 10:43:43', '车辆通行记录菜单');
INSERT INTO `sys_menu` VALUES (1154, '车辆通行记录查询', 1153, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:record:query', '#', 'admin', '2023-03-10 09:33:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1155, '车辆通行记录新增', 1153, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:record:add', '#', 'admin', '2023-03-10 09:33:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1156, '车辆通行记录修改', 1153, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:record:edit', '#', 'admin', '2023-03-10 09:33:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1157, '车辆通行记录删除', 1153, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:record:remove', '#', 'admin', '2023-03-10 09:33:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1158, '车辆通行记录导出', 1153, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'park:record:export', '#', 'admin', '2023-03-10 09:33:29', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1159, '协同办公', 0, 8, '/oa', NULL, NULL, 1, 0, 'M', '0', '0', NULL, 'dashboard', 'admin', '2024-01-22 14:23:53', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1160, '维修工单', 1159, 1, 'repair', 'oa/repair/index', NULL, 1, 0, 'C', '0', '0', 'oa:repair:list', 'component', 'admin', '2024-01-22 14:24:25', 'admin', '2024-01-22 14:29:46', '维修工单菜单');
INSERT INTO `sys_menu` VALUES (1161, '维修工单查询', 1160, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:repair:query', '#', 'admin', '2024-01-22 14:24:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1162, '维修工单新增', 1160, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:repair:add', '#', 'admin', '2024-01-22 14:24:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1163, '维修工单修改', 1160, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:repair:edit', '#', 'admin', '2024-01-22 14:24:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1164, '维修工单删除', 1160, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:repair:remove', '#', 'admin', '2024-01-22 14:24:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1165, '维修工单导出', 1160, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:repair:export', '#', 'admin', '2024-01-22 14:24:25', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1166, '投诉工单', 1159, 2, 'complaints', 'oa/complaints/index', NULL, 1, 0, 'C', '0', '0', 'oa:complaints:list', 'drag', 'admin', '2024-01-22 14:33:41', 'admin', '2024-01-22 14:34:27', '投诉工单菜单');
INSERT INTO `sys_menu` VALUES (1167, '投诉工单查询', 1166, 1, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:complaints:query', '#', 'admin', '2024-01-22 14:33:41', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1168, '投诉工单新增', 1166, 2, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:complaints:add', '#', 'admin', '2024-01-22 14:33:41', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1169, '投诉工单修改', 1166, 3, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:complaints:edit', '#', 'admin', '2024-01-22 14:33:41', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1170, '投诉工单删除', 1166, 4, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:complaints:remove', '#', 'admin', '2024-01-22 14:33:41', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1171, '投诉工单导出', 1166, 5, '#', '', NULL, 1, 0, 'F', '0', '0', 'oa:complaints:export', '#', 'admin', '2024-01-22 14:33:41', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int(4) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 智慧物业新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2024-01-12 15:07:23', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 智慧物业系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2024-01-12 15:07:23', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int(2) NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int(1) NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int(1) NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime(0) NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint(20) NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type`) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status`) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 245 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '菜单管理', 3, 'com.leige.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/4', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"菜单已分配,不允许删除\",\"code\":601}', 0, NULL, '2024-01-12 16:21:34', 10);
INSERT INTO `sys_oper_log` VALUES (101, '角色管理', 2, 'com.leige.web.controller.system.SysRoleController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/role', '127.0.0.1', '内网IP', '{\"admin\":false,\"createTime\":\"2024-01-12 15:07:22\",\"dataScope\":\"2\",\"delFlag\":\"0\",\"deptCheckStrictly\":true,\"flag\":false,\"menuCheckStrictly\":true,\"menuIds\":[1,100,1000,1001,1002,1003,1004,1005,1006,101,1007,1008,1009,1010,1011,102,1012,1013,1014,1015,103,1016,1017,1018,1019,104,1020,1021,1022,1023,1024,105,1025,1026,1027,1028,1029,106,1030,1031,1032,1033,1034,107,1035,1036,1037,1038,108,500,1039,1040,1041,501,1042,1043,1044,1045,2,109,1046,1047,1048,110,1049,1050,1051,1052,1053,1054,111,112,113,114,3,115,116,1055,1056,1057,1058,1059,1060,117],\"params\":{},\"remark\":\"普通角色\",\"roleId\":2,\"roleKey\":\"common\",\"roleName\":\"普通角色\",\"roleSort\":2,\"status\":\"0\",\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-12 16:21:54', 40);
INSERT INTO `sys_oper_log` VALUES (102, '菜单管理', 3, 'com.leige.web.controller.system.SysMenuController.remove()', 'DELETE', 1, 'admin', '研发部门', '/system/menu/4', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-12 16:21:59', 20);
INSERT INTO `sys_oper_log` VALUES (103, '菜单管理', 1, 'com.leige.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"资产\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"资产管理\",\"menuType\":\"M\",\"orderNum\":4,\"params\":{},\"parentId\":0,\"path\":\"asset\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 11:10:58', 14);
INSERT INTO `sys_oper_log` VALUES (104, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"asset_house_block\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 11:13:13', 54);
INSERT INTO `sys_oper_log` VALUES (105, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"block\",\"className\":\"AssetHouseBlock\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":1,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 11:13:13\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Code\",\"columnComment\":\"商圈编号\",\"columnId\":2,\"columnName\":\"code\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 11:13:13\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"code\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"商圈名\",\"columnId\":3,\"columnName\":\"name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 11:13:13\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":1,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Address\",\"columnComment\":\"商圈地址\",\"columnId\":4,\"columnName\":\"address\",\"columnType\":\"varchar(200)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 11:13:13\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"addre', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 11:15:51', 39);
INSERT INTO `sys_oper_log` VALUES (106, '代码生成', 8, 'com.leige.generator.controller.GenController.batchGenCode()', 'GET', 1, 'admin', '研发部门', '/tool/gen/batchGenCode', '127.0.0.1', '内网IP', '{\"tables\":\"asset_house_block\"}', NULL, 0, NULL, '2024-01-13 11:16:14', 119);
INSERT INTO `sys_oper_log` VALUES (107, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"asset/block/index\",\"createTime\":\"2024-01-13 11:19:19\",\"icon\":\"商业区\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1062,\"menuName\":\"商圈管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1061,\"path\":\"block\",\"perms\":\"asset:block:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 11:19:50', 15);
INSERT INTO `sys_oper_log` VALUES (108, '商圈管理', 1, 'com.leige.asset.controller.AssetHouseBlockController.add()', 'POST', 1, 'admin', '研发部门', '/asset/block', '127.0.0.1', '内网IP', '{\"address\":\"123\",\"code\":\"123\",\"createTime\":\"2024-01-13 11:24:20\",\"id\":4,\"name\":\"123\",\"params\":{},\"remark\":\"123\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 11:24:20', 20);
INSERT INTO `sys_oper_log` VALUES (109, '商圈管理', 2, 'com.leige.asset.controller.AssetHouseBlockController.edit()', 'PUT', 1, 'admin', '研发部门', '/asset/block', '127.0.0.1', '内网IP', '{\"address\":\"1231\",\"code\":\"1231\",\"createTime\":\"2024-01-13 11:24:20\",\"id\":4,\"name\":\"1231\",\"params\":{},\"remark\":\"1231\",\"updateTime\":\"2024-01-13 11:24:25\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 11:24:25', 7);
INSERT INTO `sys_oper_log` VALUES (110, '商圈管理', 3, 'com.leige.asset.controller.AssetHouseBlockController.remove()', 'DELETE', 1, 'admin', '研发部门', '/asset/block/4', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 11:24:28', 17);
INSERT INTO `sys_oper_log` VALUES (111, '商圈管理', 5, 'com.leige.asset.controller.AssetHouseBlockController.export()', 'POST', 1, 'admin', '研发部门', '/asset/block/export', '127.0.0.1', '内网IP', '{\"pageSize\":\"10\",\"pageNum\":\"1\"}', NULL, 0, NULL, '2024-01-13 11:28:06', 738);
INSERT INTO `sys_oper_log` VALUES (112, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"asset_building\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 14:23:32', 67);
INSERT INTO `sys_oper_log` VALUES (113, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"building\",\"className\":\"AssetBuilding\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"编号\",\"columnId\":10,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 14:23:32\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"BlockId\",\"columnComment\":\"商圈名称\",\"columnId\":11,\"columnName\":\"block_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 14:23:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"blockId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"楼栋名称\",\"columnId\":12,\"columnName\":\"name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 14:23:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Number\",\"columnComment\":\"楼栋号\",\"columnId\":13,\"columnName\":\"number\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 14:23:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 14:26:38', 21);
INSERT INTO `sys_oper_log` VALUES (114, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"building\",\"className\":\"AssetBuilding\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"编号\",\"columnId\":10,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 14:23:32\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-01-13 14:26:37\",\"usableColumn\":false},{\"capJavaField\":\"BlockId\",\"columnComment\":\"商圈名称\",\"columnId\":11,\"columnName\":\"block_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 14:23:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"blockId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-01-13 14:26:37\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"楼栋名称\",\"columnId\":12,\"columnName\":\"name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 14:23:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":2,\"updateBy\":\"\",\"updateTime\":\"2024-01-13 14:26:37\",\"usableColumn\":false},{\"capJavaField\":\"Number\",\"columnComment\":\"楼栋号\",\"columnId\":13,\"columnName\":\"number\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 14:23:32\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdi', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 14:27:15', 31);
INSERT INTO `sys_oper_log` VALUES (115, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"asset/building/index\",\"createTime\":\"2024-01-13 14:28:24\",\"icon\":\"楼栋管理\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1068,\"menuName\":\"楼栋管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":1061,\"path\":\"building\",\"perms\":\"asset:building:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 14:30:36', 32);
INSERT INTO `sys_oper_log` VALUES (116, '楼栋管理', 1, 'com.leige.asset.controller.AssetBuildingController.add()', 'POST', 1, 'admin', '研发部门', '/asset/building', '127.0.0.1', '内网IP', '{\"blockId\":1,\"createTime\":\"2024-01-13 14:54:18\",\"id\":10,\"name\":\"123\",\"number\":\"123\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 14:54:18', 26);
INSERT INTO `sys_oper_log` VALUES (117, '楼栋管理', 2, 'com.leige.asset.controller.AssetBuildingController.edit()', 'PUT', 1, 'admin', '研发部门', '/asset/building', '127.0.0.1', '内网IP', '{\"blockId\":1,\"createTime\":\"2024-01-13 14:54:18\",\"id\":10,\"name\":\"1232\",\"number\":\"1232\",\"params\":{},\"updateTime\":\"2024-01-13 14:54:23\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 14:54:23', 14);
INSERT INTO `sys_oper_log` VALUES (118, '楼栋管理', 3, 'com.leige.asset.controller.AssetBuildingController.remove()', 'DELETE', 1, 'admin', '研发部门', '/asset/building/10', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 14:54:27', 13);
INSERT INTO `sys_oper_log` VALUES (119, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"asset_house\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 15:57:47', 89);
INSERT INTO `sys_oper_log` VALUES (120, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"house\",\"className\":\"AssetHouse\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":18,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 15:57:47\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Code\",\"columnComment\":\"房号\",\"columnId\":19,\"columnName\":\"code\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 15:57:47\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"code\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"完整编号\",\"columnId\":20,\"columnName\":\"name\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 15:57:47\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":3,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"BlockId\",\"columnComment\":\"商圈编号\",\"columnId\":21,\"columnName\":\"block_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 15:57:47\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"blockId\",\"javaType\":\"L', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 16:02:54', 42);
INSERT INTO `sys_oper_log` VALUES (121, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"asset/house/index\",\"createTime\":\"2024-01-13 16:03:53\",\"icon\":\"商铺管理\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1074,\"menuName\":\"商铺管理\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":1061,\"path\":\"house\",\"perms\":\"asset:house:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 16:05:49', 23);
INSERT INTO `sys_oper_log` VALUES (122, '商铺管理', 1, 'com.leige.asset.controller.AssetHouseController.add()', 'POST', 1, 'admin', '研发部门', '/asset/house', '127.0.0.1', '内网IP', '{\"buildingSquare\":600,\"code\":\"111\",\"floor\":\"11\",\"params\":{},\"remark\":\"无\",\"rentFee\":0,\"state\":\"empty\",\"useSquare\":400}', NULL, 1, 'Cannot invoke \"com.leige.asset.domain.AssetHouseBlock.getCode()\" because \"houseBlock\" is null', '2024-01-13 16:59:21', 16);
INSERT INTO `sys_oper_log` VALUES (123, '商铺管理', 1, 'com.leige.asset.controller.AssetHouseController.add()', 'POST', 1, 'admin', '研发部门', '/asset/house', '127.0.0.1', '内网IP', '{\"buildingSquare\":600,\"code\":\"111\",\"floor\":\"11\",\"params\":{},\"remark\":\"无\",\"rentFee\":0,\"state\":\"empty\",\"useSquare\":400}', NULL, 1, 'Cannot invoke \"com.leige.asset.domain.AssetHouseBlock.getCode()\" because \"houseBlock\" is null', '2024-01-13 16:59:25', 3);
INSERT INTO `sys_oper_log` VALUES (124, '商铺管理', 1, 'com.leige.asset.controller.AssetHouseController.add()', 'POST', 1, 'admin', '研发部门', '/asset/house', '127.0.0.1', '内网IP', '{\"buildingSquare\":600,\"code\":\"111\",\"floor\":\"11\",\"params\":{},\"remark\":\"无\",\"rentFee\":0,\"state\":\"empty\",\"useSquare\":400}', NULL, 1, 'Cannot invoke \"com.leige.asset.domain.AssetHouseBlock.getCode()\" because \"houseBlock\" is null', '2024-01-13 16:59:42', 5);
INSERT INTO `sys_oper_log` VALUES (125, '商铺管理', 1, 'com.leige.asset.controller.AssetHouseController.add()', 'POST', 1, 'admin', '研发部门', '/asset/house', '127.0.0.1', '内网IP', '{\"buildingSquare\":600,\"code\":\"111\",\"floor\":\"11\",\"params\":{},\"remark\":\"无\",\"rentFee\":0,\"state\":\"empty\",\"useSquare\":400}', NULL, 1, 'Cannot invoke \"com.leige.asset.domain.AssetHouseBlock.getCode()\" because \"houseBlock\" is null', '2024-01-13 17:00:28', 9123);
INSERT INTO `sys_oper_log` VALUES (126, '商铺管理', 1, 'com.leige.asset.controller.AssetHouseController.add()', 'POST', 1, 'admin', '研发部门', '/asset/house', '127.0.0.1', '内网IP', '{\"blockId\":1,\"buildingId\":1,\"buildingSquare\":600,\"code\":\"110\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 17:02:34\",\"floor\":\"11\",\"id\":7,\"name\":\"JRG-B26-11-110\",\"params\":{},\"remark\":\"无\",\"rentFee\":0,\"state\":\"empty\",\"useSquare\":400}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 17:02:34', 6231);
INSERT INTO `sys_oper_log` VALUES (127, '商铺管理', 2, 'com.leige.asset.controller.AssetHouseController.edit()', 'PUT', 1, 'admin', '研发部门', '/asset/house', '127.0.0.1', '内网IP', '{\"blockId\":1,\"buildingId\":1,\"buildingSquare\":600,\"code\":\"110\",\"createBy\":\"admin\",\"createTime\":\"2024-01-13 17:02:34\",\"floor\":\"12\",\"id\":7,\"name\":\"JRG-B26-12-110\",\"params\":{},\"remark\":\"无\",\"rentFee\":0,\"state\":\"empty\",\"updateBy\":\"admin\",\"updateTime\":\"2024-01-13 17:02:49\",\"useSquare\":400}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 17:02:49', 11);
INSERT INTO `sys_oper_log` VALUES (128, '商铺管理', 3, 'com.leige.asset.controller.AssetHouseController.remove()', 'DELETE', 1, 'admin', '研发部门', '/asset/house/7', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-13 17:02:53', 8);
INSERT INTO `sys_oper_log` VALUES (129, '菜单管理', 1, 'com.leige.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"user\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"业主管理\",\"menuType\":\"M\",\"orderNum\":5,\"params\":{},\"parentId\":0,\"path\":\"owner\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 09:08:52', 17);
INSERT INTO `sys_oper_log` VALUES (130, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"owner_user\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 09:09:07', 69);
INSERT INTO `sys_oper_log` VALUES (131, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"user\",\"className\":\"OwnerUser\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"用户ID\",\"columnId\":36,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 09:09:07\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"UnionId\",\"columnComment\":\"微信unionId\",\"columnId\":37,\"columnName\":\"union_id\",\"columnType\":\"varchar(28)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 09:09:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"unionId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OpenId\",\"columnComment\":\"微信openId\",\"columnId\":38,\"columnName\":\"open_id\",\"columnType\":\"varchar(28)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 09:09:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"openId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":4,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Token\",\"columnComment\":\"登录标识\",\"columnId\":39,\"columnName\":\"token\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 09:09:07\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 09:09:38', 33);
INSERT INTO `sys_oper_log` VALUES (132, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"owner/user/index\",\"createTime\":\"2024-01-15 09:12:43\",\"icon\":\"people\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1081,\"menuName\":\"业主信息\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1080,\"path\":\"user\",\"perms\":\"owner:user:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 09:13:00', 7);
INSERT INTO `sys_oper_log` VALUES (133, '业主信息', 1, 'com.leige.owner.controller.OwnerUserController.add()', 'POST', 1, 'admin', '研发部门', '/owner/user', '127.0.0.1', '内网IP', '{\"company\":\"雷欧教育\",\"createTime\":\"2024-01-15 09:15:43\",\"email\":\"12331232@qq.com\",\"identity\":\"41312312312312312312\",\"nickName\":\"LEO\",\"params\":{},\"phone\":\"15902378715\",\"remark\":\"无\",\"sex\":\"0\",\"status\":\"0\",\"username\":\"雷哥\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'identity\' at row 1\r\n### The error may exist in file [D:\\course\\45-智慧物业项目\\代码\\pms\\pms-owner\\target\\classes\\mapper\\owner\\OwnerUserMapper.xml]\r\n### The error may involve com.leige.owner.mapper.OwnerUserMapper.insertOwnerUser-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into owner_user          ( company,             username,             identity,             nick_name,                          email,             phone,             sex,                          status,                                                    remark,                          create_time )           values ( ?,             ?,             ?,             ?,                          ?,             ?,             ?,                          ?,                                                    ?,                          ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'identity\' at row 1\n; Data truncation: Data too long for column \'identity\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'identity\' at row 1', '2024-01-15 09:15:43', 69);
INSERT INTO `sys_oper_log` VALUES (134, '业主信息', 1, 'com.leige.owner.controller.OwnerUserController.add()', 'POST', 1, 'admin', '研发部门', '/owner/user', '127.0.0.1', '内网IP', '{\"company\":\"雷欧教育\",\"createTime\":\"2024-01-15 09:15:47\",\"email\":\"12331232@qq.com\",\"identity\":\"41312312312312312312\",\"nickName\":\"LEO\",\"params\":{},\"phone\":\"15902378715\",\"remark\":\"无\",\"sex\":\"0\",\"status\":\"0\",\"username\":\"雷哥\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'identity\' at row 1\r\n### The error may exist in file [D:\\course\\45-智慧物业项目\\代码\\pms\\pms-owner\\target\\classes\\mapper\\owner\\OwnerUserMapper.xml]\r\n### The error may involve com.leige.owner.mapper.OwnerUserMapper.insertOwnerUser-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into owner_user          ( company,             username,             identity,             nick_name,                          email,             phone,             sex,                          status,                                                    remark,                          create_time )           values ( ?,             ?,             ?,             ?,                          ?,             ?,             ?,                          ?,                                                    ?,                          ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'identity\' at row 1\n; Data truncation: Data too long for column \'identity\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'identity\' at row 1', '2024-01-15 09:15:47', 3);
INSERT INTO `sys_oper_log` VALUES (135, '业主信息', 1, 'com.leige.owner.controller.OwnerUserController.add()', 'POST', 1, 'admin', '研发部门', '/owner/user', '127.0.0.1', '内网IP', '{\"company\":\"雷欧教育\",\"createTime\":\"2024-01-15 09:16:46\",\"email\":\"12331232@qq.com\",\"id\":5,\"identity\":\"412311333322221432\",\"nickName\":\"LEO\",\"params\":{},\"phone\":\"15902378715\",\"remark\":\"无\",\"sex\":\"0\",\"status\":\"0\",\"username\":\"雷哥\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 09:16:46', 15);
INSERT INTO `sys_oper_log` VALUES (136, '业主信息', 2, 'com.leige.owner.controller.OwnerUserController.edit()', 'PUT', 1, 'admin', '研发部门', '/owner/user', '127.0.0.1', '内网IP', '{\"avatar\":\"\",\"company\":\"雷欧教育\",\"createBy\":\"\",\"createTime\":\"2024-01-15 09:16:47\",\"email\":\"12331232@qq.com\",\"id\":5,\"identity\":\"412311333322221432\",\"isBind\":\"0\",\"nickName\":\"LEO1\",\"ownCount\":0,\"params\":{},\"phone\":\"15902378715\",\"remark\":\"无2\",\"rentedCount\":0,\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"\",\"updateTime\":\"2024-01-15 09:17:02\",\"userType\":\"00\",\"username\":\"雷哥\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 09:17:02', 13);
INSERT INTO `sys_oper_log` VALUES (137, '业主信息', 2, 'com.leige.owner.controller.OwnerUserController.edit()', 'PUT', 1, 'admin', '研发部门', '/owner/user', '127.0.0.1', '内网IP', '{\"avatar\":\"\",\"company\":\"雷欧教育\",\"createBy\":\"\",\"createTime\":\"2024-01-15 09:16:47\",\"email\":\"12331232@qq.com\",\"id\":5,\"identity\":\"412311333322221432\",\"isBind\":\"0\",\"nickName\":\"LEO\",\"ownCount\":0,\"params\":{},\"phone\":\"15902378715\",\"remark\":\"无\",\"rentedCount\":0,\"sex\":\"0\",\"status\":\"0\",\"updateBy\":\"\",\"updateTime\":\"2024-01-15 09:17:08\",\"userType\":\"00\",\"username\":\"雷哥\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 09:17:08', 11);
INSERT INTO `sys_oper_log` VALUES (138, '菜单管理', 1, 'com.leige.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"server\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"收费管理\",\"menuType\":\"M\",\"orderNum\":6,\"params\":{},\"parentId\":0,\"path\":\"pay\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 10:03:51', 20);
INSERT INTO `sys_oper_log` VALUES (139, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"pay_fee_item\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 10:12:49', 58);
INSERT INTO `sys_oper_log` VALUES (140, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"feeItem\",\"className\":\"PayFeeItem\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":58,\"columnName\":\"id\",\"columnType\":\"bigint(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 10:12:49\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"收费项分类字典表\",\"columnId\":59,\"columnName\":\"type\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 10:12:49\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"type\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Name\",\"columnComment\":\"收费项目名\",\"columnId\":60,\"columnName\":\"name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 10:12:49\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"name\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":5,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Price\",\"columnComment\":\"单价\",\"columnId\":61,\"columnName\":\"price\",\"columnType\":\"decimal(10,4)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 10:12:49\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"price\",\"javaTy', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 10:13:23', 36);
INSERT INTO `sys_oper_log` VALUES (141, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"pay/feeItem/index\",\"createTime\":\"2024-01-15 10:16:43\",\"icon\":\"color\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1088,\"menuName\":\"收费项目管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1087,\"path\":\"feeItem\",\"perms\":\"pay:feeItem:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 10:17:55', 22);
INSERT INTO `sys_oper_log` VALUES (142, '收费项目管理', 1, 'com.leige.pay.controller.PayFeeItemController.add()', 'POST', 1, 'admin', '研发部门', '/pay/feeItem', '127.0.0.1', '内网IP', '{\"createTime\":\"2024-01-15 10:23:34\",\"formula\":\"base\",\"id\":14,\"lateFeeEnable\":\"N\",\"name\":\"123\",\"numType\":\"building_area\",\"params\":{},\"period\":3,\"price\":123,\"type\":\"house\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 10:23:34', 20);
INSERT INTO `sys_oper_log` VALUES (143, '收费项目管理', 2, 'com.leige.pay.controller.PayFeeItemController.edit()', 'PUT', 1, 'admin', '研发部门', '/pay/feeItem', '127.0.0.1', '内网IP', '{\"createTime\":\"2024-01-15 10:23:35\",\"formula\":\"base\",\"id\":14,\"lateFeeEnable\":\"N\",\"name\":\"1231\",\"numType\":\"building_area\",\"params\":{},\"period\":3,\"price\":1231,\"type\":\"house\",\"updateTime\":\"2024-01-15 10:23:51\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 10:23:51', 7);
INSERT INTO `sys_oper_log` VALUES (144, '收费项目管理', 3, 'com.leige.pay.controller.PayFeeItemController.remove()', 'DELETE', 1, 'admin', '研发部门', '/pay/feeItem/14', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 10:23:54', 21);
INSERT INTO `sys_oper_log` VALUES (145, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"pay_deposit\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 11:05:50', 59);
INSERT INTO `sys_oper_log` VALUES (146, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"deposit\",\"className\":\"PayDeposit\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":73,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:05:50\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ResourceName\",\"columnComment\":\"资源名\",\"columnId\":74,\"columnName\":\"resource_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:05:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"resourceName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ResourceId\",\"columnComment\":\"资源id\",\"columnId\":75,\"columnName\":\"resource_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:05:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"resourceId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Block\",\"columnComment\":\"商圈\",\"columnId\":76,\"columnName\":\"block\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:05:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 11:06:14', 46);
INSERT INTO `sys_oper_log` VALUES (147, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"deposit\",\"className\":\"PayDeposit\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":73,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:05:50\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"updateTime\":\"2024-01-15 11:06:14\",\"usableColumn\":false},{\"capJavaField\":\"ResourceName\",\"columnComment\":\"资源名\",\"columnId\":74,\"columnName\":\"resource_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:05:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"resourceName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"updateTime\":\"2024-01-15 11:06:14\",\"usableColumn\":false},{\"capJavaField\":\"ResourceId\",\"columnComment\":\"资源id\",\"columnId\":75,\"columnName\":\"resource_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:05:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"resourceId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":6,\"updateBy\":\"\",\"updateTime\":\"2024-01-15 11:06:14\",\"usableColumn\":false},{\"capJavaField\":\"Block\",\"columnComment\":\"商圈\",\"columnId\":76,\"columnName\":\"block\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:05:50\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 11:06:55', 38);
INSERT INTO `sys_oper_log` VALUES (148, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"pay/deposit/index\",\"createTime\":\"2024-01-15 11:07:58\",\"icon\":\"clipboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1094,\"menuName\":\"押金管理\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1087,\"path\":\"deposit\",\"perms\":\"pay:deposit:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 11:09:45', 38);
INSERT INTO `sys_oper_log` VALUES (149, '押金管理', 1, 'com.leige.pay.controller.PayDepositController.add()', 'POST', 1, 'admin', '研发部门', '/pay/deposit/addDeposit', '127.0.0.1', '内网IP', '{\"amt\":3000,\"block\":1,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:28:26\",\"feeItemId\":8,\"feeItemName\":\"装修保证金\",\"feeUser\":\"张三\",\"id\":3,\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"resourceId\":1,\"resourceName\":\"JRG-B26-1-101\",\"state\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 11:28:26', 44);
INSERT INTO `sys_oper_log` VALUES (150, '押金管理-确认收费', 2, 'com.leige.pay.controller.PayDepositController.confirmPay()', 'POST', 1, 'admin', '研发部门', '/pay/deposit/confirmPay/3', '127.0.0.1', '内网IP', '3', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 11:34:43', 48);
INSERT INTO `sys_oper_log` VALUES (151, '押金管理-退费', 1, 'com.leige.pay.controller.PayDepositController.refundDeposit()', 'POST', 1, 'admin', '研发部门', '/pay/deposit/refundDeposit', '127.0.0.1', '内网IP', '{\"amt\":3000,\"block\":1,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 11:28:26\",\"feeItemId\":8,\"feeItemName\":\"装修保证金\",\"feeUser\":\"张三\",\"id\":3,\"operateTime\":\"2024-01-15\",\"operateUser\":\"admin\",\"params\":{},\"payNo\":\"\",\"payType\":\"cash\",\"refundNo\":\"\",\"refundType\":\"cash\",\"remark\":\"已退款\",\"resourceId\":1,\"resourceName\":\"JRG-B26-1-101\",\"state\":\"2\",\"updateBy\":\"admin\",\"updateTime\":\"2024-01-15 11:34:43\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 11:38:41', 32);
INSERT INTO `sys_oper_log` VALUES (152, '参数管理', 1, 'com.leige.web.controller.system.SysConfigController.add()', 'POST', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configKey\":\"pay.deposit.prefix.yj\",\"configName\":\"前缀-押金收费订单ID\",\"configType\":\"Y\",\"configValue\":\"DEPOSIT-\",\"createBy\":\"admin\",\"params\":{},\"remark\":\"前缀-押金收费订单ID\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 15:07:39', 10);
INSERT INTO `sys_oper_log` VALUES (153, '参数管理', 1, 'com.leige.web.controller.system.SysConfigController.add()', 'POST', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configKey\":\"refund.deposit.prefix.yj\",\"configName\":\"前缀-押金退费订单ID\",\"configType\":\"Y\",\"configValue\":\"DEPOSIT-REFUND\",\"createBy\":\"admin\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 15:08:12', 17);
INSERT INTO `sys_oper_log` VALUES (154, '参数管理', 2, 'com.leige.web.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configId\":8,\"configKey\":\"refund.deposit.prefix.yj\",\"configName\":\"前缀-押金退费订单ID\",\"configType\":\"Y\",\"configValue\":\"DEPOSIT-REFUND-\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 15:08:12\",\"params\":{},\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 15:08:19', 15);
INSERT INTO `sys_oper_log` VALUES (155, '押金管理', 1, 'com.leige.pay.controller.PayDepositController.add()', 'POST', 1, 'admin', '研发部门', '/pay/deposit/addDeposit', '127.0.0.1', '内网IP', '{\"amt\":2000,\"block\":1,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 15:11:22\",\"feeItemId\":13,\"feeItemName\":\"履约保证金\",\"feeUser\":\"李四\",\"id\":4,\"params\":{},\"payNo\":\"DEPOSIT-1746792171625480192\",\"payType\":\"cash\",\"remark\":\"无\",\"resourceId\":1,\"resourceName\":\"JRG-B26-1-101\",\"state\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 15:11:22', 90);
INSERT INTO `sys_oper_log` VALUES (156, '押金管理-确认收费', 2, 'com.leige.pay.controller.PayDepositController.confirmPay()', 'POST', 1, 'admin', '研发部门', '/pay/deposit/confirmPay/4', '127.0.0.1', '内网IP', '4', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 15:11:33', 16);
INSERT INTO `sys_oper_log` VALUES (157, '押金管理-退费', 1, 'com.leige.pay.controller.PayDepositController.refundDeposit()', 'POST', 1, 'admin', '研发部门', '/pay/deposit/refundDeposit', '127.0.0.1', '内网IP', '{\"amt\":2000,\"block\":1,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 15:11:22\",\"feeItemId\":13,\"feeItemName\":\"履约保证金\",\"feeUser\":\"李四\",\"id\":4,\"operateTime\":\"2024-01-15\",\"operateUser\":\"admin\",\"params\":{},\"payNo\":\"DEPOSIT-1746792171625480192\",\"payType\":\"cash\",\"refundNo\":\"\",\"refundType\":\"cash\",\"remark\":\"无\",\"resourceId\":1,\"resourceName\":\"JRG-B26-1-101\",\"state\":\"2\",\"updateBy\":\"admin\",\"updateTime\":\"2024-01-15 15:11:34\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 15:11:39', 10);
INSERT INTO `sys_oper_log` VALUES (158, '参数管理', 1, 'com.leige.web.controller.system.SysConfigController.add()', 'POST', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configKey\":\"pay.temp.prefix.ls\",\"configName\":\"前缀-临时收费订单ID\",\"configType\":\"Y\",\"configValue\":\"LS-PAY-\",\"createBy\":\"admin\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:05:36', 17);
INSERT INTO `sys_oper_log` VALUES (159, '参数管理', 1, 'com.leige.web.controller.system.SysConfigController.add()', 'POST', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configKey\":\"refund.temp.prefix.ls\",\"configName\":\"前缀-临时退费订单ID\",\"configType\":\"Y\",\"configValue\":\"LS-REFUND\",\"createBy\":\"admin\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:05:53', 13);
INSERT INTO `sys_oper_log` VALUES (160, '参数管理', 2, 'com.leige.web.controller.system.SysConfigController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configId\":10,\"configKey\":\"refund.temp.prefix.ls\",\"configName\":\"前缀-临时退费订单ID\",\"configType\":\"Y\",\"configValue\":\"LS-REFUND-\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:05:53\",\"params\":{},\"updateBy\":\"admin\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:05:59', 13);
INSERT INTO `sys_oper_log` VALUES (161, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"pay_temp\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:06:12', 76);
INSERT INTO `sys_oper_log` VALUES (162, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"temp\",\"className\":\"PayTemp\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":95,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:06:12\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ResourceName\",\"columnComment\":\"资源名\",\"columnId\":96,\"columnName\":\"resource_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:06:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"resourceName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ResourceId\",\"columnComment\":\"资源id\",\"columnId\":97,\"columnName\":\"resource_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:06:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"resourceId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":7,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Block\",\"columnComment\":\"商铺区域\",\"columnId\":98,\"columnName\":\"block\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:06:12\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:06:56', 44);
INSERT INTO `sys_oper_log` VALUES (163, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"pay/temp/index\",\"createTime\":\"2024-01-15 16:07:52\",\"icon\":\"component\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1100,\"menuName\":\"临时收费\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1087,\"path\":\"temp\",\"perms\":\"pay:temp:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:08:34', 23);
INSERT INTO `sys_oper_log` VALUES (164, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"pay/temp/index\",\"createTime\":\"2024-01-15 16:07:52\",\"icon\":\"component\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1100,\"menuName\":\"临时收费\",\"menuType\":\"C\",\"orderNum\":3,\"params\":{},\"parentId\":1087,\"path\":\"temp\",\"perms\":\"pay:temp:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:08:40', 14);
INSERT INTO `sys_oper_log` VALUES (165, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"pay/deposit/index\",\"createTime\":\"2024-01-15 11:07:58\",\"icon\":\"clipboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1094,\"menuName\":\"押金管理\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":1087,\"path\":\"deposit\",\"perms\":\"pay:deposit:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:08:44', 12);
INSERT INTO `sys_oper_log` VALUES (166, '临时收费', 1, 'com.leige.pay.controller.PayTempController.addTemp()', 'POST', 1, 'admin', '研发部门', '/pay/temp/addTemp', '127.0.0.1', '内网IP', '{\"amt\":1000,\"block\":1,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:15:43\",\"feeItemId\":9,\"feeItemName\":\"装修垃圾清运费\",\"feeUser\":\"张三\",\"id\":2,\"params\":{},\"payNo\":\"DEPOSIT-1746808367808704512\",\"payType\":\"cash\",\"resourceId\":1,\"resourceName\":\"JRG-B26-1-101\",\"state\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:15:43', 85);
INSERT INTO `sys_oper_log` VALUES (167, '临时收费-确认收费', 2, 'com.leige.pay.controller.PayTempController.confirmPay()', 'POST', 1, 'admin', '研发部门', '/pay/temp/confirmPay/2', '127.0.0.1', '内网IP', '2', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:15:52', 13);
INSERT INTO `sys_oper_log` VALUES (168, '押金管理-退费', 2, 'com.leige.pay.controller.PayTempController.refundTemp()', 'POST', 1, 'admin', '研发部门', '/pay/temp/refundTemp', '127.0.0.1', '内网IP', '{\"amt\":1000,\"block\":1,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:15:44\",\"feeItemId\":9,\"feeItemName\":\"装修垃圾清运费\",\"feeUser\":\"张三\",\"id\":2,\"operateTime\":\"2024-01-15\",\"operateUser\":\"admin\",\"params\":{},\"payNo\":\"DEPOSIT-1746808367808704512\",\"payType\":\"cash\",\"refundNo\":\"\",\"refundType\":\"cash\",\"remark\":\"FQ\",\"resourceId\":1,\"resourceName\":\"JRG-B26-1-101\",\"state\":\"2\",\"updateBy\":\"admin\",\"updateTime\":\"2024-01-15 16:15:52\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:16:29', 10);
INSERT INTO `sys_oper_log` VALUES (169, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"pay_prestore_account,pay_prestore\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:25:41', 89);
INSERT INTO `sys_oper_log` VALUES (170, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"prestore\",\"className\":\"PayPrestore\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":117,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:25:41\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FeeUserId\",\"columnComment\":\"客户ID\",\"columnId\":118,\"columnName\":\"fee_user_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:25:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"feeUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FeeUserName\",\"columnComment\":\"客户姓名\",\"columnId\":119,\"columnName\":\"fee_user_name\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:25:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"feeUserName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":8,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Amt\",\"columnComment\":\"发生金额\",\"columnId\":120,\"columnName\":\"amt\",\"columnType\":\"decimal(10,2)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:25:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequire', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:30:37', 35);
INSERT INTO `sys_oper_log` VALUES (171, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"account\",\"className\":\"PayPrestoreAccount\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":130,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:25:41\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FeeUserId\",\"columnComment\":\"业主ID\",\"columnId\":131,\"columnName\":\"fee_user_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:25:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"feeUserId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FeeUserName\",\"columnComment\":\"业主名称\",\"columnId\":132,\"columnName\":\"fee_user_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:25:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"feeUserName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":9,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Amt\",\"columnComment\":\"总金额\",\"columnId\":133,\"columnName\":\"amt\",\"columnType\":\"decimal(10,2)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:25:41\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isR', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:31:07', 26);
INSERT INTO `sys_oper_log` VALUES (172, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"pay/prestore/index\",\"createTime\":\"2024-01-15 16:33:02\",\"icon\":\"clipboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1106,\"menuName\":\"费用预存\",\"menuType\":\"C\",\"orderNum\":4,\"params\":{},\"parentId\":1087,\"path\":\"prestore\",\"perms\":\"pay:prestore:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:36:42', 33);
INSERT INTO `sys_oper_log` VALUES (173, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createTime\":\"2024-01-15 16:39:07\",\"feeUserId\":1,\"feeUserName\":\"李四\",\"id\":57,\"params\":{},\"payType\":\"cash\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:39:07', 29);
INSERT INTO `sys_oper_log` VALUES (174, '参数管理', 1, 'com.leige.web.controller.system.SysConfigController.add()', 'POST', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configKey\":\"pay.store.prefix.yc\",\"configName\":\"前缀-费用预存添加ID\",\"configType\":\"Y\",\"configValue\":\"YC-\",\"createBy\":\"admin\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:43:51', 11);
INSERT INTO `sys_oper_log` VALUES (175, '参数管理', 1, 'com.leige.web.controller.system.SysConfigController.add()', 'POST', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configKey\":\"refund.store.prefix.tf\",\"configName\":\"前缀-费用预存退费ID\",\"configType\":\"Y\",\"configValue\":\"TF-\",\"createBy\":\"admin\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:44:07', 7);
INSERT INTO `sys_oper_log` VALUES (176, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:47:02\",\"feeUserId\":1,\"feeUserName\":\"李四\",\"orderNo\":\"YC-1746816250164244480\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"pay\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'state\' at row 1\r\n### The error may exist in file [D:\\course\\45-智慧物业项目\\代码\\pms\\pms-pay\\target\\classes\\mapper\\pay\\PayPrestoreMapper.xml]\r\n### The error may involve com.leige.pay.mapper.PayPrestoreMapper.insertPayPrestore-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pay_prestore          ( fee_user_id,             fee_user_name,             amt,             pay_type,                          state,             remark,             order_no,             create_time,             create_by )           values ( ?,             ?,             ?,             ?,                          ?,             ?,             ?,             ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'state\' at row 1\n; Data truncation: Data too long for column \'state\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'state\' at row 1', '2024-01-15 16:47:03', 116);
INSERT INTO `sys_oper_log` VALUES (177, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:47:06\",\"feeUserId\":1,\"feeUserName\":\"李四\",\"orderNo\":\"YC-1746816267008569344\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"pay\"}', NULL, 1, '\r\n### Error updating database.  Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'state\' at row 1\r\n### The error may exist in file [D:\\course\\45-智慧物业项目\\代码\\pms\\pms-pay\\target\\classes\\mapper\\pay\\PayPrestoreMapper.xml]\r\n### The error may involve com.leige.pay.mapper.PayPrestoreMapper.insertPayPrestore-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into pay_prestore          ( fee_user_id,             fee_user_name,             amt,             pay_type,                          state,             remark,             order_no,             create_time,             create_by )           values ( ?,             ?,             ?,             ?,                          ?,             ?,             ?,             ?,             ? )\r\n### Cause: com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'state\' at row 1\n; Data truncation: Data too long for column \'state\' at row 1; nested exception is com.mysql.cj.jdbc.exceptions.MysqlDataTruncation: Data truncation: Data too long for column \'state\' at row 1', '2024-01-15 16:47:07', 5);
INSERT INTO `sys_oper_log` VALUES (178, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:47:47\",\"feeUserId\":1,\"feeUserName\":\"李四\",\"id\":58,\"orderNo\":\"YC-1746816435942551552\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:47:47', 15);
INSERT INTO `sys_oper_log` VALUES (179, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":1000,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 16:49:13\",\"feeUserId\":1,\"feeUserName\":\"李四\",\"id\":59,\"orderNo\":\"YC-1746816797478969344\",\"params\":{},\"payType\":\"cash\",\"remark\":\"11\",\"state\":\"0\",\"type\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:49:13', 73);
INSERT INTO `sys_oper_log` VALUES (180, '费用预存确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmPay/59', '127.0.0.1', '内网IP', '59', NULL, 1, '当前单据状态不是【订单创建】不能进行确认', '2024-01-15 16:59:43', 19);
INSERT INTO `sys_oper_log` VALUES (181, '费用预存确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmPay/59', '127.0.0.1', '内网IP', '59', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 16:59:54', 33);
INSERT INTO `sys_oper_log` VALUES (182, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 17:00:36\",\"feeUserId\":1,\"feeUserName\":\"李四\",\"id\":60,\"orderNo\":\"YC-1746819661857259520\",\"params\":{},\"payType\":\"cash\",\"state\":\"0\",\"type\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 17:00:36', 61);
INSERT INTO `sys_oper_log` VALUES (183, '费用预存确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmPay/60', '127.0.0.1', '内网IP', '60', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 17:00:56', 19);
INSERT INTO `sys_oper_log` VALUES (184, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 17:19:23\",\"feeUserId\":1,\"feeUserName\":\"李四\",\"orderNo\":\"TF-1746824387709562880\",\"params\":{},\"payType\":\"cash\",\"remark\":\"1111\",\"state\":\"0\",\"type\":\"refund\"}', NULL, 1, '业主账号金额不足', '2024-01-15 17:19:23', 60);
INSERT INTO `sys_oper_log` VALUES (185, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-15 17:19:31\",\"feeUserId\":1,\"feeUserName\":\"李四\",\"id\":61,\"orderNo\":\"TF-1746824423818326016\",\"params\":{},\"payType\":\"cash\",\"remark\":\"1111\",\"state\":\"0\",\"type\":\"refund\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 17:19:31', 22);
INSERT INTO `sys_oper_log` VALUES (186, '费用退还确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmRefund/61', '127.0.0.1', '内网IP', '61', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-15 17:19:45', 17);
INSERT INTO `sys_oper_log` VALUES (187, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:10:00\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":62,\"orderNo\":\"YC-1747063618071666688\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 09:10:00', 69);
INSERT INTO `sys_oper_log` VALUES (188, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:17:35\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":63,\"orderNo\":\"YC-1747065528069627904\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 09:17:35', 5);
INSERT INTO `sys_oper_log` VALUES (189, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:19:07\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":64,\"orderNo\":\"YC-1747065914285309952\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:19:07\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":64,\"orderNo\":\"YC-1747065914285309952\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"pay\"}}', 0, NULL, '2024-01-16 09:19:07', 86);
INSERT INTO `sys_oper_log` VALUES (190, '费用预存确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmPay/64', '127.0.0.1', '内网IP', '64', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 09:19:10', 37);
INSERT INTO `sys_oper_log` VALUES (191, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:19:30\",\"feeUserId\":2,\"feeUserName\":\"新东方业主\",\"id\":65,\"orderNo\":\"YC-1747066010049658880\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:19:30\",\"feeUserId\":2,\"feeUserName\":\"新东方业主\",\"id\":65,\"orderNo\":\"YC-1747066010049658880\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"pay\"}}', 0, NULL, '2024-01-16 09:19:30', 12);
INSERT INTO `sys_oper_log` VALUES (192, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:23:24\",\"feeUserId\":2,\"feeUserName\":\"新东方业主\",\"id\":66,\"orderNo\":\"YC-1747066990820556800\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":10000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:23:24\",\"feeUserId\":2,\"feeUserName\":\"新东方业主\",\"id\":66,\"orderNo\":\"YC-1747066990820556800\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"pay\"}}', 0, NULL, '2024-01-16 09:23:24', 87);
INSERT INTO `sys_oper_log` VALUES (193, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:33:58\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":67,\"orderNo\":\"TF-1747069651255021568\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"refund\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:33:58\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":67,\"orderNo\":\"TF-1747069651255021568\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"refund\"}}', 0, NULL, '2024-01-16 09:33:58', 87);
INSERT INTO `sys_oper_log` VALUES (194, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:34:45\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":68,\"orderNo\":\"TF-1747069846889943040\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"refund\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:34:45\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":68,\"orderNo\":\"TF-1747069846889943040\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"refund\"}}', 0, NULL, '2024-01-16 09:34:45', 15);
INSERT INTO `sys_oper_log` VALUES (195, '费用退还确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmRefund/68', '127.0.0.1', '内网IP', '68', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 09:34:49', 21);
INSERT INTO `sys_oper_log` VALUES (196, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:35:14\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":69,\"orderNo\":\"TF-1747069970533830656\",\"params\":{},\"payType\":\"cash\",\"remark\":\"111\",\"state\":\"0\",\"type\":\"refund\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:35:14\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":69,\"orderNo\":\"TF-1747069970533830656\",\"params\":{},\"payType\":\"cash\",\"remark\":\"111\",\"state\":\"0\",\"type\":\"refund\"}}', 0, NULL, '2024-01-16 09:35:14', 6);
INSERT INTO `sys_oper_log` VALUES (197, '费用退还确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmRefund/69', '127.0.0.1', '内网IP', '69', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 09:35:20', 23);
INSERT INTO `sys_oper_log` VALUES (198, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:39:39\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":70,\"orderNo\":\"TF-1747071082682896384\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"refund\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 09:39:39\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":70,\"orderNo\":\"TF-1747071082682896384\",\"params\":{},\"payType\":\"cash\",\"remark\":\"无\",\"state\":\"0\",\"type\":\"refund\"}}', 0, NULL, '2024-01-16 09:39:39', 15);
INSERT INTO `sys_oper_log` VALUES (199, '费用退还确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmRefund/70', '127.0.0.1', '内网IP', '70', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 09:39:41', 20);
INSERT INTO `sys_oper_log` VALUES (200, '预存--添加', 1, 'com.leige.pay.controller.PayPrestoreController.addPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addPay', '127.0.0.1', '内网IP', '{\"amt\":1000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 10:34:29\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":71,\"orderNo\":\"YC-1747084881750122496\",\"params\":{},\"payType\":\"cash\",\"remark\":\"fq \",\"state\":\"0\",\"type\":\"pay\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":1000,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 10:34:29\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":71,\"orderNo\":\"YC-1747084881750122496\",\"params\":{},\"payType\":\"cash\",\"remark\":\"fq \",\"state\":\"0\",\"type\":\"pay\"}}', 0, NULL, '2024-01-16 10:34:29', 78);
INSERT INTO `sys_oper_log` VALUES (201, '费用预存确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmPay()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmPay/71', '127.0.0.1', '内网IP', '71', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 10:34:42', 22);
INSERT INTO `sys_oper_log` VALUES (202, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 10:38:01\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":72,\"orderNo\":\"TF-1747085768375656448\",\"params\":{},\"payType\":\"cash\",\"remark\":\"q\",\"state\":\"0\",\"type\":\"refund\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 10:38:01\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":72,\"orderNo\":\"TF-1747085768375656448\",\"params\":{},\"payType\":\"cash\",\"remark\":\"q\",\"state\":\"0\",\"type\":\"refund\"}}', 0, NULL, '2024-01-16 10:38:01', 5);
INSERT INTO `sys_oper_log` VALUES (203, '费用退还确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmRefund/72', '127.0.0.1', '内网IP', '72', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 10:38:14', 11);
INSERT INTO `sys_oper_log` VALUES (204, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 10:39:18\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":73,\"orderNo\":\"TF-1747086092251422720\",\"params\":{},\"payType\":\"cash\",\"remark\":\"11\",\"state\":\"0\",\"type\":\"refund\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 10:39:18\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":73,\"orderNo\":\"TF-1747086092251422720\",\"params\":{},\"payType\":\"cash\",\"remark\":\"11\",\"state\":\"0\",\"type\":\"refund\"}}', 0, NULL, '2024-01-16 10:39:18', 7);
INSERT INTO `sys_oper_log` VALUES (205, '费用退还确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmRefund/73', '127.0.0.1', '内网IP', '73', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 10:39:19', 7);
INSERT INTO `sys_oper_log` VALUES (206, '预存', 1, 'com.leige.pay.controller.PayPrestoreController.addRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/addRefund', '127.0.0.1', '内网IP', '{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 10:39:28\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":74,\"orderNo\":\"TF-1747086135087849472\",\"params\":{},\"payType\":\"cash\",\"remark\":\"111\",\"state\":\"0\",\"type\":\"refund\"}', '{\"msg\":\"操作成功\",\"code\":200,\"data\":{\"amt\":100,\"createBy\":\"admin\",\"createTime\":\"2024-01-16 10:39:28\",\"feeUserId\":5,\"feeUserName\":\"雷哥\",\"id\":74,\"orderNo\":\"TF-1747086135087849472\",\"params\":{},\"payType\":\"cash\",\"remark\":\"111\",\"state\":\"0\",\"type\":\"refund\"}}', 0, NULL, '2024-01-16 10:39:28', 14);
INSERT INTO `sys_oper_log` VALUES (207, '费用退还确定', 1, 'com.leige.pay.controller.PayPrestoreController.confirmRefund()', 'POST', 1, 'admin', '研发部门', '/pay/prestore/confirmRefund/74', '127.0.0.1', '内网IP', '74', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 10:39:36', 13);
INSERT INTO `sys_oper_log` VALUES (208, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"pay_fee_setting\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 14:32:10', 35);
INSERT INTO `sys_oper_log` VALUES (209, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"setting\",\"className\":\"PayFeeSetting\",\"columns\":[{\"capJavaField\":\"FeeItemId\",\"columnComment\":\"收费项ID\",\"columnId\":138,\"columnName\":\"fee_item_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 14:32:10\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"feeItemId\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Type\",\"columnComment\":\"出租还是出售默认项(rented/sale)\",\"columnId\":139,\"columnName\":\"type\",\"columnType\":\"varchar(10)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 14:32:10\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"select\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"type\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":10,\"updateBy\":\"\",\"usableColumn\":false}],\"crud\":true,\"functionAuthor\":\"leige\",\"functionName\":\"默认收费项\",\"genPath\":\"/\",\"genType\":\"0\",\"moduleName\":\"pay\",\"options\":\"{\\\"parentMenuId\\\":1087}\",\"packageName\":\"com.leige.pay\",\"params\":{\"parentMenuId\":1087},\"parentMenuId\":\"1087\",\"sub\":false,\"tableComment\":\"默认收费项\",\"tableId\":10,\"tableName\":\"pay_fee_setting\",\"tplCategory\":\"crud\",\"tplWebType\":\"element-ui\",\"tree\":false}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 14:32:34', 17);
INSERT INTO `sys_oper_log` VALUES (210, '默认收费项管理', 3, 'com.leige.pay.controller.PayFeeItemController.delDefaultPayFeeItem()', 'DELETE', 1, 'admin', '研发部门', '/pay/feeItem/delDefaultPayFeeItem/3/rented', '127.0.0.1', '内网IP', '{}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 15:56:34', 17);
INSERT INTO `sys_oper_log` VALUES (211, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"pay_contract_fee,pay_contract\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 16:17:59', 109);
INSERT INTO `sys_oper_log` VALUES (212, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"contract\",\"className\":\"PayContract\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":140,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Code\",\"columnComment\":\"合同编号HT202303091212125612\",\"columnId\":141,\"columnName\":\"code\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"code\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"HouseId\",\"columnComment\":\"商铺ID\",\"columnId\":142,\"columnName\":\"house_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"houseId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":11,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"HouseName\",\"columnComment\":\"商铺完整编号\",\"columnId\":143,\"columnName\":\"house_name\",\"columnType\":\"varchar(255)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRe', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 16:18:46', 39);
INSERT INTO `sys_oper_log` VALUES (213, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"fee\",\"className\":\"PayContractFee\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":159,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"FeeItemId\",\"columnComment\":\"收费项id\",\"columnId\":160,\"columnName\":\"fee_item_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"feeItemId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ContractId\",\"columnComment\":\"合同ID\",\"columnId\":161,\"columnName\":\"contract_id\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"contractId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"BeginDate\",\"columnComment\":\"计费开始时间\",\"columnId\":162,\"columnName\":\"begin_date\",\"columnType\":\"date\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 16:19:02', 31);
INSERT INTO `sys_oper_log` VALUES (214, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"fee\",\"className\":\"PayContractFee\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"主键\",\"columnId\":159,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"updateTime\":\"2024-01-16 16:19:02\",\"usableColumn\":false},{\"capJavaField\":\"FeeItemId\",\"columnComment\":\"收费项id\",\"columnId\":160,\"columnName\":\"fee_item_id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"feeItemId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":2,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"updateTime\":\"2024-01-16 16:19:02\",\"usableColumn\":false},{\"capJavaField\":\"ContractId\",\"columnComment\":\"合同ID\",\"columnId\":161,\"columnName\":\"contract_id\",\"columnType\":\"varchar(50)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"1\",\"javaField\":\"contractId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":true,\"sort\":3,\"superColumn\":false,\"tableId\":12,\"updateBy\":\"\",\"updateTime\":\"2024-01-16 16:19:02\",\"usableColumn\":false},{\"capJavaField\":\"BeginDate\",\"columnComment\":\"计费开始时间\",\"columnId\":162,\"columnName\":\"begin_date\",\"columnType\":\"date\",\"createBy\":\"admin\",\"createTime\":\"2024-01-16 16:17:59\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 16:19:11', 19);
INSERT INTO `sys_oper_log` VALUES (215, '参数管理', 1, 'com.leige.web.controller.system.SysConfigController.add()', 'POST', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configKey\":\"pay.contract.prefix.ht\",\"configName\":\"前缀-合同ID\",\"configType\":\"Y\",\"configValue\":\"TH-\",\"createBy\":\"admin\",\"params\":{},\"remark\":\"前缀-合同ID\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 16:44:37', 18);
INSERT INTO `sys_oper_log` VALUES (216, '出租出售合同', 1, 'com.leige.pay.controller.PayContractController.addContract()', 'POST', 1, 'admin', '研发部门', '/pay/contract/addContract', '127.0.0.1', '内网IP', '{\"beginDate\":\"2024-01-01 00:00:00\",\"contractFeeIds\":[1,2,3,4,5,6,7],\"contractType\":\"rented\",\"houseId\":2,\"houseName\":\"JRG-B26-1-102\",\"ownerCompany\":\"雷欧教育\",\"ownerId\":5,\"ownerName\":\"雷哥\",\"period\":\"36\",\"rentFee\":45000,\"userTrade\":\"IT\",\"userTradeDetail\":\"JP\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-16 17:05:07', 115);
INSERT INTO `sys_oper_log` VALUES (217, '出租出售合同', 1, 'com.leige.pay.controller.PayContractController.addContract()', 'POST', 1, 'admin', '研发部门', '/pay/contract/addContract', '127.0.0.1', '内网IP', '{\"beginDate\":\"2024-01-01 00:00:00\",\"contractFeeIds\":[2,4,5,3,6],\"contractType\":\"sale\",\"houseId\":3,\"houseName\":\"JRG-B26-1-103\",\"ownerCompany\":\"雷欧教育\",\"ownerId\":5,\"ownerName\":\"雷哥\",\"rentFee\":9000000,\"userTrade\":\"IT\",\"userTradeDetail\":\"IT\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-18 08:40:36', 101);
INSERT INTO `sys_oper_log` VALUES (218, '菜单管理', 1, 'com.leige.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"撤销合同\",\"menuType\":\"F\",\"orderNum\":6,\"params\":{},\"parentId\":1112,\"perms\":\"pay:contract:cancel\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-18 09:45:44', 31);
INSERT INTO `sys_oper_log` VALUES (219, '出租出售合同', 1, 'com.leige.pay.controller.PayContractController.addContract()', 'POST', 1, 'admin', '研发部门', '/pay/contract/addContract', '127.0.0.1', '内网IP', '{\"beginDate\":\"2024-01-01 00:00:00\",\"contractFeeIds\":[1,2,3,4,5,6,7],\"contractType\":\"rented\",\"houseId\":2,\"houseName\":\"JRG-B26-1-102\",\"ownerCompany\":\"雷欧教育\",\"ownerId\":5,\"ownerName\":\"雷哥\",\"period\":\"36\",\"rentFee\":45000,\"userTrade\":\"IT\",\"userTradeDetail\":\"IT\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-18 09:58:58', 122);
INSERT INTO `sys_oper_log` VALUES (220, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"pay_order\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-18 14:18:04', 90);
INSERT INTO `sys_oper_log` VALUES (221, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"order\",\"className\":\"PayOrder\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"ID\",\"columnId\":170,\"columnName\":\"id\",\"columnType\":\"bigint(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:18:04\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":true,\"insert\":true,\"isIncrement\":\"1\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"Long\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OrderId\",\"columnComment\":\"订单号\",\"columnId\":171,\"columnName\":\"order_id\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:18:04\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"orderId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ItemName\",\"columnComment\":\"收费项目名\",\"columnId\":172,\"columnName\":\"item_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:18:04\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"itemName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":13,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"BeginTime\",\"columnComment\":\"起收时间\",\"columnId\":173,\"columnName\":\"begin_time\",\"columnType\":\"datetime\",\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:18:04\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"datetime\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-18 14:18:45', 32);
INSERT INTO `sys_oper_log` VALUES (222, '商铺管理', 2, 'com.leige.asset.controller.AssetHouseController.edit()', 'PUT', 1, 'admin', '研发部门', '/asset/house', '127.0.0.1', '内网IP', '{\"blockId\":1,\"buildingId\":1,\"buildingSquare\":200,\"code\":\"102\",\"createBy\":\"admin\",\"createTime\":\"2023-03-06 16:38:13\",\"floor\":\"1\",\"id\":2,\"name\":\"JRG-B26-1-102\",\"ownerId\":5,\"params\":{},\"rentFee\":45000,\"state\":\"rented\",\"stateCompany\":\"雷欧教育\",\"stateEndTime\":\"2027-01-01\",\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 16:55:49\",\"useSquare\":180}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-18 16:55:50', 31);
INSERT INTO `sys_oper_log` VALUES (223, '代码生成', 6, 'com.leige.generator.controller.GenController.importTableSave()', 'POST', 1, 'admin', '研发部门', '/tool/gen/importTable', '127.0.0.1', '内网IP', '{\"tables\":\"pay_trade_order_item,pay_trade_order\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 08:59:57', 91);
INSERT INTO `sys_oper_log` VALUES (224, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"order\",\"className\":\"PayTradeOrder\",\"columns\":[{\"capJavaField\":\"Id\",\"columnComment\":\"支付订单号\",\"columnId\":187,\"columnName\":\"id\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-19 08:59:57\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"id\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OwnerId\",\"columnComment\":\"业主ID\",\"columnId\":188,\"columnName\":\"owner_id\",\"columnType\":\"bigint(11)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-19 08:59:57\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"ownerId\",\"javaType\":\"Long\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"OwnerName\",\"columnComment\":\"业主姓名\",\"columnId\":189,\"columnName\":\"owner_name\",\"columnType\":\"varchar(20)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-19 08:59:57\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"ownerName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":14,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"AppId\",\"columnComment\":\"应用ID\",\"columnId\":190,\"columnName\":\"app_id\",\"columnType\":\"varchar(64)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-19 08:59:57\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 09:00:33', 52);
INSERT INTO `sys_oper_log` VALUES (225, '代码生成', 2, 'com.leige.generator.controller.GenController.editSave()', 'PUT', 1, 'admin', '研发部门', '/tool/gen', '127.0.0.1', '内网IP', '{\"businessName\":\"item\",\"className\":\"PayTradeOrderItem\",\"columns\":[{\"capJavaField\":\"OrderId\",\"columnComment\":\"pay_order里面的order_id\",\"columnId\":208,\"columnName\":\"order_id\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-19 08:59:57\",\"dictType\":\"\",\"edit\":false,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isPk\":\"1\",\"isRequired\":\"0\",\"javaField\":\"orderId\",\"javaType\":\"String\",\"list\":false,\"params\":{},\"pk\":true,\"query\":false,\"queryType\":\"EQ\",\"required\":false,\"sort\":1,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"TradeId\",\"columnComment\":\"订单表的ID\",\"columnId\":209,\"columnName\":\"trade_id\",\"columnType\":\"varchar(30)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-19 08:59:57\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"tradeId\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"EQ\",\"required\":false,\"sort\":2,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"ItemName\",\"columnComment\":\"收费项目名\",\"columnId\":210,\"columnName\":\"item_name\",\"columnType\":\"varchar(100)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-19 08:59:57\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\",\"isPk\":\"0\",\"isQuery\":\"1\",\"isRequired\":\"0\",\"javaField\":\"itemName\",\"javaType\":\"String\",\"list\":true,\"params\":{},\"pk\":false,\"query\":true,\"queryType\":\"LIKE\",\"required\":false,\"sort\":3,\"superColumn\":false,\"tableId\":15,\"updateBy\":\"\",\"usableColumn\":false},{\"capJavaField\":\"Price\",\"columnComment\":\"单价\",\"columnId\":211,\"columnName\":\"price\",\"columnType\":\"decimal(10,2)\",\"createBy\":\"admin\",\"createTime\":\"2024-01-19 08:59:57\",\"dictType\":\"\",\"edit\":true,\"htmlType\":\"input\",\"increment\":false,\"insert\":true,\"isEdit\":\"1\",\"isIncrement\":\"0\",\"isInsert\":\"1\",\"isList\":\"1\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 09:00:49', 19);
INSERT INTO `sys_oper_log` VALUES (226, '参数管理', 1, 'com.leige.web.controller.system.SysConfigController.add()', 'POST', 1, 'admin', '研发部门', '/system/config', '127.0.0.1', '内网IP', '{\"configKey\":\"pay.trade.prefix.trade\",\"configName\":\"前缀-支付订单ID\",\"configType\":\"Y\",\"configValue\":\"OD-\",\"createBy\":\"admin\",\"params\":{}}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 09:21:03', 9);
INSERT INTO `sys_oper_log` VALUES (227, '字典数据', 1, 'com.leige.web.controller.system.SysDictDataController.add()', 'POST', 1, 'admin', '研发部门', '/system/dict/data', '127.0.0.1', '内网IP', '{\"createBy\":\"admin\",\"default\":false,\"dictLabel\":\"代扣\",\"dictSort\":3,\"dictType\":\"fee_prestore_type_options\",\"dictValue\":\"withhold\",\"listClass\":\"danger\",\"params\":{},\"remark\":\"代扣\",\"status\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 09:22:13', 11);
INSERT INTO `sys_oper_log` VALUES (228, '收银台-保存订单', 1, 'com.leige.pay.controller.PayTradeOrderController.addPayTradeOrder()', 'POST', 1, 'admin', '研发部门', '/pay/order/addPayTradeOrder', '127.0.0.1', '内网IP', '{\"houseId\":2,\"ownerId\":5,\"ownerName\":\"雷哥\",\"payOrders\":[{\"amt\":2400,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:55:40\",\"endTime\":\"2024-04-01\",\"houseId\":2,\"id\":1,\"itemName\":\"空调使用费\",\"num\":3,\"orderId\":\"1747875383839768576\",\"params\":{},\"payState\":\"0\",\"price\":800,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:55:40\"},{\"amt\":100,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:56:48\",\"endTime\":\"2024-02-01\",\"houseId\":2,\"id\":2,\"itemName\":\"公共区域水费\",\"num\":1,\"orderId\":\"1747875669786443776\",\"params\":{},\"payState\":\"0\",\"price\":100,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:56:48\"}],\"payType\":\"cash\",\"receivableAmount\":2500,\"withholdAmount\":0,\"yesNo\":\"N\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 09:52:34', 135);
INSERT INTO `sys_oper_log` VALUES (229, '收银台-保存订单', 1, 'com.leige.pay.controller.PayTradeOrderController.addPayTradeOrder()', 'POST', 1, 'admin', '研发部门', '/pay/order/addPayTradeOrder', '127.0.0.1', '内网IP', '{\"houseId\":2,\"ownerId\":5,\"ownerName\":\"雷哥\",\"payOrders\":[{\"amt\":200,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:56:48\",\"endTime\":\"2024-02-01\",\"houseId\":2,\"id\":4,\"itemName\":\"维修服务费\",\"num\":1,\"orderId\":\"1747875669824192512\",\"params\":{},\"payState\":\"0\",\"price\":200,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:56:48\"}],\"payType\":\"cash\",\"receivableAmount\":0,\"withholdAmount\":200,\"yesNo\":\"Y\"}', NULL, 1, '业主预存金额不足', '2024-01-19 09:58:44', 96);
INSERT INTO `sys_oper_log` VALUES (230, '收银台-保存订单', 1, 'com.leige.pay.controller.PayTradeOrderController.addPayTradeOrder()', 'POST', 1, 'admin', '研发部门', '/pay/order/addPayTradeOrder', '127.0.0.1', '内网IP', '{\"houseId\":2,\"ownerId\":5,\"ownerName\":\"雷哥\",\"payOrders\":[{\"amt\":200,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:56:48\",\"endTime\":\"2024-02-01\",\"houseId\":2,\"id\":4,\"itemName\":\"维修服务费\",\"num\":1,\"orderId\":\"1747875669824192512\",\"params\":{},\"payState\":\"0\",\"price\":200,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:56:48\"}],\"payType\":\"cash\",\"receivableAmount\":0,\"withholdAmount\":200,\"yesNo\":\"Y\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 10:00:29', 134);
INSERT INTO `sys_oper_log` VALUES (231, '收银台-保存订单', 1, 'com.leige.pay.controller.PayTradeOrderController.addPayTradeOrder()', 'POST', 1, 'admin', '研发部门', '/pay/order/addPayTradeOrder', '127.0.0.1', '内网IP', '{\"houseId\":2,\"ownerId\":5,\"ownerName\":\"雷哥\",\"payOrders\":[{\"amt\":200,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:56:48\",\"endTime\":\"2024-02-01\",\"houseId\":2,\"id\":6,\"itemName\":\"公共区域电费\",\"num\":1,\"orderId\":\"1747875669849358336\",\"params\":{},\"payState\":\"0\",\"price\":200,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:56:48\"}],\"payType\":\"cash\",\"receivableAmount\":0,\"withholdAmount\":0,\"yesNo\":\"Y\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 10:01:29', 29);
INSERT INTO `sys_oper_log` VALUES (232, '收银台-保存订单', 1, 'com.leige.pay.controller.PayTradeOrderController.addPayTradeOrder()', 'POST', 1, 'admin', '研发部门', '/pay/order/addPayTradeOrder', '127.0.0.1', '内网IP', '{\"houseId\":2,\"ownerId\":5,\"ownerName\":\"雷哥\",\"payOrders\":[{\"amt\":2400,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:55:40\",\"endTime\":\"2024-04-01\",\"houseId\":2,\"id\":1,\"itemName\":\"空调使用费\",\"num\":3,\"orderId\":\"1747875383839768576\",\"params\":{},\"payState\":\"0\",\"price\":800,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:55:40\"},{\"amt\":100,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:56:48\",\"endTime\":\"2024-02-01\",\"houseId\":2,\"id\":2,\"itemName\":\"公共区域水费\",\"num\":1,\"orderId\":\"1747875669786443776\",\"params\":{},\"payState\":\"0\",\"price\":100,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:56:48\"}],\"payType\":\"cash\",\"receivableAmount\":2500,\"withholdAmount\":0,\"yesNo\":\"N\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 10:04:18', 120);
INSERT INTO `sys_oper_log` VALUES (233, '收银台-保存订单', 1, 'com.leige.pay.controller.PayTradeOrderController.addPayTradeOrder()', 'POST', 1, 'admin', '研发部门', '/pay/order/addPayTradeOrder', '127.0.0.1', '内网IP', '{\"houseId\":2,\"ownerId\":5,\"ownerName\":\"雷哥\",\"payOrders\":[{\"amt\":200,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:56:48\",\"endTime\":\"2024-02-01\",\"houseId\":2,\"id\":4,\"itemName\":\"维修服务费\",\"num\":1,\"orderId\":\"1747875669824192512\",\"params\":{},\"payState\":\"0\",\"price\":200,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:56:48\"}],\"payType\":\"cash\",\"receivableAmount\":0,\"withholdAmount\":200,\"yesNo\":\"Y\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 10:04:52', 36);
INSERT INTO `sys_oper_log` VALUES (234, '收银台-保存订单', 1, 'com.leige.pay.controller.PayTradeOrderController.addPayTradeOrder()', 'POST', 1, 'admin', '研发部门', '/pay/order/addPayTradeOrder', '127.0.0.1', '内网IP', '{\"houseId\":2,\"ownerId\":5,\"ownerName\":\"雷哥\",\"payOrders\":[{\"amt\":12000,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:56:48\",\"endTime\":\"2024-04-01\",\"houseId\":2,\"id\":5,\"itemName\":\"物业费\",\"num\":3,\"orderId\":\"1747875669840969728\",\"params\":{},\"payState\":\"0\",\"price\":20,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:56:48\"},{\"amt\":200,\"beginTime\":\"2024-01-01\",\"contractId\":3,\"createBy\":\"admin\",\"createTime\":\"2024-01-18 14:56:48\",\"endTime\":\"2024-02-01\",\"houseId\":2,\"id\":6,\"itemName\":\"公共区域电费\",\"num\":1,\"orderId\":\"1747875669849358336\",\"params\":{},\"payState\":\"0\",\"price\":200,\"updateBy\":\"admin\",\"updateTime\":\"2024-01-18 14:56:48\"}],\"payType\":\"aliPay\",\"receivableAmount\":12200,\"withholdAmount\":0,\"yesNo\":\"N\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-19 11:43:02', 121);
INSERT INTO `sys_oper_log` VALUES (235, '用户管理', 5, 'com.leige.web.controller.system.SysUserController.export()', 'POST', 1, 'admin', '研发部门', '/system/user/export', '127.0.0.1', '内网IP', '{\"pageSize\":\"10\",\"pageNum\":\"1\"}', NULL, 0, NULL, '2024-01-20 14:09:06', 605);
INSERT INTO `sys_oper_log` VALUES (236, '支付订单', 5, 'com.leige.pay.controller.PayTradeOrderController.export()', 'POST', 1, 'admin', '研发部门', '/pay/order/exportTradeOrder/OD-1748189294505971712', '127.0.0.1', '内网IP', '\"OD-1748189294505971712\"', NULL, 1, 'Cannot invoke \"org.apache.poi.xssf.usermodel.XSSFWorkbook.write(java.io.OutputStream)\" because \"workbook\" is null', '2024-01-22 09:03:07', 37);
INSERT INTO `sys_oper_log` VALUES (237, '支付订单', 5, 'com.leige.pay.controller.PayTradeOrderController.export()', 'POST', 1, 'admin', '研发部门', '/pay/order/exportTradeOrder/OD-1748189294505971712', '127.0.0.1', '内网IP', '\"OD-1748189294505971712\"', NULL, 0, NULL, '2024-01-22 09:05:06', 596);
INSERT INTO `sys_oper_log` VALUES (238, '支付订单', 5, 'com.leige.pay.controller.PayTradeOrderController.export()', 'POST', 1, 'admin', '研发部门', '/pay/order/exportTradeOrder/OD-1748189294505971712', '127.0.0.1', '内网IP', '\"OD-1748189294505971712\"', NULL, 0, NULL, '2024-01-22 09:07:25', 593);
INSERT INTO `sys_oper_log` VALUES (239, '停车场', 2, 'com.leige.park.controller.ParkController.edit()', 'PUT', 1, 'admin', '研发部门', '/park/parkingLoat', '127.0.0.1', '内网IP', '{\"address\":\"双凤大道221号附近\",\"createBy\":\"\",\"endBusinessHours\":\"0\",\"id\":1,\"image\":\"/profile/upload/2024/01/22/静态表情6_20240122101541A001.jpg\",\"name\":\"可欣小区停车场\",\"params\":{},\"parkingSpaceNumber\":\"320\",\"phone\":\"13525654525\",\"ruleId\":\"1\",\"startBusinessHours\":\"0\",\"status\":\"0\",\"updateBy\":\"admin\",\"updateTime\":\"2024-01-22 10:15:47\",\"usedParkingSpaceNumber\":\"4\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-22 10:15:47', 15);
INSERT INTO `sys_oper_log` VALUES (240, '菜单管理', 1, 'com.leige.web.controller.system.SysMenuController.add()', 'POST', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"createBy\":\"admin\",\"icon\":\"dashboard\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuName\":\"协同办公\",\"menuType\":\"M\",\"orderNum\":8,\"params\":{},\"parentId\":0,\"path\":\"/oa\",\"status\":\"0\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-22 14:23:53', 13);
INSERT INTO `sys_oper_log` VALUES (241, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"oa/repair/index\",\"createTime\":\"2024-01-22 14:24:25\",\"icon\":\"component\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1160,\"menuName\":\"维修工单\",\"menuType\":\"C\",\"orderNum\":1,\"params\":{},\"parentId\":1159,\"path\":\"repair\",\"perms\":\"oa:repair:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-22 14:29:46', 13);
INSERT INTO `sys_oper_log` VALUES (242, '菜单管理', 2, 'com.leige.web.controller.system.SysMenuController.edit()', 'PUT', 1, 'admin', '研发部门', '/system/menu', '127.0.0.1', '内网IP', '{\"children\":[],\"component\":\"oa/complaints/index\",\"createTime\":\"2024-01-22 14:33:41\",\"icon\":\"drag\",\"isCache\":\"0\",\"isFrame\":\"1\",\"menuId\":1166,\"menuName\":\"投诉工单\",\"menuType\":\"C\",\"orderNum\":2,\"params\":{},\"parentId\":1159,\"path\":\"complaints\",\"perms\":\"oa:complaints:list\",\"status\":\"0\",\"updateBy\":\"admin\",\"visible\":\"0\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-22 14:34:27', 29);
INSERT INTO `sys_oper_log` VALUES (243, '维修工单', 1, 'com.leige.oa.controller.OaRepairController.addRepair()', 'POST', 1, 'admin', '研发部门', '/oa/repair/addRepair', '127.0.0.1', '内网IP', '{\"applyCategory\":\"circuit\",\"applyContent\":\"没电了\",\"applyHouse\":\"JRG-B26-1-101\",\"applyImg\":\"/profile/upload/2024/01/22/静态表情6_20240122143513A001.jpg\",\"applyName\":\"张三\",\"applyPhone\":\"15222311211\",\"applyTime\":\"2024-01-22\",\"appointmentTime\":\"2024-01-22\",\"client\":\"web_property_owner\",\"createBy\":\"admin\",\"createTime\":\"2024-01-22 14:35:22\",\"id\":3,\"no\":\"1749319826774155264\",\"params\":{},\"repairState\":\"apply\",\"returnState\":\"un_visit\",\"title\":\"商铺【JRG-B26-1-101】发起的报修工单\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-22 14:35:22', 93);
INSERT INTO `sys_oper_log` VALUES (244, '投诉工单', 1, 'com.leige.oa.controller.OaComplaintsController.add()', 'POST', 1, 'admin', '研发部门', '/oa/complaints', '127.0.0.1', '内网IP', '{\"applyCategory\":\"service\",\"applyContent\":\"物业不作为\",\"applyHouse\":\"JRG-B26-1-101\",\"applyImg\":\"/profile/upload/2024/01/22/静态表情包5_20240122144117A002.jpg\",\"applyName\":\"XXXX\",\"applyPhone\":\"15902715421\",\"applyRequirements\":\"物业不作为\",\"applyTime\":\"2024-01-22\",\"client\":\"web_property_owner\",\"complaintsState\":\"apply\",\"createBy\":\"admin\",\"createTime\":\"2024-01-22 14:41:20\",\"id\":4,\"no\":\"1749321327928139776\",\"params\":{},\"returnState\":\"un_visit\",\"title\":\"商铺【JRG-B26-1-101】发起的投诉工单\"}', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2024-01-22 14:41:20', 16);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(4) NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2024-01-12 15:07:22', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2024-01-12 15:07:22', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(4) NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2024-01-12 15:07:22', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2024-01-12 15:07:22', 'admin', '2024-01-12 16:21:54', '普通角色');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint(20) NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime(0) NULL DEFAULT NULL COMMENT '最后登录时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime(0) NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime(0) NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '智慧物业', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2024-01-22 16:10:12', 'admin', '2024-01-12 15:07:22', '', '2024-01-22 16:10:12', '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '智慧物业', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2024-01-12 15:07:22', 'admin', '2024-01-12 15:07:22', '', NULL, '测试员');

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);

SET FOREIGN_KEY_CHECKS = 1;
