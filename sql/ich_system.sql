-- ========================================================
-- 广西非物质文化遗产资源管理系统 - 数据库脚本
-- 基于 RuoYi-Vue3 框架
-- ========================================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS `guangxi_ich` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE `guangxi_ich`;

-- ========================================================
-- 1. 扩展 RuoYi 系统表
-- ========================================================

-- 扩展 sys_user 表，增加 region_code 字段
ALTER TABLE `sys_user` ADD COLUMN IF NOT EXISTS `region_code` varchar(20) DEFAULT NULL COMMENT '行政区划代码（地域权限）' AFTER `dept_id`;
ALTER TABLE `sys_user` ADD COLUMN IF NOT EXISTS `user_type` varchar(20) DEFAULT '00' COMMENT '用户类型（00普通用户 01传承人 02管理员）' AFTER `region_code`;
ALTER TABLE `sys_user` ADD COLUMN IF NOT EXISTS `phone` varchar(20) DEFAULT NULL COMMENT '手机号码' AFTER `user_type`;

-- 扩展 sys_dept 表，增加 region_code 字段
ALTER TABLE `sys_dept` ADD COLUMN IF NOT EXISTS `region_code` varchar(20) DEFAULT NULL COMMENT '行政区划代码' AFTER `parent_id`;
ALTER TABLE `sys_dept` ADD COLUMN IF NOT EXISTS `region_level` tinyint(1) DEFAULT '0' COMMENT '区域级别（1自治区 2市 3县 4乡）' AFTER `region_code`;

-- 扩展 sys_role 表，增加 data_scope_type 字段
ALTER TABLE `sys_role` ADD COLUMN IF NOT EXISTS `data_scope_type` varchar(20) DEFAULT '1' COMMENT '数据权限类型（1全部 2自定义 3本部门 4本部门及以下 5仅本人 6按地域）' AFTER `data_scope`;

