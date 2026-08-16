-- ========================================================
-- 广西非物质文化遗产资源管理系统 - 数据库脚本
-- 基于 RuoYi-Vue3 框架
-- ========================================================

USE `guangxi_ich`;

-- ========================================================
-- 1. 扩展 RuoYi 系统表（使用存储过程安全添加列）
-- ========================================================

-- 创建安全添加列的存储过程
DROP PROCEDURE IF EXISTS add_column_if_not_exists;
DELIMITER $$
CREATE PROCEDURE add_column_if_not_exists()
BEGIN
    -- 为 sys_user 添加 region_code 字段
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = 'guangxi_ich' AND table_name = 'sys_user' AND column_name = 'region_code') THEN
        ALTER TABLE `sys_user` ADD COLUMN `region_code` varchar(20) DEFAULT NULL COMMENT '行政区划代码（地域权限）' AFTER `dept_id`;
    END IF;
    
    -- 为 sys_user 添加 user_type 字段
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = 'guangxi_ich' AND table_name = 'sys_user' AND column_name = 'user_type') THEN
        ALTER TABLE `sys_user` ADD COLUMN `user_type` varchar(20) DEFAULT '00' COMMENT '用户类型（00普通用户 01传承人 02管理员）' AFTER `region_code`;
    END IF;
    
    -- 为 sys_dept 添加 region_code 字段
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = 'guangxi_ich' AND table_name = 'sys_dept' AND column_name = 'region_code') THEN
        ALTER TABLE `sys_dept` ADD COLUMN `region_code` varchar(20) DEFAULT NULL COMMENT '行政区划代码' AFTER `parent_id`;
    END IF;
    
    -- 为 sys_dept 添加 region_level 字段
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = 'guangxi_ich' AND table_name = 'sys_dept' AND column_name = 'region_level') THEN
        ALTER TABLE `sys_dept` ADD COLUMN `region_level` tinyint(1) DEFAULT '0' COMMENT '区域级别（1自治区 2市 3县 4乡）' AFTER `region_code`;
    END IF;
    
    -- 为 sys_role 添加 data_scope_type 字段
    IF NOT EXISTS (SELECT * FROM information_schema.columns WHERE table_schema = 'guangxi_ich' AND table_name = 'sys_role' AND column_name = 'data_scope_type') THEN
        ALTER TABLE `sys_role` ADD COLUMN `data_scope_type` varchar(20) DEFAULT '1' COMMENT '数据权限类型（1全部 2自定义 3本部门 4本部门及以下 5仅本人 6按地域）' AFTER `data_scope`;
    END IF;
END$$
DELIMITER ;

-- 执行存储过程
CALL add_column_if_not_exists();

-- 删除存储过程
DROP PROCEDURE IF EXISTS add_column_if_not_exists;

