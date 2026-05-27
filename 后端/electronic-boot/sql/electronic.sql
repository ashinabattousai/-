/*
Navicat MySQL Data Transfer

Source Server         : chaoke
Source Server Version : 50711
Source Host           : localhost:3306
Source Database       : electronic

Target Server Type    : MYSQL
Target Server Version : 50711
File Encoding         : 65001

Date: 2024-03-24 23:41:27
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for `defect_level`
-- ----------------------------
DROP TABLE IF EXISTS `defect_level`;
CREATE TABLE `defect_level` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '缺陷等级编号',
  `name` varchar(50) NOT NULL COMMENT '缺陷等级名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of defect_level
-- ----------------------------
INSERT INTO `defect_level` VALUES ('1', '一般');
INSERT INTO `defect_level` VALUES ('2', '严重');
INSERT INTO `defect_level` VALUES ('3', '紧急');

-- ----------------------------
-- Table structure for `defect_task`
-- ----------------------------
DROP TABLE IF EXISTS `defect_task`;
CREATE TABLE `defect_task` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '消缺任务编号',
  `name` varchar(50) NOT NULL COMMENT '消缺任务名称',
  `inspection_reciption_id` bigint(20) NOT NULL COMMENT '工作单据（巡检任务的回执编号）',
  `description` varchar(255) NOT NULL COMMENT '任务完成描述',
  `state` tinyint(1) NOT NULL DEFAULT '0' COMMENT '消缺任务状态：0-待分配，1-已分配，2-执行中，3-已完成',
  `defect_user` varchar(50) DEFAULT NULL COMMENT '消缺员',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of defect_task
-- ----------------------------
INSERT INTO `defect_task` VALUES ('1', '李消缺', '2', '生产安全保障', '3', '消缺员', '巡察消缺员');

-- ----------------------------
-- Table structure for `defect_task_reception`
-- ----------------------------
DROP TABLE IF EXISTS `defect_task_reception`;
CREATE TABLE `defect_task_reception` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '消缺任务回执编号',
  `defect_task_id` bigint(20) NOT NULL COMMENT '工作单据（消缺任务编号）',
  `finish_info` varchar(255) NOT NULL COMMENT '任务完成情况',
  `pause_record` varchar(255) DEFAULT NULL COMMENT '间断延期记录',
  `report` varchar(255) NOT NULL COMMENT '工作终结报告',
  `state` tinyint(1) NOT NULL DEFAULT '0' COMMENT '任务状态：0-未提交，1-待审核，2-审核通过，3-驳回',
  `operation_user` varchar(50) NOT NULL COMMENT '消缺员',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of defect_task_reception
-- ----------------------------

-- ----------------------------
-- Table structure for `defect_type`
-- ----------------------------
DROP TABLE IF EXISTS `defect_type`;
CREATE TABLE `defect_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '缺陷类型编号',
  `name` varchar(50) NOT NULL COMMENT '缺陷类型名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of defect_type
-- ----------------------------
INSERT INTO `defect_type` VALUES ('1', '叉梁断裂');
INSERT INTO `defect_type` VALUES ('2', '拦河线断裂');
INSERT INTO `defect_type` VALUES ('3', '绝缘子爆破');
INSERT INTO `defect_type` VALUES ('4', '杆塔倾斜');
INSERT INTO `defect_type` VALUES ('5', '横杠弯曲下垂');
INSERT INTO `defect_type` VALUES ('6', '瓷瓶破裂');
INSERT INTO `defect_type` VALUES ('7', '吊杆变形');
INSERT INTO `defect_type` VALUES ('8', '其他');

-- ----------------------------
-- Table structure for `dict`
-- ----------------------------
DROP TABLE IF EXISTS `dict`;
CREATE TABLE `dict` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '字典编号',
  `type` varchar(50) NOT NULL COMMENT '翻译数据的类型',
  `value` varchar(50) NOT NULL COMMENT '需要翻译的数据',
  `text` varchar(50) NOT NULL COMMENT '翻译后的数据',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of dict
-- ----------------------------
INSERT INTO `dict` VALUES ('1', 'sex', '0', '男');
INSERT INTO `dict` VALUES ('2', 'sex', '1', '女');
INSERT INTO `dict` VALUES ('3', 'sex', '2', '其他');
INSERT INTO `dict` VALUES ('4', 'account_state', '0', '冻结');
INSERT INTO `dict` VALUES ('5', 'account_state', '1', '正常');
INSERT INTO `dict` VALUES ('6', 'role_status', '0', '禁用');
INSERT INTO `dict` VALUES ('7', 'role_status', '1', '启用');
INSERT INTO `dict` VALUES ('8', 'tower_state', '0', '禁用');
INSERT INTO `dict` VALUES ('9', 'tower_state', '1', '启用');
INSERT INTO `dict` VALUES ('10', 'line_state', '0', '禁用');
INSERT INTO `dict` VALUES ('11', 'line_state', '1', '启用');
INSERT INTO `dict` VALUES ('12', 'task_state', '0', '待分配');
INSERT INTO `dict` VALUES ('13', 'task_state', '1', '已分配');
INSERT INTO `dict` VALUES ('14', 'task_state', '2', '执行中');
INSERT INTO `dict` VALUES ('15', 'task_state', '3', '已完成');
INSERT INTO `dict` VALUES ('16', 'reception_state', '0', '未提交');
INSERT INTO `dict` VALUES ('17', 'reception_state', '1', '待审核');
INSERT INTO `dict` VALUES ('18', 'reception_state', '2', '审核通过');
INSERT INTO `dict` VALUES ('19', 'reception_state', '3', '驳回');

-- ----------------------------
-- Table structure for `inspection`
-- ----------------------------
DROP TABLE IF EXISTS `inspection`;
CREATE TABLE `inspection` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '巡检任务编号',
  `name` varchar(50) NOT NULL COMMENT '巡检任务名称',
  `line_id` varchar(50) NOT NULL COMMENT '巡检线路编号',
  `start_number` varchar(50) NOT NULL COMMENT '巡检任务起始杆号',
  `end_number` varchar(50) NOT NULL COMMENT '巡检任务结束杆号',
  `state` tinyint(1) NOT NULL DEFAULT '0' COMMENT '任务状态：0-待分配，1-已分配，2-执行中，3-已完成',
  `remark` varchar(100) DEFAULT NULL COMMENT '备注',
  `inspection_user` varchar(50) DEFAULT NULL COMMENT '巡检员',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of inspection
-- ----------------------------
INSERT INTO `inspection` VALUES ('1', '年终检查33333', 'EL349845734952960', 'ET002', 'ET019', '3', '', 'ligang010');
INSERT INTO `inspection` VALUES ('2', '测试任务', 'EL349845734952960', 'ET002', 'ET007', '3', '', 'ligang007');
INSERT INTO `inspection` VALUES ('3', '年终检查', 'EL349845734952960', 'ET001', 'ET012', '2', '', 'ligang007');

-- ----------------------------
-- Table structure for `inspection_reception`
-- ----------------------------
DROP TABLE IF EXISTS `inspection_reception`;
CREATE TABLE `inspection_reception` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '巡检任务回执编号',
  `inspection_id` bigint(20) NOT NULL COMMENT '工作单据（巡检任务编号）',
  `defect_type_id` int(11) DEFAULT NULL COMMENT '缺陷类型编号',
  `defect_level_id` int(11) DEFAULT NULL COMMENT '缺陷等级编号',
  `rate` varchar(20) NOT NULL COMMENT '完好率',
  `state` tinyint(1) NOT NULL DEFAULT '0' COMMENT '回执状态：0-未提交，1-待审核，2-审核通过，3-驳回',
  `operation_user` varchar(50) NOT NULL COMMENT '巡检员',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of inspection_reception
-- ----------------------------
INSERT INTO `inspection_reception` VALUES ('1', '1', '1', '2', '0.25', '0', 'admin');
INSERT INTO `inspection_reception` VALUES ('2', '2', '1', '2', '0.15', '0', 'admin');

-- ----------------------------
-- Table structure for `line`
-- ----------------------------
DROP TABLE IF EXISTS `line`;
CREATE TABLE `line` (
  `id` varchar(50) NOT NULL COMMENT '线路编号',
  `name` varchar(50) NOT NULL COMMENT '线路名称',
  `tower_num` int(11) NOT NULL COMMENT '塔基数',
  `start_number` varchar(50) NOT NULL COMMENT '起始杆号',
  `end_number` varchar(50) NOT NULL COMMENT '结束杆号',
  `line_length` double(20,2) NOT NULL COMMENT '线路长度',
  `back_length` double(20,2) NOT NULL COMMENT '回路长度',
  `level` varchar(10) NOT NULL COMMENT '电压等级',
  `operate_time` date DEFAULT NULL COMMENT '投运日期',
  `enable_status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '启用状态：0-未启用，1-已启用',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of line
-- ----------------------------
INSERT INTO `line` VALUES ('EL349845734952960', '测试线路1', '20', 'ET001', 'ET021', '1000.00', '2001.00', '10万伏', '2022-01-05', '1', '');

-- ----------------------------
-- Table structure for `log`
-- ----------------------------
DROP TABLE IF EXISTS `log`;
CREATE TABLE `log` (
  `id` varchar(50) NOT NULL COMMENT '日志编号',
  `url` varchar(50) NOT NULL COMMENT '请求地址',
  `method` varchar(200) NOT NULL COMMENT '处理的方法',
  `operation_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '操作时间',
  `user` varchar(50) DEFAULT NULL COMMENT '操作用户',
  `has_error` varchar(3) NOT NULL COMMENT '是否存在错误：不存在，存在',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of log
-- ----------------------------
INSERT INTO `log` VALUES ('1481453796570816513', '/log', 'viewLog', '2023-01-13 02:31:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139213579980800', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-07 07:29:33', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139214569836544', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-07 07:29:33', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139221649821696', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-07 07:29:35', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139227026919424', '/line', 'com.mysoft.electronic.controller.LineController.searchLines', '2023-01-07 07:29:36', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139234060767232', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 07:29:38', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139235293892608', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 07:29:38', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139238519312384', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 07:29:39', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139239815352320', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 07:29:39', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139239987318784', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-07 07:29:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139240318668800', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-07 07:29:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139270081449984', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 07:29:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139270874173440', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 07:29:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139271444598784', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-07 07:29:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139271675285504', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-07 07:29:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1139288699965440', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-07 07:29:51', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1143620493250560', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-07 07:47:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1143828509757440', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-07 07:47:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1144519504564224', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-07 07:50:38', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1148503569076224', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 08:06:28', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1148504181444608', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 08:06:28', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1148504739287040', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-07 08:06:28', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1148504957390848', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-07 08:06:28', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1148516126822400', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 08:06:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1148516160376832', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 08:06:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1148517439639552', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-07 08:06:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1148517506748416', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-07 08:06:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1149841375891456', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-07 08:11:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1149858216022016', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 08:11:51', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1149859507867648', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-07 08:11:51', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1149863123357696', '/line', 'com.mysoft.electronic.controller.LineController.searchLines', '2023-01-07 08:11:52', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1149866600435712', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-07 08:11:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1405709065523200', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-08 01:08:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1405712500658176', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-08 01:08:32', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1405773804605440', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:08:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1405773863325696', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:08:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1405774760906752', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 01:08:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1405776316993536', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:08:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1405975122808832', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:09:34', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1406529240698880', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:11:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1406529358139392', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:11:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1406530096336896', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 01:11:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1406530478018560', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:11:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1406697411317760', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:12:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1408543613915136', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-08 01:19:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1408544561827840', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:19:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409055042179072', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 01:21:48', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409591455911936', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-08 01:23:56', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409592617734144', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-08 01:23:57', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409624687382528', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 01:24:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409624913874944', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:24:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409624972595200', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:24:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409626394464256', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:24:05', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409673307754496', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-08 01:24:16', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1409675019030528', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:24:16', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1410298506514432', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:26:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1410368752717824', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:27:02', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1410637515329536', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-08 01:28:06', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1410637871845376', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:28:06', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1410706075422720', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 01:28:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1415587649687552', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-08 01:47:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1415589008642048', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-08 01:47:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1415602891788288', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 01:47:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1415605337067520', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 01:47:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1415649612140544', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-08 01:48:01', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1415881959804928', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-08 01:48:56', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1415988272828416', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-08 01:49:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416122670911488', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-08 01:49:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416145420816384', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-08 01:49:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416776126697472', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:52:29', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416776248332288', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:52:29', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416776810369024', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 01:52:29', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416776961363968', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:52:29', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416824365387776', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-08 01:52:41', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416825996972032', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-08 01:52:41', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416873233223680', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:52:52', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416874474737664', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-08 01:52:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416874562818048', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 01:52:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1416874940305408', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-08 01:52:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1420384809390080', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 02:06:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1420472017358848', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 02:07:10', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1420988617199616', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 02:09:14', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1421002617786368', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-08 02:09:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422147629223936', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-08 02:13:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422148908486656', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-08 02:13:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422156089135104', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 02:13:52', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422159004176384', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 02:13:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422170320408576', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-08 02:13:55', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422181355622400', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.updateDefectTask', '2023-01-08 02:13:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422182681022464', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 02:13:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422200116744192', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.updateDefectTask', '2023-01-08 02:14:02', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1422201723162624', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 02:14:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1425170405396480', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-08 02:25:51', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1425171449778176', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-08 02:25:51', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1425180824047616', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 02:25:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1425183625842688', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 02:25:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1425248679497728', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.addDefectReception', '2023-01-08 02:26:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1425250025869312', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 02:26:10', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1428831709827072', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-08 02:40:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1428832880037888', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-08 02:40:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1428849703391232', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 02:40:28', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429066188197888', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 02:41:19', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429067312271360', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 02:41:20', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429090863288320', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 02:41:25', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429272791224320', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 02:42:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429273789468672', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 02:42:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429612655677440', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-08 02:43:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429612894752768', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 02:43:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429612911529984', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 02:43:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1429836476321792', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 02:44:23', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1430025140310016', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 02:45:08', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1432878294634496', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 02:56:28', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434616682647552', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-08 03:03:23', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434618096128000', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-08 03:03:23', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434659279998976', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 03:03:33', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434661020635136', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 03:03:33', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434666582282240', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 03:03:35', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434667140124672', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:03:35', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434762602483712', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:03:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434783423008768', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.updateDefectReception', '2023-01-08 03:04:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434785037815808', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:04:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434812590198784', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 03:04:10', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434990864896000', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 03:04:52', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1434999345778688', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 03:04:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435000524378112', '/defectTask', 'com.mysoft.electronic.controller.DefectTaskController.searchDefectTask', '2023-01-08 03:04:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435008766185472', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 03:04:56', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435010234191872', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:04:57', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435011131772928', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:04:57', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435024327053312', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.updateDefectReception', '2023-01-08 03:05:00', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435025627287552', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:05:00', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435066379145216', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:05:10', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435093633732608', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.updateDefectReception', '2023-01-08 03:05:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435095005270016', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:05:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435452582268928', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-08 03:06:42', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435453651816448', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:06:42', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435523306622976', '/defectReception/1', 'com.mysoft.electronic.controller.DefectReceptionController.deleteDefectReception', '2023-01-08 03:06:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG1435524434890752', '/defectReception', 'com.mysoft.electronic.controller.DefectReceptionController.searchDefectReceptions', '2023-01-08 03:06:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG703398982848512', '/user/', 'com.mysoft.electronic.controller.UserController.searchUsers', '2023-01-06 02:37:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG703602830217216', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2021-12-24 02:38:36', 'ligang001', '不存在');
INSERT INTO `log` VALUES ('EG703629656985600', '/line', 'com.mysoft.electronic.controller.LineController.searchLines', '2023-01-06 02:38:42', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG704792133505024', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 02:43:19', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG704793534402560', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 02:43:19', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG705341004320768', '/role', 'com.mysoft.electronic.controller.RoleController.getRoles', '2023-01-06 02:45:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG714780063174656', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 03:23:00', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG714780872675328', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 03:23:01', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715013417472000', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:23:56', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715274429009920', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:24:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715304028213248', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:25:05', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715345140781056', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:25:15', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715373536219136', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:25:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715400534953984', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:25:28', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715489944932352', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:25:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715657029226496', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:26:29', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715687756697600', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 03:26:37', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715872368988160', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 03:27:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715873400786944', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 03:27:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715873543393280', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 03:27:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715874000572416', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 03:27:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG715924499992576', '/line', 'com.mysoft.electronic.controller.LineController.searchLines', '2023-01-06 03:27:33', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG716028912996352', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 03:27:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG716048718499840', '/user/item', 'com.mysoft.electronic.controller.UserController.existUser', '2023-01-06 03:28:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG716134013865984', '/user/item', 'com.mysoft.electronic.controller.UserController.existUser', '2023-01-06 03:28:23', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG716229954375680', '/user/item', 'com.mysoft.electronic.controller.UserController.existUser', '2023-01-06 03:28:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723603473698816', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 03:58:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723604698435584', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 03:58:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723621949607936', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 03:58:08', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723622918492160', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 03:58:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723623153373184', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 03:58:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723624667516928', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 03:58:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723662357532672', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 03:58:18', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723671056519168', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-06 03:58:20', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723683769454592', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 03:58:23', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723686634164224', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 03:58:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723695396065280', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 03:58:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723698671816704', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 03:58:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723716585689088', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.updateInspectionTask', '2023-01-06 03:58:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723723783114752', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 03:58:33', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723765168312320', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.updateInspectionTask', '2023-01-06 03:58:43', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723766506295296', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 03:58:43', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723956395020288', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 03:59:28', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG723958538309632', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 03:59:29', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG724025361960960', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-06 03:59:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG724036644638720', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.updateInspectionTask', '2023-01-06 03:59:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG724044173414400', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 03:59:49', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG757806751944704', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 06:13:59', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757809507602432', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 06:13:59', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757829766090752', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:14:04', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757829766090753', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:14:04', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757830818861056', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 06:14:04', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757832198787072', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 06:14:05', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757909524975616', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 06:14:23', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757928520978432', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-06 06:14:28', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757946732646400', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.updateInspectionTask', '2023-01-06 06:14:32', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG757957985964032', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 06:14:35', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG758002386866176', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.updateInspectionTask', '2023-01-06 06:14:45', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG758003695489024', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 06:14:46', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG759743274684416', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:21:40', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG759743576674304', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:21:41', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG760092584710144', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:23:04', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG760092609875968', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:23:04', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG760093561982976', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 06:23:04', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG760094241460224', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 06:23:04', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG760094337929216', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 06:23:04', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG762857960640512', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:34:03', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG762858300379136', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:34:03', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG762859156017152', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 06:34:03', 'ligang018', '不存在');
INSERT INTO `log` VALUES ('EG763358756343808', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 06:36:02', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763376837988352', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 06:36:07', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763377349693440', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 06:36:07', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763398086332416', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:36:12', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763398941970432', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:36:12', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763399235571712', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 06:36:12', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763400284147712', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 06:36:12', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763451102334976', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.addInspectionReception', '2023-01-06 06:36:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763452360626176', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 06:36:25', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763514641846272', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:36:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763515933691904', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 06:36:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG763516034355200', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 06:36:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769483589423104', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 07:00:23', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769484596056064', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 07:00:23', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769497501929472', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:00:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769498374344704', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:00:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769498802163712', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:00:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769500106592256', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:00:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769751773220864', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:01:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769753044094976', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:01:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769753371250688', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:01:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG769754268831744', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 07:01:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772520013860864', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 07:12:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772520924024832', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 07:12:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772533943144448', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:12:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772534828142592', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:12:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772534861697024', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:12:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772536279371776', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:12:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772657712861184', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.addInspectionReception', '2023-01-06 07:12:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772658929209344', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:13:00', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772906837741568', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:13:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG772907622076416', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:13:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG773431054438400', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:16:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG773431348039680', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:16:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG773431570337792', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:16:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG773431629058048', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 07:16:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG775444374884352', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:24:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG775444991447040', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:24:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG775445171802112', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:24:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG775445465403392', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:24:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG775536746041344', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:24:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG775536771207168', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:24:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG775538281156608', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:24:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG775538310516736', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:24:26', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG778621740519424', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 07:36:41', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG778622516465664', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 07:36:42', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG778633933361152', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:36:44', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG778634470232064', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:36:44', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG778634814164992', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:36:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG778636101816320', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:36:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG778709883817984', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 07:37:02', 'admin', '存在');
INSERT INTO `log` VALUES ('EG779006140092416', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 07:38:13', 'admin', '存在');
INSERT INTO `log` VALUES ('EG779139850309632', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 07:38:45', 'admin', '存在');
INSERT INTO `log` VALUES ('EG779418003968000', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 07:39:51', 'admin', '存在');
INSERT INTO `log` VALUES ('EG779789451530240', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 07:41:20', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779791796146176', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 07:41:20', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779797420707840', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:41:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779797437485056', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:41:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779798397980672', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:41:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779799660466176', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:41:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779833332338688', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 07:41:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779833672077312', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:41:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779895231877120', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:41:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779895303180288', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:41:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779895802302464', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:41:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779896142041088', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 07:41:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779931730710528', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 07:41:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779933408432128', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:41:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG779973824745472', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 07:42:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780059359186944', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:42:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780070910300160', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 07:42:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780072076316672', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:42:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780092057980928', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 07:42:32', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780094155132928', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 07:42:32', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780156641873920', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.updateInspectionTask', '2023-01-06 07:42:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780158307012608', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 07:42:48', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780377685889024', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:43:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780562914742272', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:44:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780564147867648', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:44:25', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780564416303104', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 07:44:25', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780564722487296', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 07:44:25', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG780633186111488', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 07:44:41', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG787306411855872', '/role', 'com.mysoft.electronic.controller.RoleController.getRoles', '2023-01-06 08:11:12', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG787306705457152', '/user', 'com.mysoft.electronic.controller.UserController.searchUsers', '2023-01-06 08:11:12', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG787828426543104', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:13:16', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG787828552372224', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:13:16', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG787829500284928', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:13:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG787829693222912', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 08:13:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG787829768720384', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 08:13:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788029161738240', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:14:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788029161738241', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:14:04', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788030466166784', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:14:05', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788030482944000', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 08:14:05', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788030633938944', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 08:14:05', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788193045778432', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:14:43', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788193045778433', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:14:43', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788194320846848', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:14:44', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788194425704448', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 08:14:44', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788194597670912', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 08:14:44', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788492045127680', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:15:55', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788492124819456', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:15:55', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788493240504320', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:15:55', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788493303418880', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 08:15:55', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG788493550882816', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 08:15:55', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789029788454912', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:18:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789029884923904', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:18:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789030992220160', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 08:18:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789031168380928', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:18:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789031214518272', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 08:18:03', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789264614952960', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:18:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789264614952961', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:18:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789265944547328', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:18:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789266036822016', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 08:18:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789266070376448', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 08:18:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789842636181504', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 08:21:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789875146231808', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:21:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789876412911616', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:21:25', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789876429688832', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:21:25', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789876677152768', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 08:21:25', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG789896931446784', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:21:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG790443612835840', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:23:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG791354573721600', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 08:27:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG791368440090624', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 08:27:20', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG792116418711552', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 08:30:19', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG792116557123584', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 08:30:19', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG792356408397824', '/line', 'com.mysoft.electronic.controller.LineController.searchLines', '2023-01-06 08:31:16', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG792793945608192', '/line', 'com.mysoft.electronic.controller.LineController.searchLines', '2023-01-06 08:33:00', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG792794566365184', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 08:33:00', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG793386667872256', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:35:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG793888558288896', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:37:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG793888646369280', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 08:37:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG793889724305408', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 08:37:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG793889866911744', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 08:37:22', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG808131580006400', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 09:33:57', null, '不存在');
INSERT INTO `log` VALUES ('EG832373038125056', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 11:10:17', null, '不存在');
INSERT INTO `log` VALUES ('EG832373663076352', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 11:10:17', null, '不存在');
INSERT INTO `log` VALUES ('EG836284377600000', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 11:25:49', null, '不存在');
INSERT INTO `log` VALUES ('EG836284478263296', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 11:25:49', null, '不存在');
INSERT INTO `log` VALUES ('EG836285434564608', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 11:25:50', null, '不存在');
INSERT INTO `log` VALUES ('EG836285610725376', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 11:25:50', null, '不存在');
INSERT INTO `log` VALUES ('EG846615858515968', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 12:06:52', null, '不存在');
INSERT INTO `log` VALUES ('EG848429748195328', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:14:05', null, '不存在');
INSERT INTO `log` VALUES ('EG848974886080512', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:16:15', null, '不存在');
INSERT INTO `log` VALUES ('EG849015201730560', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:16:25', null, '不存在');
INSERT INTO `log` VALUES ('EG849326796574720', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:17:39', null, '不存在');
INSERT INTO `log` VALUES ('EG849343548624896', '/user/item/query', 'com.mysoft.electronic.controller.UserController.getUserItems', '2023-01-06 12:17:43', null, '不存在');
INSERT INTO `log` VALUES ('EG850215024332800', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:21:11', null, '不存在');
INSERT INTO `log` VALUES ('EG850215036915712', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:21:11', null, '不存在');
INSERT INTO `log` VALUES ('EG850215070470144', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:21:11', null, '不存在');
INSERT INTO `log` VALUES ('EG850215477317632', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 12:21:11', null, '不存在');
INSERT INTO `log` VALUES ('EG850229536624640', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.updateInspectionTask', '2023-01-06 12:21:14', null, '不存在');
INSERT INTO `log` VALUES ('EG850229771505664', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 12:21:14', null, '不存在');
INSERT INTO `log` VALUES ('EG851914665365504', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:27:56', null, '不存在');
INSERT INTO `log` VALUES ('EG851915361619968', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:27:56', null, '不存在');
INSERT INTO `log` VALUES ('EG851915831382016', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:27:56', null, '不存在');
INSERT INTO `log` VALUES ('EG851915965599744', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:27:56', null, '不存在');
INSERT INTO `log` VALUES ('EG854471601164288', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:38:05', null, '不存在');
INSERT INTO `log` VALUES ('EG854472305807360', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:38:06', null, '不存在');
INSERT INTO `log` VALUES ('EG854472712654848', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:38:06', null, '不存在');
INSERT INTO `log` VALUES ('EG854472897204224', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:38:06', null, '不存在');
INSERT INTO `log` VALUES ('EG854654724476928', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:38:49', null, '不存在');
INSERT INTO `log` VALUES ('EG854656033099776', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:38:49', null, '不存在');
INSERT INTO `log` VALUES ('EG854656045682688', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:38:49', null, '不存在');
INSERT INTO `log` VALUES ('EG854656209260544', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:38:49', null, '不存在');
INSERT INTO `log` VALUES ('EG855023001145344', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:40:17', null, '不存在');
INSERT INTO `log` VALUES ('EG855023621902336', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:40:17', null, '不存在');
INSERT INTO `log` VALUES ('EG855024167161856', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:40:17', null, '不存在');
INSERT INTO `log` VALUES ('EG855024393654272', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:40:17', null, '不存在');
INSERT INTO `log` VALUES ('EG856815227244544', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:47:24', null, '不存在');
INSERT INTO `log` VALUES ('EG856815877361664', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:47:24', null, '不存在');
INSERT INTO `log` VALUES ('EG856816410038272', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:47:24', null, '不存在');
INSERT INTO `log` VALUES ('EG856816565227520', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:47:25', null, '不存在');
INSERT INTO `log` VALUES ('EG857365377323008', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:49:35', null, '不存在');
INSERT INTO `log` VALUES ('EG857366035828736', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:49:36', null, '不存在');
INSERT INTO `log` VALUES ('EG857366681751552', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:49:36', null, '不存在');
INSERT INTO `log` VALUES ('EG857366690140160', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:49:36', null, '不存在');
INSERT INTO `log` VALUES ('EG857384574652416', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:49:40', null, '不存在');
INSERT INTO `log` VALUES ('EG857390266322944', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:49:41', null, '不存在');
INSERT INTO `log` VALUES ('EG857391340064768', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:49:42', null, '不存在');
INSERT INTO `log` VALUES ('EG857422512132096', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:49:49', null, '不存在');
INSERT INTO `log` VALUES ('EG857546952937472', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:50:19', null, '不存在');
INSERT INTO `log` VALUES ('EG857547267510272', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:50:19', null, '不存在');
INSERT INTO `log` VALUES ('EG857548244783104', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:50:19', null, '不存在');
INSERT INTO `log` VALUES ('EG857548358029312', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:50:19', null, '不存在');
INSERT INTO `log` VALUES ('EG859061583220736', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:56:20', null, '不存在');
INSERT INTO `log` VALUES ('EG859061650329600', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:56:20', null, '不存在');
INSERT INTO `log` VALUES ('EG859061704855552', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:56:20', null, '不存在');
INSERT INTO `log` VALUES ('EG859062715682816', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 12:56:20', null, '不存在');
INSERT INTO `log` VALUES ('EG859062833123328', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:56:20', null, '不存在');
INSERT INTO `log` VALUES ('EG859101269725184', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 12:56:29', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859101529772032', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 12:56:29', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859109251485696', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:56:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859109251485697', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:56:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859110547525632', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:56:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859110677549056', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:56:31', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859438001033216', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:57:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859438756007936', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 12:57:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859439167049728', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 12:57:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG859439347404800', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 12:57:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG861175852175360', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 13:04:44', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG861192033800192', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 13:04:48', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG861345595658240', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 13:05:24', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG892284996554752', '/user/login', 'com.mysoft.electronic.controller.UserController.login', '2023-01-06 15:08:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG892286284206080', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 15:08:21', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG892499103191040', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:09:12', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG892782742999040', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:10:20', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG892911592017920', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:10:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG893877137575936', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:14:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG894168096444416', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:15:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG894168121610240', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:15:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG894168289382400', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:15:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG894170210373632', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 15:15:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG894170436866048', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:15:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG894170445254656', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:15:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG894171804209152', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:15:51', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG894171997147136', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 15:15:51', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895255444590592', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:20:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895256224731136', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:20:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895256480583680', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:20:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895256623190016', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:20:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895278379044864', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:20:15', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895278530039808', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:20:15', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895279838662656', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:20:15', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895280434253824', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 15:20:15', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG895280492974080', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 15:20:15', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG896228384706560', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:24:01', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG896228967714816', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:24:01', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG896897992757248', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:26:41', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG896898701594624', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:26:41', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG897439838113792', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:28:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG897440010080256', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:28:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG897441025101824', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:28:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG897441088016384', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 15:28:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG897441171902464', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 15:28:50', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG898022833786880', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:31:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG898023475515392', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:31:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG898024054329344', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:31:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG898024343736320', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 15:31:09', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG898097827942400', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:31:27', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG899721543684096', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:37:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG899722374156288', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:37:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG899722449653760', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:37:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG899722776809472', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:37:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG899722776809473', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:37:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG899777046908928', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:38:07', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG899778766573568', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 15:38:08', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG899947893493760', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:38:48', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900154207113216', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:39:37', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900155595427840', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 15:39:37', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900494839123968', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:40:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900495434715136', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:40:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900496042889216', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:40:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900496181301248', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 15:40:59', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900878706020352', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:42:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900879251279872', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:42:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900879867842560', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:42:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG900880069169152', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 15:42:30', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG901980872642560', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:46:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG902271697293312', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:48:02', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG903435507601408', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:52:39', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG903436635869184', '/user/init', 'com.mysoft.electronic.controller.UserController.init', '2023-01-06 15:52:40', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG904016045412352', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:54:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG904016578088960', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 15:54:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG904017203040256', '/item/reception_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 15:54:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG904017274343424', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 15:54:58', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905427755864064', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 16:00:34', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905428963823616', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 16:00:35', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905429123207168', '/inspectionTask', 'com.mysoft.electronic.controller.InspectionTaskController.searchInspectionTask', '2023-01-06 16:00:35', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905429148372992', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 16:00:35', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905430205337600', '/defectData/defectType', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 16:00:35', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905431513960448', '/defectData/defectLevel', 'com.mysoft.electronic.controller.DefectDataController.getDefectData', '2023-01-06 16:00:35', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905439160176640', '/line', 'com.mysoft.electronic.controller.LineController.searchLines', '2023-01-06 16:00:37', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905444935733248', '/tower', 'com.mysoft.electronic.controller.TowerController.searchTowers', '2023-01-06 16:00:38', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905473637355520', '/role', 'com.mysoft.electronic.controller.RoleController.getRoles', '2023-01-06 16:00:45', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905474878869504', '/user', 'com.mysoft.electronic.controller.UserController.searchUsers', '2023-01-06 16:00:46', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905479081562112', '/role', 'com.mysoft.electronic.controller.RoleController.getRoles', '2023-01-06 16:00:47', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905484819369984', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:48', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905496903159808', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:51', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905503043620864', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:52', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905503895064576', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:52', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905504159305728', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905505845415936', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:53', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905509246996480', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905510295572480', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:54', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905513135116288', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:00:55', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905605581770752', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:01:17', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG905609084014592', '/log', 'com.mysoft.electronic.controller.LogController.search', '2023-01-06 16:01:18', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG906441032601600', '/item/task_state', 'com.mysoft.electronic.controller.ItemController.getItems', '2023-01-06 16:04:36', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG907576015458304', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.updateInspectionReception', '2023-01-06 16:09:07', 'admin', '不存在');
INSERT INTO `log` VALUES ('EG907577512824832', '/inspectionReception', 'com.mysoft.electronic.controller.InspectionReceptionController.searchInspectionReception', '2023-01-06 16:09:07', 'admin', '不存在');

-- ----------------------------
-- Table structure for `menu`
-- ----------------------------
DROP TABLE IF EXISTS `menu`;
CREATE TABLE `menu` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '菜单编号',
  `name` varchar(50) NOT NULL COMMENT '菜单名称',
  `route` varchar(50) NOT NULL COMMENT '菜单对应的路由地址',
  `icon` varchar(50) NOT NULL COMMENT '菜单图标',
  `orders` int(11) NOT NULL COMMENT '菜单排序编号',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of menu
-- ----------------------------
INSERT INTO `menu` VALUES ('1', '杆塔管理', '/tower', 'el-icon-guide', '4');
INSERT INTO `menu` VALUES ('2', '线路管理', '/lines', 'el-icon-paperclip', '5');
INSERT INTO `menu` VALUES ('3', '缺陷管理', '/defect', 'el-icon-postcard', '6');
INSERT INTO `menu` VALUES ('4', '巡检任务管理', '/inspectionTask', 'el-icon-link', '7');
INSERT INTO `menu` VALUES ('5', '巡检回执管理', '/inspectionReception', 'el-icon-document', '8');
INSERT INTO `menu` VALUES ('6', '消缺任务管理', '/defectTask', 'el-icon-connection', '9');
INSERT INTO `menu` VALUES ('7', '消缺回执管理', '/defectReception', 'el-icon-document', '10');
INSERT INTO `menu` VALUES ('8', '用户管理', '/user', 'el-icon-user', '3');
INSERT INTO `menu` VALUES ('9', '角色管理', '/role', 'el-icon-place', '2');
INSERT INTO `menu` VALUES ('10', '日志管理', '/log', 'el-icon-document-copy', '1');

-- ----------------------------
-- Table structure for `role`
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '角色编号',
  `name` varchar(50) NOT NULL COMMENT '角色名称',
  `enable_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '启用状态：0-未启用，1-已启用',
  `en_name` varchar(50) NOT NULL COMMENT '英文名称',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of role
-- ----------------------------
INSERT INTO `role` VALUES ('1', '系统管理员', '1', 'ROLE_ADMIN');
INSERT INTO `role` VALUES ('2', '线路管理员', '1', 'ROLE_LINE');
INSERT INTO `role` VALUES ('3', '巡检员', '1', 'ROLE_INSEPECTION');
INSERT INTO `role` VALUES ('4', '消缺员', '1', 'ROLE_DEFECT');

-- ----------------------------
-- Table structure for `role_menu`
-- ----------------------------
DROP TABLE IF EXISTS `role_menu`;
CREATE TABLE `role_menu` (
  `role_id` int(11) NOT NULL COMMENT '角色编号',
  `menu_id` int(11) NOT NULL COMMENT '菜单编号',
  PRIMARY KEY (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of role_menu
-- ----------------------------
INSERT INTO `role_menu` VALUES ('1', '8');
INSERT INTO `role_menu` VALUES ('1', '9');
INSERT INTO `role_menu` VALUES ('1', '10');
INSERT INTO `role_menu` VALUES ('2', '1');
INSERT INTO `role_menu` VALUES ('2', '2');
INSERT INTO `role_menu` VALUES ('2', '3');
INSERT INTO `role_menu` VALUES ('2', '4');
INSERT INTO `role_menu` VALUES ('2', '5');
INSERT INTO `role_menu` VALUES ('2', '6');
INSERT INTO `role_menu` VALUES ('2', '7');
INSERT INTO `role_menu` VALUES ('3', '4');
INSERT INTO `role_menu` VALUES ('3', '5');
INSERT INTO `role_menu` VALUES ('4', '3');
INSERT INTO `role_menu` VALUES ('4', '6');
INSERT INTO `role_menu` VALUES ('4', '7');

-- ----------------------------
-- Table structure for `tower`
-- ----------------------------
DROP TABLE IF EXISTS `tower`;
CREATE TABLE `tower` (
  `id` varchar(50) NOT NULL COMMENT '杆塔编号',
  `orders` varchar(51) NOT NULL COMMENT '杆塔序号',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '杆塔状态:0-未启用，1-已启用',
  `position` varchar(100) NOT NULL COMMENT '杆塔位置',
  `line_id` varchar(255) DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of tower
-- ----------------------------
INSERT INTO `tower` VALUES ('ET001', 'CN0001', '1', '上海宝山', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET002', 'CN0002', '1', '上海宝山', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET003', 'CN0003', '1', '上海宝山', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET004', 'CN0004', '1', '上海宝山', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET005', 'CN0005', '1', '上海宝山', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET006', 'CN0006', '1', '上海宝山', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET007', 'CN0007', '1', '上海宝山', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET008', 'CN0008', '1', '浙江杭州', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET009', 'CN0009', '1', '浙江杭州', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET011', 'CN0011', '1', '浙江杭州', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET012', 'CN0012', '1', '浙江杭州', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET013', 'CN0013', '1', '浙江杭州', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET014', 'CN0014', '1', '浙江杭州', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET015', 'CN0015', '1', '浙江杭州', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET016', 'CN0016', '1', '浙江杭州', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET017', 'CN0017', '1', '江苏南京', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET018', 'CN0018', '1', '江苏南京', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET019', 'CN0019', '1', '江苏南京', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET020', 'CN0020', '1', '江苏南京', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET021', 'CN0021', '1', '江苏南京', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET022', 'CN0022', '1', '江苏南京', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET023', 'CN0023', '1', '江苏南京', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET024', 'CN0024', '1', '重庆', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET025', 'CC0001', '1', '重庆', 'EL349845734952960');
INSERT INTO `tower` VALUES ('ET210', 'CN0010', '1', '重庆', 'EL349845734952960');

-- ----------------------------
-- Table structure for `user`
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `username` varchar(50) NOT NULL COMMENT '用户名',
  `password` varchar(200) NOT NULL COMMENT '密码',
  `name` varchar(50) NOT NULL COMMENT '姓名',
  `sex` tinyint(1) NOT NULL DEFAULT '0' COMMENT '性别： 0-男，1-女， 2-其他',
  `age` smallint(6) DEFAULT '0' COMMENT '年龄',
  `phone` varchar(11) NOT NULL COMMENT '手机号码',
  `email` varchar(50) DEFAULT NULL COMMENT '电子邮箱',
  `state` tinyint(1) NOT NULL DEFAULT '1' COMMENT '账号状态：0-冻结，1-正常',
  `entry_time` date NOT NULL COMMENT '入职时间',
  `leave_time` date DEFAULT NULL COMMENT '离职时间',
  `created_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  `role_id` int(11) DEFAULT NULL COMMENT '所属角色',
  PRIMARY KEY (`username`),
  KEY `name` (`name`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES ('admin', '$2a$10$hF0y6.GNqg9o0dS5Qng8vuv3ludp4AAXId3k/mHjggC.KFSbQoFAm', '系统管理员', '0', '25', '15882131320', '', '1', '2023-12-08', null, '2023-12-29 09:37:55', '1');
INSERT INTO `user` VALUES ('bean', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '本杰明', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang01', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚005', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang02', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚006', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang03', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚007', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang04', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚008', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang05', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚009', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang06', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚010', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang07', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚011', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang08', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚012', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang09', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚013', '0', '25', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang10', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚014', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang11', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚015', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang12', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚016', '0', '20', '13566666666', '', '1', '2023-12-28', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang13', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚017', '0', '20', '15823456789', '', '1', '2023-12-27', null, '2023-12-31 14:10:04', '3');
INSERT INTO `user` VALUES ('ligang14', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚018', '1', '20', '15823456789', '', '1', '2023-12-27', null, '2023-12-31 14:10:04', '5');
INSERT INTO `user` VALUES ('ligang15', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '李刚019', '0', '20', '13212345678', '', '1', '2023-12-29', null, '2023-12-31 14:10:04', '1');
INSERT INTO `user` VALUES ('lisi1', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四1', '0', '30', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi10', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四10', '1', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi11', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四11', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '3');
INSERT INTO `user` VALUES ('lisi12', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四12', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi13', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四13', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi14', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四14', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi2', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四2', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '3');
INSERT INTO `user` VALUES ('lisi3', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四3', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '4');
INSERT INTO `user` VALUES ('lisi4', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四4', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '5');
INSERT INTO `user` VALUES ('lisi5', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四5', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi6', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四6', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi7', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四7', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi8', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四8', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('lisi9', '$2a$10$NoQBi55yhRpwNUi0YN1QI.I3Ee75pRwnFHvF3MuR8bNKkc8MKctsy', '李四9', '0', '20', '13999999999', '', '1', '2023-12-06', null, '2023-12-29 11:30:41', '2');
INSERT INTO `user` VALUES ('longhua001', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华001', '0', '20', '13888888888', '', '1', '2023-12-07', null, '2023-12-31 14:13:11', '2');
INSERT INTO `user` VALUES ('longhua002', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华002', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '2');
INSERT INTO `user` VALUES ('longhua003', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华003', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '2');
INSERT INTO `user` VALUES ('longhua004', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华004', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '2');
INSERT INTO `user` VALUES ('longhua005', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华005', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '2');
INSERT INTO `user` VALUES ('longhua006', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华006', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '2');
INSERT INTO `user` VALUES ('longhua007', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华007', '0', '25', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '2');
INSERT INTO `user` VALUES ('longhua008', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华008', '0', '25', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '2');
INSERT INTO `user` VALUES ('longhua009', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华009', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '3');
INSERT INTO `user` VALUES ('longhua010', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华010', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '3');
INSERT INTO `user` VALUES ('longhua011', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华011', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '4');
INSERT INTO `user` VALUES ('longhua012', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华012', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '5');
INSERT INTO `user` VALUES ('longhua013', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华013', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '3');
INSERT INTO `user` VALUES ('longhua014', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华014', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '3');
INSERT INTO `user` VALUES ('longhua015', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华015', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:13:11', '4');
INSERT INTO `user` VALUES ('longhua016', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华016', '0', '20', '13566666666', '', '1', '2023-12-28', null, '2023-12-31 14:13:11', '5');
INSERT INTO `user` VALUES ('longhua017', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华017', '0', '20', '15823456789', '', '1', '2023-12-27', null, '2023-12-31 14:13:11', '5');
INSERT INTO `user` VALUES ('longhua018', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华018', '0', '20', '15823456789', '', '1', '2023-12-27', null, '2023-12-31 14:13:11', '5');
INSERT INTO `user` VALUES ('longhua019', '$2a$10$9.xw1OL6cImZPotj80z2Huff.SSQpoFw/LfAcOZvDIONMJ0kuUyo6', '龙华019', '0', '20', '13212345678', '', '1', '2023-12-29', null, '2023-12-31 14:13:11', '5');
INSERT INTO `user` VALUES ('mary', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '玛丽亚', '1', '19', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '4');
INSERT INTO `user` VALUES ('test', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '测试李', '0', '20', '13999999999', '', '1', '2023-12-05', null, '2023-12-31 14:10:04', '5');
INSERT INTO `user` VALUES ('tom', '$2a$10$KD76e9Atsu8B2nfxoHS5ZOOnICD4mIfCt/H0JTvEMW63VeTvtUA0.', '汤姆', '0', '20', '13888888888', '', '1', '2023-12-07', null, '2023-12-31 14:10:04', '2');
INSERT INTO `user` VALUES ('zhansan', 'Ab@123', '张三', '0', '30', '13212345678', '', '1', '2023-12-30', null, '2023-12-30 14:51:35', '2');