-- ========================================================
-- 2. 非遗项目表
-- ========================================================
DROP TABLE IF EXISTS `ich_project`;
CREATE TABLE `ich_project` (
  `project_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '项目ID',
  `project_no` varchar(50) NOT NULL COMMENT '项目编号',
  `project_name` varchar(200) NOT NULL COMMENT '项目名称',
  `project_category` varchar(50) DEFAULT NULL COMMENT '非遗类别（民间文学、传统音乐、传统舞蹈、传统戏剧、曲艺、传统体育、传统美术、传统技艺、传统医药、民俗）',
  `protection_level` varchar(20) DEFAULT NULL COMMENT '保护级别（1国家级 2自治区级 3市级 4县级）',
  `batch_no` varchar(50) DEFAULT NULL COMMENT '批次号（如：第五批）',
  `region_code` varchar(20) NOT NULL COMMENT '所属地区代码',
  `region_name` varchar(100) DEFAULT NULL COMMENT '所属地区名称',
  `ethnic_group` varchar(50) DEFAULT NULL COMMENT '所属民族（壮族、瑶族、苗族、侗族、仫佬族、毛南族、回族、京族、水族、彝族、仡佬族、汉族等）',
  `pattern_type` varchar(100) DEFAULT NULL COMMENT '纹样类型（壮锦纹样、铜鼓纹样、刺绣纹样等）',
  `project_intro` text COMMENT '项目简介',
  `project_content` longtext COMMENT '项目内容（富文本）',
  `protection_measures` text COMMENT '保护措施',
  `inheritance_status` text COMMENT '传承状况',
  `historical_origin` text COMMENT '历史渊源',
  `current_status` varchar(20) DEFAULT '0' COMMENT '审核状态（0草稿 1乡镇初审 2县级复审 3市级终审 4自治区发布 5已归档 -1已驳回）',
  `submit_by` bigint(20) DEFAULT NULL COMMENT '提交人ID',
  `submit_time` datetime DEFAULT NULL COMMENT '提交时间',
  `publish_time` datetime DEFAULT NULL COMMENT '发布时间',
  `view_count` int(11) DEFAULT '0' COMMENT '浏览次数',
  `is_top` tinyint(1) DEFAULT '0' COMMENT '是否置顶（0否 1是）',
  `cover_image` varchar(500) DEFAULT NULL COMMENT '封面图片URL',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`project_id`),
  UNIQUE KEY `idx_project_no` (`project_no`),
  KEY `idx_category` (`project_category`),
  KEY `idx_region` (`region_code`),
  KEY `idx_status` (`current_status`),
  KEY `idx_level` (`protection_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='非遗项目表';

-- ========================================================
-- 3. 传承人表
-- ========================================================
DROP TABLE IF EXISTS `ich_inheritor`;
CREATE TABLE `ich_inheritor` (
  `inheritor_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '传承人ID',
  `inheritor_no` varchar(50) NOT NULL COMMENT '传承人编号',
  `inheritor_name` varchar(100) NOT NULL COMMENT '姓名',
  `gender` char(1) DEFAULT '0' COMMENT '性别（0男 1女 2未知）',
  `birth_date` date DEFAULT NULL COMMENT '出生日期',
  `id_card` varchar(18) DEFAULT NULL COMMENT '身份证号',
  `ethnic_group` varchar(50) DEFAULT NULL COMMENT '民族',
  `education` varchar(50) DEFAULT NULL COMMENT '学历',
  `project_id` bigint(20) DEFAULT NULL COMMENT '关联项目ID',
  `project_name` varchar(200) DEFAULT NULL COMMENT '关联项目名称',
  `inheritor_level` varchar(20) DEFAULT NULL COMMENT '传承人级别（1国家级 2自治区级 3市级 4县级）',
  `batch_no` varchar(50) DEFAULT NULL COMMENT '批次号',
  `region_code` varchar(20) NOT NULL COMMENT '所属地区代码',
  `region_name` varchar(100) DEFAULT NULL COMMENT '所属地区名称',
  `address` varchar(300) DEFAULT NULL COMMENT '详细地址',
  `phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `email` varchar(100) DEFAULT NULL COMMENT '电子邮箱',
  `work_unit` varchar(200) DEFAULT NULL COMMENT '工作单位',
  `inheritance_story` text COMMENT '传承经历',
  `art_skills` text COMMENT '技艺特点',
  `honors` text COMMENT '获得荣誉',
  `photo_url` varchar(500) DEFAULT NULL COMMENT '照片URL',
  `current_status` varchar(20) DEFAULT '0' COMMENT '审核状态',
  `submit_by` bigint(20) DEFAULT NULL COMMENT '提交人ID',
  `user_id` bigint(20) DEFAULT NULL COMMENT '关联系统用户ID',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`inheritor_id`),
  UNIQUE KEY `idx_inheritor_no` (`inheritor_no`),
  KEY `idx_project` (`project_id`),
  KEY `idx_region` (`region_code`),
  KEY `idx_level` (`inheritor_level`),
  KEY `idx_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='传承人表';

-- ========================================================
-- 4. 审核记录表
-- ========================================================
DROP TABLE IF EXISTS `ich_audit_record`;
CREATE TABLE `ich_audit_record` (
  `record_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `business_type` varchar(50) NOT NULL COMMENT '业务类型（PROJECT项目 INHERITOR传承人 ACTIVITY活动）',
  `business_id` bigint(20) NOT NULL COMMENT '业务ID',
  `business_name` varchar(200) DEFAULT NULL COMMENT '业务名称',
  `from_status` varchar(20) DEFAULT NULL COMMENT '原状态',
  `to_status` varchar(20) NOT NULL COMMENT '目标状态',
  `audit_opinion` text COMMENT '审核意见',
  `audit_result` char(1) DEFAULT '1' COMMENT '审核结果（1通过 0驳回）',
  `audit_by` bigint(20) NOT NULL COMMENT '审核人ID',
  `audit_name` varchar(100) DEFAULT NULL COMMENT '审核人姓名',
  `audit_dept` varchar(100) DEFAULT NULL COMMENT '审核部门',
  `audit_region` varchar(20) DEFAULT NULL COMMENT '审核人所属地区',
  `audit_time` datetime DEFAULT NULL COMMENT '审核时间',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`record_id`),
  KEY `idx_business` (`business_type`, `business_id`),
  KEY `idx_audit_by` (`audit_by`),
  KEY `idx_audit_time` (`audit_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='审核记录表';

-- ========================================================
-- 5. 多媒体资源表
-- ========================================================
DROP TABLE IF EXISTS `ich_media_resource`;
CREATE TABLE `ich_media_resource` (
  `resource_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '资源ID',
  `business_type` varchar(50) NOT NULL COMMENT '业务类型（PROJECT项目 INHERITOR传承人）',
  `business_id` bigint(20) NOT NULL COMMENT '业务ID',
  `resource_type` varchar(20) NOT NULL COMMENT '资源类型（IMAGE图片 AUDIO音频 VIDEO视频 DOCUMENT文档）',
  `resource_name` varchar(200) DEFAULT NULL COMMENT '资源名称',
  `original_name` varchar(200) DEFAULT NULL COMMENT '原始文件名',
  `file_suffix` varchar(20) DEFAULT NULL COMMENT '文件后缀',
  `file_size` bigint(20) DEFAULT '0' COMMENT '文件大小（字节）',
  `file_path` varchar(500) NOT NULL COMMENT '文件路径',
  `file_url` varchar(500) NOT NULL COMMENT '文件访问URL',
  `thumbnail_url` varchar(500) DEFAULT NULL COMMENT '缩略图URL（图片类型）',
  `duration` int(11) DEFAULT NULL COMMENT '时长（秒，音视频类型）',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序序号',
  `is_cover` tinyint(1) DEFAULT '0' COMMENT '是否封面（0否 1是）',
  `description` varchar(500) DEFAULT NULL COMMENT '资源描述',
  `upload_by` bigint(20) DEFAULT NULL COMMENT '上传人ID',
  `upload_time` datetime DEFAULT NULL COMMENT '上传时间',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`resource_id`),
  KEY `idx_business` (`business_type`, `business_id`),
  KEY `idx_type` (`resource_type`),
  KEY `idx_upload` (`upload_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='多媒体资源表';

-- ========================================================
-- 6. 评论表
-- ========================================================
DROP TABLE IF EXISTS `ich_comment`;
CREATE TABLE `ich_comment` (
  `comment_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '评论ID',
  `project_id` bigint(20) NOT NULL COMMENT '项目ID',
  `parent_id` bigint(20) DEFAULT '0' COMMENT '父评论ID（0为顶级评论）',
  `ancestors` varchar(500) DEFAULT '' COMMENT '祖级列表',
  `content` text NOT NULL COMMENT '评论内容',
  `comment_by` bigint(20) NOT NULL COMMENT '评论人ID',
  `comment_name` varchar(100) DEFAULT NULL COMMENT '评论人姓名',
  `comment_avatar` varchar(500) DEFAULT NULL COMMENT '评论人头像',
  `comment_type` char(1) DEFAULT '0' COMMENT '评论者类型（0公众 1传承人 2管理员）',
  `reply_to` bigint(20) DEFAULT NULL COMMENT '回复对象ID',
  `reply_name` varchar(100) DEFAULT NULL COMMENT '回复对象姓名',
  `like_count` int(11) DEFAULT '0' COMMENT '点赞数',
  `is_top` tinyint(1) DEFAULT '0' COMMENT '是否置顶',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1待审核 2已屏蔽）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`comment_id`),
  KEY `idx_project` (`project_id`),
  KEY `idx_parent` (`parent_id`),
  KEY `idx_user` (`comment_by`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='评论表';

-- ========================================================
-- 7. 活动表
-- ========================================================
DROP TABLE IF EXISTS `ich_activity`;
CREATE TABLE `ich_activity` (
  `activity_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '活动ID',
  `activity_no` varchar(50) NOT NULL COMMENT '活动编号',
  `activity_name` varchar(200) NOT NULL COMMENT '活动名称',
  `activity_type` varchar(50) DEFAULT NULL COMMENT '活动类型（展览、演出、培训、比赛、体验等）',
  `activity_desc` text COMMENT '活动描述',
  `cover_image` varchar(500) DEFAULT NULL COMMENT '封面图片',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `registration_start` datetime DEFAULT NULL COMMENT '报名开始时间',
  `registration_end` datetime DEFAULT NULL COMMENT '报名结束时间',
  `location` varchar(300) NOT NULL COMMENT '活动地点',
  `region_code` varchar(20) DEFAULT NULL COMMENT '所属地区代码',
  `region_name` varchar(100) DEFAULT NULL COMMENT '所属地区名称',
  `max_participants` int(11) DEFAULT '0' COMMENT '人数上限（0不限）',
  `current_participants` int(11) DEFAULT '0' COMMENT '当前报名人数',
  `contact_name` varchar(100) DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `organizer` varchar(200) DEFAULT NULL COMMENT '主办单位',
  `co_organizer` varchar(200) DEFAULT NULL COMMENT '协办单位',
  `current_status` varchar(20) DEFAULT '0' COMMENT '审核状态',
  `is_public` tinyint(1) DEFAULT '1' COMMENT '是否公开（0否 1是）',
  `view_count` int(11) DEFAULT '0' COMMENT '浏览次数',
  `create_by` bigint(20) DEFAULT NULL COMMENT '创建人ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) DEFAULT NULL COMMENT '更新人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `del_flag` char(1) DEFAULT '0' COMMENT '删除标志',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`activity_id`),
  UNIQUE KEY `idx_activity_no` (`activity_no`),
  KEY `idx_region` (`region_code`),
  KEY `idx_status` (`current_status`),
  KEY `idx_time` (`start_time`, `end_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='活动表';

-- ========================================================
-- 8. 活动报名表
-- ========================================================
DROP TABLE IF EXISTS `ich_activity_signup`;
CREATE TABLE `ich_activity_signup` (
  `signup_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '报名ID',
  `activity_id` bigint(20) NOT NULL COMMENT '活动ID',
  `activity_name` varchar(200) DEFAULT NULL COMMENT '活动名称',
  `signup_name` varchar(100) NOT NULL COMMENT '报名人姓名',
  `signup_phone` varchar(20) NOT NULL COMMENT '报名人电话',
  `signup_email` varchar(100) DEFAULT NULL COMMENT '报名人邮箱',
  `id_card` varchar(18) DEFAULT NULL COMMENT '身份证号',
  `gender` char(1) DEFAULT '0' COMMENT '性别',
  `age` int(11) DEFAULT NULL COMMENT '年龄',
  `user_id` bigint(20) DEFAULT NULL COMMENT '关联用户ID（已登录用户）',
  `signup_count` int(11) DEFAULT '1' COMMENT '报名人数',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `status` char(1) DEFAULT '0' COMMENT '状态（0待确认 1已确认 2已取消 3已拒绝）',
  `check_in_time` datetime DEFAULT NULL COMMENT '签到时间',
  `create_time` datetime DEFAULT NULL COMMENT '报名时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`signup_id`),
  UNIQUE KEY `idx_activity_user` (`activity_id`, `user_id`),
  KEY `idx_activity` (`activity_id`),
  KEY `idx_user` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='活动报名表';

-- ========================================================
-- 9. 访问统计表
-- ========================================================
DROP TABLE IF EXISTS `ich_visit_log`;
CREATE TABLE `ich_visit_log` (
  `log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志ID',
  `business_type` varchar(50) DEFAULT NULL COMMENT '业务类型（PROJECT项目 ACTIVITY活动）',
  `business_id` bigint(20) DEFAULT NULL COMMENT '业务ID',
  `business_name` varchar(200) DEFAULT NULL COMMENT '业务名称',
  `visit_by` bigint(20) DEFAULT NULL COMMENT '访问人ID',
  `visit_ip` varchar(128) DEFAULT NULL COMMENT '访问IP',
  `visit_location` varchar(255) DEFAULT NULL COMMENT '访问地点',
  `user_agent` varchar(500) DEFAULT NULL COMMENT '浏览器UA',
  `visit_time` datetime DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`log_id`),
  KEY `idx_business` (`business_type`, `business_id`),
  KEY `idx_time` (`visit_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='访问统计表';

-- ========================================================
-- 10. 初始化字典数据
-- ========================================================

-- 非遗类别字典
INSERT INTO `sys_dict_type` (`dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `remark`) VALUES
('非遗类别', 'ich_category', '0', 'admin', NOW(), '非物质文化遗产项目类别'),
('保护级别', 'ich_protection_level', '0', 'admin', NOW(), '非遗项目保护级别'),
('民族', 'ich_ethnic_group', '0', 'admin', NOW(), '广西各民族'),
('纹样类型', 'ich_pattern_type', '0', 'admin', NOW(), '广西特色纹样类型'),
('审核状态', 'ich_audit_status', '0', 'admin', NOW(), '项目审核状态'),
('活动类型', 'ich_activity_type', '0', 'admin', NOW(), '非遗活动类型'),
('资源类型', 'ich_resource_type', '0', 'admin', NOW(), '多媒体资源类型');

-- 非遗类别字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '民间文学', '1', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(2, '传统音乐', '2', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(3, '传统舞蹈', '3', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(4, '传统戏剧', '4', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(5, '曲艺', '5', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(6, '传统体育、游艺与杂技', '6', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(7, '传统美术', '7', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(8, '传统技艺', '8', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(9, '传统医药', '9', 'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(10, '民俗', '10', 'ich_category', '', 'default', 'N', '0', 'admin', NOW());

-- 保护级别字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '国家级', '1', 'ich_protection_level', '', 'danger', 'N', '0', 'admin', NOW()),
(2, '自治区级', '2', 'ich_protection_level', '', 'warning', 'N', '0', 'admin', NOW()),
(3, '市级', '3', 'ich_protection_level', '', 'primary', 'N', '0', 'admin', NOW()),
(4, '县级', '4', 'ich_protection_level', '', 'info', 'N', '0', 'admin', NOW());

-- 民族字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '壮族', '1', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(2, '汉族', '2', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(3, '瑶族', '3', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(4, '苗族', '4', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(5, '侗族', '5', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(6, '仫佬族', '6', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(7, '毛南族', '7', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(8, '回族', '8', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(9, '京族', '9', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(10, '水族', '10', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(11, '彝族', '11', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(12, '仡佬族', '12', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW());

-- 纹样类型字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '壮锦纹样', '1', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(2, '铜鼓纹样', '2', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(3, '刺绣纹样', '3', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(4, '蜡染纹样', '4', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(5, '银饰纹样', '5', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(6, '竹编纹样', '6', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(7, '木雕纹样', '7', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(8, '陶艺纹样', '8', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW());

-- 审核状态字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '草稿', '0', 'ich_audit_status', '', 'info', 'N', '0', 'admin', NOW()),
(2, '乡镇初审', '1', 'ich_audit_status', '', 'primary', 'N', '0', 'admin', NOW()),
(3, '县级复审', '2', 'ich_audit_status', '', 'primary', 'N', '0', 'admin', NOW()),
(4, '市级终审', '3', 'ich_audit_status', '', 'warning', 'N', '0', 'admin', NOW()),
(5, '自治区发布', '4', 'ich_audit_status', '', 'success', 'N', '0', 'admin', NOW()),
(6, '已归档', '5', 'ich_audit_status', '', 'default', 'N', '0', 'admin', NOW()),
(7, '已驳回', '-1', 'ich_audit_status', '', 'danger', 'N', '0', 'admin', NOW());

-- 活动类型字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '展览展示', '1', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(2, '演出表演', '2', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(3, '培训教学', '3', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(4, '比赛竞技', '4', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(5, '体验互动', '5', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(6, '节庆活动', '6', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(7, '学术研讨', '7', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW());

-- 资源类型字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '图片', 'IMAGE', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(2, '音频', 'AUDIO', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(3, '视频', 'VIDEO', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(4, '文档', 'DOCUMENT', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW());

-- ========================================================
-- 11. 初始化部门数据（广西行政区划）
-- ========================================================

-- 自治区级
INSERT INTO `sys_dept` (`parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `region_code`, `region_level`) VALUES
(0, '0', '广西壮族自治区文化和旅游厅', 0, '', '', '', '0', '0', 'admin', NOW(), '450000', 1);

-- 市级（示例：桂林市、南宁市）
SET @dept_id = LAST_INSERT_ID();
INSERT INTO `sys_dept` (`parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `region_code`, `region_level`) VALUES
(@dept_id, '0,' + CAST(@dept_id AS CHAR), '桂林市文化广电和旅游局', 1, '', '', '', '0', '0', 'admin', NOW(), '450300', 2),
(@dept_id, '0,' + CAST(@dept_id AS CHAR), '南宁市文化广电和旅游局', 2, '', '', '', '0', '0', 'admin', NOW(), '450100', 2);

-- 县级（示例：阳朔县）
SET @guilin_id = LAST_INSERT_ID();
INSERT INTO `sys_dept` (`parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `region_code`, `region_level`) VALUES
(@guilin_id, '0,' + CAST(@dept_id AS CHAR) + ',' + CAST(@guilin_id AS CHAR), '阳朔县文化广电体育和旅游局', 1, '', '', '', '0', '0', 'admin', NOW(), '450321', 3);

-- ========================================================
-- 12. 初始化角色数据
-- ========================================================
INSERT INTO `sys_role` (`role_name`, `role_key`, `role_sort`, `data_scope`, `data_scope_type`, `status`, `del_flag`, `create_by`, `create_time`, `remark`) VALUES
('自治区非遗管理员', 'ich_admin_region', 1, '6', '6', '0', '0', 'admin', NOW(), '自治区级非遗管理员，可管理全区数据'),
('市级非遗管理员', 'ich_admin_city', 2, '6', '6', '0', '0', 'admin', NOW(), '市级非遗管理员，可管理本市及下属区县数据'),
('县级非遗管理员', 'ich_admin_county', 3, '6', '6', '0', '0', 'admin', NOW(), '县级非遗管理员，仅可管理本县数据'),
('乡镇非遗管理员', 'ich_admin_town', 4, '6', '6', '0', '0', 'admin', NOW(), '乡镇级非遗管理员，仅可管理本乡镇数据'),
('传承人', 'ich_inheritor', 5, '5', '5', '0', '0', 'admin', NOW(), '非遗项目传承人，可管理自己的项目'),
('公众用户', 'ich_public', 6, '5', '5', '0', '0', 'admin', NOW(), '普通公众用户，仅浏览和互动');

-- ========================================================
-- 13. 初始化用户数据
-- ========================================================

-- 自治区管理员
INSERT INTO `sys_user` (`dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `create_by`, `create_time`, `region_code`) VALUES
(1, 'gxadmin', '自治区管理员', '02', 'gxadmin@ich.com', '13800138001', '0', '', '$2a$10$7JB720yubVS2hv9H4V3JcezQO1NqVh0yE4n1jJt8vQqQqQqQqQqQq', '0', '0', '', NULL, 'admin', NOW(), '450000');

-- 桂林市管理员
SET @user_id = LAST_INSERT_ID();
INSERT INTO `sys_user` (`dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `create_by`, `create_time`, `region_code`) VALUES
(2, 'gladmin', '桂林市管理员', '02', 'gladmin@ich.com', '13800138002', '0', '', '$2a$10$7JB720yubVS2hv9H4V3JcezQO1NqVh0yE4n1jJt8vQqQqQqQqQqQq', '0', '0', '', NULL, 'admin', NOW(), '450300');

-- 阳朔县管理员
SET @user_id2 = LAST_INSERT_ID();
INSERT INTO `sys_user` (`dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `create_by`, `create_time`, `region_code`) VALUES
(3, 'ysadmin', '阳朔县管理员', '02', 'ysadmin@ich.com', '13800138003', '0', '', '$2a$10$7JB720yubVS2hv9H4V3JcezQO1NqVh0yE4n1jJt8vQqQqQqQqQqQq', '0', '0', '', NULL, 'admin', NOW(), '450321');

-- 传承人用户
SET @user_id3 = LAST_INSERT_ID();
INSERT INTO `sys_user` (`dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `create_by`, `create_time`, `region_code`) VALUES
(3, 'inheritor1', '张传承人', '01', 'inheritor1@ich.com', '13800138004', '0', '', '$2a$10$7JB720yubVS2hv9H4V3JcezQO1NqVh0yE4n1jJt8vQqQqQqQqQqQq', '0', '0', '', NULL, 'admin', NOW(), '450321');

-- 公众用户
SET @user_id4 = LAST_INSERT_ID();
INSERT INTO `sys_user` (`dept_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `create_by`, `create_time`, `region_code`) VALUES
(3, 'public1', '普通用户', '00', 'public1@ich.com', '13800138005', '1', '', '$2a$10$7JB720yubVS2hv9H4V3JcezQO1NqVh0yE4n1jJt8vQqQqQqQqQqQq', '0', '0', '', NULL, 'admin', NOW(), '450321');

-- 用户角色关联
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES
(@user_id, 3), -- 自治区管理员
(@user_id2, 4), -- 桂林市管理员
(@user_id3, 5), -- 阳朔县管理员
(@user_id4, 6), -- 传承人
(LAST_INSERT_ID(), 7); -- 公众用户

-- ========================================================
-- 14. 初始化菜单数据
-- ========================================================
INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `remark`) VALUES
('非遗管理', 0, 1, 'ich', NULL, 1, 0, 'M', '0', '0', NULL, 'el-icon-collection', 'admin', NOW(), '非遗资源管理模块'),
('项目管理', (SELECT menu_id FROM sys_menu WHERE menu_name = '非遗管理' LIMIT 1), 1, 'project', 'ich/project/index', 1, 0, 'C', '0', '0', 'ich:project:list', 'el-icon-document', 'admin', NOW(), '非遗项目管理'),
('项目审核', (SELECT menu_id FROM sys_menu WHERE menu_name = '非遗管理' LIMIT 1), 2, 'audit', 'ich/audit/index', 1, 0, 'C', '0', '0', 'ich:audit:list', 'el-icon-check', 'admin', NOW(), '项目审核管理'),
('传承人管理', (SELECT menu_id FROM sys_menu WHERE menu_name = '非遗管理' LIMIT 1), 3, 'inheritor', 'ich/inheritor/index', 1, 0, 'C', '0', '0', 'ich:inheritor:list', 'el-icon-user', 'admin', NOW(), '传承人管理'),
('活动管理', (SELECT menu_id FROM sys_menu WHERE menu_name = '非遗管理' LIMIT 1), 4, 'activity', 'ich/activity/index', 1, 0, 'C', '0', '0', 'ich:activity:list', 'el-icon-calendar', 'admin', NOW(), '活动管理'),
('评论管理', (SELECT menu_id FROM sys_menu WHERE menu_name = '非遗管理' LIMIT 1), 5, 'comment', 'ich/comment/index', 1, 0, 'C', '0', '0', 'ich:comment:list', 'el-icon-chat-dot-square', 'admin', NOW(), '评论管理'),
('数据统计', (SELECT menu_id FROM sys_menu WHERE menu_name = '非遗管理' LIMIT 1), 6, 'statistics', 'ich/statistics/index', 1, 0, 'C', '0', '0', 'ich:statistics:view', 'el-icon-data-line', 'admin', NOW(), '数据统计分析'),
('数字展厅', 0, 2, 'exhibition', NULL, 1, 0, 'M', '0', '0', NULL, 'el-icon-magic-stick', 'admin', NOW(), '数字展厅模块'),
('项目展示', (SELECT menu_id FROM sys_menu WHERE menu_name = '数字展厅' LIMIT 1), 1, 'projects', 'ich/exhibition/projects', 1, 0, 'C', '0', '0', 'ich:exhibition:projects', 'el-icon-view', 'admin', NOW(), '非遗项目展示'),
('项目详情', (SELECT menu_id FROM sys_menu WHERE menu_name = '数字展厅' LIMIT 1), 2, 'detail/:id', 'ich/exhibition/detail', 1, 0, 'C', '1', '0', 'ich:exhibition:detail', 'el-icon-document', 'admin', NOW(), '项目详情页');

-- 角色菜单关联（为管理员角色分配所有菜单）
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`)
SELECT 3, menu_id FROM sys_menu WHERE menu_name LIKE '%非遗%' OR menu_name LIKE '%数字%'
UNION
SELECT 4, menu_id FROM sys_menu WHERE menu_name LIKE '%非遗%' OR menu_name LIKE '%数字%'
UNION
SELECT 5, menu_id FROM sys_menu WHERE menu_name LIKE '%非遗%' OR menu_name LIKE '%数字%';

-- ========================================================
-- 15. 插入示例数据
-- ========================================================

-- 示例非遗项目
INSERT INTO `ich_project` (`project_no`, `project_name`, `project_category`, `protection_level`, `batch_no`, `region_code`, `region_name`, `ethnic_group`, `pattern_type`, `project_intro`, `current_status`, `submit_by`, `submit_time`, `publish_time`, `view_count`, `create_by`, `create_time`) VALUES
('GX2024001', '壮族织锦技艺', '8', '1', '第一批', '450000', '广西壮族自治区', '壮族', '壮锦纹样', '壮族织锦技艺是广西壮族传统手工技艺，以棉纱为经，丝绒为纬，采用通经断纬的织法，织出各种精美图案。', '4', 1, NOW(), NOW(), 1250, 'admin', NOW()),
('GX2024002', '瑶族长鼓舞', '3', '2', '第三批', '450300', '桂林市', '瑶族', '', '瑶族长鼓舞是瑶族传统舞蹈，表演者手持长鼓，边击边舞，动作刚劲有力，节奏明快。', '4', 2, NOW(), NOW(), 890, 'admin', NOW()),
('GX2024003', '苗族蜡染技艺', '7', '2', '第四批', '450321', '阳朔县', '苗族', '蜡染纹样', '苗族蜡染是苗族传统手工技艺，用蜡刀蘸熔蜡在布上绘制图案，再经浸染、去蜡等工序制成。', '4', 3, NOW(), NOW(), 650, 'admin', NOW());

-- 示例传承人
INSERT INTO `ich_inheritor` (`inheritor_no`, `inheritor_name`, `gender`, `birth_date`, `ethnic_group`, `project_id`, `project_name`, `inheritor_level`, `batch_no`, `region_code`, `region_name`, `address`, `phone`, `inheritance_story`, `current_status`, `user_id`, `create_by`, `create_time`) VALUES
('CR2024001', '李绣娘', '1', '1965-03-15', '壮族', 1, '壮族织锦技艺', '1', '第三批', '450000', '广西南宁市', '南宁市青秀区民族大道1号', '13800138011', '自幼跟随母亲学习织锦技艺，至今已有40余年，熟练掌握各种传统纹样织法。', '4', 4, 'admin', NOW()),
('CR2024002', '王鼓手', '0', '1970-08-20', '瑶族', 2, '瑶族长鼓舞', '2', '第四批', '450300', '广西桂林市', '桂林市秀峰区解放路2号', '13800138012', '从小学习长鼓舞，是家族第四代传人，多次参加全国性演出。', '4', 5, 'admin', NOW());

-- 示例活动
INSERT INTO `ich_activity` (`activity_no`, `activity_name`, `activity_type`, `activity_desc`, `start_time`, `end_time`, `registration_start`, `registration_end`, `location`, `region_code`, `region_name`, `max_participants`, `contact_name`, `contact_phone`, `organizer`, `current_status`, `is_public`, `create_by`, `create_time`) VALUES
('HD2024001', '2024年广西非遗展演周', '2', '集中展示广西各地优秀非遗项目，包括传统音乐、舞蹈、戏剧等表演。', '2024-06-10 09:00:00', '2024-06-16 18:00:00', '2024-05-01 00:00:00', '2024-06-05 23:59:59', '南宁国际会展中心', '450100', '南宁市', 500, '张经理', '0771-1234567', '广西壮族自治区文化和旅游厅', '4', 1, 1, NOW()),
('HD2024002', '壮族织锦技艺培训班', '3', '面向非遗爱好者和从业者的专业培训班，由国家级传承人授课。', '2024-07-01 09:00:00', '2024-07-07 17:00:00', '2024-06-01 00:00:00', '2024-06-25 23:59:59', '南宁市民族博物馆', '450100', '南宁市', 30, '李老师', '13800138020', '南宁市文化广电和旅游局', '4', 1, 1, NOW());

-- 示例评论
INSERT INTO `ich_comment` (`project_id`, `parent_id`, `ancestors`, `content`, `comment_by`, `comment_name`, `comment_type`, `like_count`, `status`, `create_time`) VALUES
(1, 0, '0', '壮锦真的太美了！作为广西人感到骄傲！', 5, '普通用户', '0', 25, '0', NOW()),
(1, 1, '0,1', '谢谢支持！欢迎来我们工坊参观体验。', 4, '李绣娘', '1', 8, '0', NOW()),
(2, 0, '0', '长鼓舞的表演非常震撼，希望有更多机会看到。', 5, '普通用户', '0', 12, '0', NOW());

COMMIT;