-- ========================================================
-- 2. 非遗项目表
-- ========================================================
DROP TABLE IF EXISTS `ich_project`;
CREATE TABLE `ich_project` (
  `project_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '项目ID',
  `project_no` varchar(50) NOT NULL COMMENT '项目编号',
  `project_name` varchar(200) NOT NULL COMMENT '项目名称',
  `project_category` varchar(50) DEFAULT NULL COMMENT '非遗类别',
  `protection_level` varchar(20) DEFAULT NULL COMMENT '保护级别（1国家级 2自治区级 3市级 4县级）',
  `batch_no` varchar(50) DEFAULT NULL COMMENT '批次号',
  `region_code` varchar(20) NOT NULL COMMENT '所属地区代码',
  `region_name` varchar(100) DEFAULT NULL COMMENT '所属地区名称',
  `ethnic_group` varchar(50) DEFAULT NULL COMMENT '所属民族',
  `pattern_type` varchar(100) DEFAULT NULL COMMENT '纹样类型',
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
  `inheritor_level` varchar(20) DEFAULT NULL COMMENT '传承人级别',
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
  `business_type` varchar(50) NOT NULL COMMENT '业务类型',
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
  `business_type` varchar(50) NOT NULL COMMENT '业务类型',
  `business_id` bigint(20) NOT NULL COMMENT '业务ID',
  `resource_type` varchar(20) NOT NULL COMMENT '资源类型',
  `resource_name` varchar(200) DEFAULT NULL COMMENT '资源名称',
  `original_name` varchar(200) DEFAULT NULL COMMENT '原始文件名',
  `file_suffix` varchar(20) DEFAULT NULL COMMENT '文件后缀',
  `file_size` bigint(20) DEFAULT '0' COMMENT '文件大小（字节）',
  `file_path` varchar(500) NOT NULL COMMENT '文件路径',
  `file_url` varchar(500) NOT NULL COMMENT '文件访问URL',
  `thumbnail_url` varchar(500) DEFAULT NULL COMMENT '缩略图URL',
  `duration` int(11) DEFAULT NULL COMMENT '时长（秒）',
  `sort_order` int(11) DEFAULT '0' COMMENT '排序序号',
  `is_cover` tinyint(1) DEFAULT '0' COMMENT '是否封面',
  `description` varchar(500) DEFAULT NULL COMMENT '资源描述',
  `upload_by` bigint(20) DEFAULT NULL COMMENT '上传人ID',
  `upload_time` datetime DEFAULT NULL COMMENT '上传时间',
  `status` char(1) DEFAULT '0' COMMENT '状态',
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
  `parent_id` bigint(20) DEFAULT '0' COMMENT '父评论ID',
  `ancestors` varchar(500) DEFAULT '' COMMENT '祖级列表',
  `content` text NOT NULL COMMENT '评论内容',
  `comment_by` bigint(20) NOT NULL COMMENT '评论人ID',
  `comment_name` varchar(100) DEFAULT NULL COMMENT '评论人姓名',
  `comment_avatar` varchar(500) DEFAULT NULL COMMENT '评论人头像',
  `comment_type` char(1) DEFAULT '0' COMMENT '评论者类型',
  `reply_to` bigint(20) DEFAULT NULL COMMENT '回复对象ID',
  `reply_name` varchar(100) DEFAULT NULL COMMENT '回复对象姓名',
  `like_count` int(11) DEFAULT '0' COMMENT '点赞数',
  `is_top` tinyint(1) DEFAULT '0' COMMENT '是否置顶',
  `status` char(1) DEFAULT '0' COMMENT '状态',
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
  `activity_type` varchar(50) DEFAULT NULL COMMENT '活动类型',
  `activity_desc` text COMMENT '活动描述',
  `cover_image` varchar(500) DEFAULT NULL COMMENT '封面图片',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `registration_start` datetime DEFAULT NULL COMMENT '报名开始时间',
  `registration_end` datetime DEFAULT NULL COMMENT '报名结束时间',
  `location` varchar(300) NOT NULL COMMENT '活动地点',
  `region_code` varchar(20) DEFAULT NULL COMMENT '所属地区代码',
  `region_name` varchar(100) DEFAULT NULL COMMENT '所属地区名称',
  `max_participants` int(11) DEFAULT '0' COMMENT '人数上限',
  `current_participants` int(11) DEFAULT '0' COMMENT '当前报名人数',
  `contact_name` varchar(100) DEFAULT NULL COMMENT '联系人',
  `contact_phone` varchar(20) DEFAULT NULL COMMENT '联系电话',
  `organizer` varchar(200) DEFAULT NULL COMMENT '主办单位',
  `co_organizer` varchar(200) DEFAULT NULL COMMENT '协办单位',
  `current_status` varchar(20) DEFAULT '0' COMMENT '审核状态',
  `is_public` tinyint(1) DEFAULT '1' COMMENT '是否公开',
  `view_count` int(11) DEFAULT '0' COMMENT '浏览次数',
  `create_by` bigint(20) DEFAULT NULL COMMENT '创建人ID',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` bigint(20) DEFAULT NULL COMMENT '更新人ID',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `status` char(1) DEFAULT '0' COMMENT '状态',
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
  `user_id` bigint(20) DEFAULT NULL COMMENT '关联用户ID',
  `signup_count` int(11) DEFAULT '1' COMMENT '报名人数',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  `status` char(1) DEFAULT '0' COMMENT '状态',
  `check_in_time` datetime DEFAULT NULL COMMENT '签到时间',
  `create_time` datetime DEFAULT NULL COMMENT '报名时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`signup_id`),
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
  `business_type` varchar(50) DEFAULT NULL COMMENT '业务类型',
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
(5, '织锦纹样', '5', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(6, '银饰纹样', '6', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW());

-- 审核状态字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '草稿', '0', 'ich_audit_status', '', 'info', 'Y', '0', 'admin', NOW()),
(2, '乡镇初审中', '1', 'ich_audit_status', '', 'primary', 'N', '0', 'admin', NOW()),
(3, '县级复审中', '2', 'ich_audit_status', '', 'primary', 'N', '0', 'admin', NOW()),
(4, '市级终审中', '3', 'ich_audit_status', '', 'primary', 'N', '0', 'admin', NOW()),
(5, '已发布', '4', 'ich_audit_status', '', 'success', 'N', '0', 'admin', NOW()),
(6, '已归档', '5', 'ich_audit_status', '', 'default', 'N', '0', 'admin', NOW()),
(7, '已驳回', '-1', 'ich_audit_status', '', 'danger', 'N', '0', 'admin', NOW());

-- 活动类型字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '展览', '1', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(2, '演出', '2', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(3, '培训', '3', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(4, '比赛', '4', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(5, '体验', '5', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW());

-- 资源类型字典值
INSERT INTO `sys_dict_data` (`dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`) VALUES
(1, '图片', 'IMAGE', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(2, '音频', 'AUDIO', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(3, '视频', 'VIDEO', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(4, '文档', 'DOCUMENT', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW());

-- ========================================================
-- 11. 初始化菜单
-- ========================================================

-- 非遗管理菜单
INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`) VALUES
('非遗管理', 0, 5, 'ich', NULL, NULL, '', 1, 0, 'M', '0', '0', '', 'star', 'admin', NOW());

SET @ich_menu_id = LAST_INSERT_ID();

-- 非遗项目管理
INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`) VALUES
('非遗项目', @ich_menu_id, 1, 'project', 'ich/project/index', NULL, '', 1, 0, 'C', '0', '0', 'ich:project:list', 'documentation', 'admin', NOW());

SET @project_menu_id = LAST_INSERT_ID();

INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`) VALUES
('项目查询', @project_menu_id, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:project:query', '#', 'admin', NOW()),
('项目新增', @project_menu_id, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:project:add', '#', 'admin', NOW()),
('项目修改', @project_menu_id, 3, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:project:edit', '#', 'admin', NOW()),
('项目删除', @project_menu_id, 4, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:project:remove', '#', 'admin', NOW()),
('项目审核', @project_menu_id, 5, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:project:audit', '#', 'admin', NOW());

-- 数字展厅
INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`) VALUES
('数字展厅', @ich_menu_id, 2, 'exhibition', 'ich/exhibition/projects', NULL, '', 1, 0, 'C', '0', '0', 'ich:exhibition:list', 'example', 'admin', NOW());

-- 数据统计
INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`) VALUES
('数据统计', @ich_menu_id, 3, 'statistics', 'ich/statistics/index', NULL, '', 1, 0, 'C', '0', '0', 'ich:statistics:query', 'chart', 'admin', NOW());

-- 活动管理
INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`) VALUES
('活动管理', @ich_menu_id, 4, 'activity', 'ich/activity/index', NULL, '', 1, 0, 'C', '0', '0', 'ich:activity:list', 'date', 'admin', NOW());

SET @activity_menu_id = LAST_INSERT_ID();

INSERT INTO `sys_menu` (`menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`) VALUES
('活动查询', @activity_menu_id, 1, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:query', '#', 'admin', NOW()),
('活动新增', @activity_menu_id, 2, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:add', '#', 'admin', NOW()),
('活动修改', @activity_menu_id, 3, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:edit', '#', 'admin', NOW()),
('活动删除', @activity_menu_id, 4, '', NULL, NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:remove', '#', 'admin', NOW());

-- ========================================================
-- 12. 初始化演示数据
-- ========================================================

-- 示例非遗项目
INSERT INTO `ich_project` (`project_no`, `project_name`, `project_category`, `protection_level`, `batch_no`, `region_code`, `region_name`, `ethnic_group`, `pattern_type`, `project_intro`, `current_status`, `view_count`, `create_by`, `create_time`) VALUES
('ICH20240001', '壮族铜鼓习俗', '10', '1', '第一批', '450000', '广西壮族自治区', '1', '2', '壮族铜鼓习俗是壮族人民在长期的历史发展过程中形成的独特文化现象，铜鼓在壮族社会中具有重要的地位和作用。', '4', 1256, 'admin', NOW()),
('ICH20240002', '桂剧', '4', '2', '第二批', '450300', '桂林市', '2', NULL, '桂剧是广西主要的地方剧种之一，流行于广西桂林、柳州等地，具有悠久的历史和独特的艺术风格。', '4', 856, 'admin', NOW()),
('ICH20240003', '壮锦织造技艺', '8', '1', '第一批', '450000', '广西壮族自治区', '1', '1', '壮锦是壮族人民独创的纺织工艺品，具有悠久的历史和独特的民族风格，是中国四大名锦之一。', '4', 2341, 'admin', NOW()),
('ICH20240004', '瑶族盘王节', '10', '2', '第二批', '451400', '崇左市', '3', NULL, '瑶族盘王节是瑶族人民祭祀祖先盘王的盛大节日，是瑶族最重要的传统节日之一。', '4', 678, 'admin', NOW()),
('ICH20240005', '侗族大歌', '2', '1', '第一批', '451000', '柳州市', '5', NULL, '侗族大歌是侗族民间合唱音乐的代表，以其多声部、无指挥、无伴奏的独特演唱方式闻名于世。', '4', 1892, 'admin', NOW());

-- 示例活动
INSERT INTO `ich_activity` (`activity_no`, `activity_name`, `activity_type`, `activity_desc`, `start_time`, `end_time`, `registration_start`, `registration_end`, `location`, `region_code`, `region_name`, `max_participants`, `contact_name`, `contact_phone`, `organizer`, `current_status`, `create_by`, `create_time`) VALUES
('ACT20240001', '壮族铜鼓文化展览', '1', '展示壮族铜鼓的历史、制作工艺和文化内涵', DATE_ADD(NOW(), INTERVAL 7 DAY), DATE_ADD(NOW(), INTERVAL 14 DAY), NOW(), DATE_ADD(NOW(), INTERVAL 5 DAY), '广西民族博物馆', '450000', '广西壮族自治区', 200, '李主任', '0771-12345678', '广西文化和旅游厅', '4', 1, NOW()),
('ACT20240002', '壮锦织造技艺体验活动', '5', '亲手体验壮锦织造，感受非遗魅力', DATE_ADD(NOW(), INTERVAL 10 DAY), DATE_ADD(NOW(), INTERVAL 10 DAY), NOW(), DATE_ADD(NOW(), INTERVAL 8 DAY), '南宁市群众艺术馆', '450100', '南宁市', 30, '王老师', '0771-87654321', '南宁市文化广电和旅游局', '4', 1, NOW());

-- ========================================================
-- 完成
-- ========================================================
SELECT '数据库初始化完成！' AS message;
