-- =======================================
-- 修复字典数据中文编码问题
-- 请在 MySQL 客户端中执行，确保连接字符集为 utf8mb4
-- =======================================

SET NAMES utf8mb4;
USE `ry-vue`;

-- ===== 1. 删除已有的乱码字典数据 =====

DELETE FROM sys_dict_data WHERE dict_type = 'ich_category';
DELETE FROM sys_dict_data WHERE dict_type = 'ich_protection_level';
DELETE FROM sys_dict_data WHERE dict_type = 'ich_audit_status';
DELETE FROM sys_dict_data WHERE dict_type = 'ich_ethnic_group';
DELETE FROM sys_dict_data WHERE dict_type = 'ich_pattern_type';
DELETE FROM sys_dict_data WHERE dict_type = 'ich_activity_type';
DELETE FROM sys_dict_data WHERE dict_type = 'ich_resource_type';

DELETE FROM sys_dict_type WHERE dict_type IN (
  'ich_category', 'ich_protection_level', 'ich_audit_status',
  'ich_ethnic_group', 'ich_pattern_type', 'ich_activity_type', 'ich_resource_type'
);

-- ===== 2. 重新插入字典类型 =====

INSERT INTO sys_dict_type (dict_name, dict_type, status, create_by, create_time, remark) VALUES
('非遗类别', 'ich_category', '0', 'admin', NOW(), '非物质文化遗产项目类别'),
('保护级别', 'ich_protection_level', '0', 'admin', NOW(), '非遗项目保护级别'),
('民族', 'ich_ethnic_group', '0', 'admin', NOW(), '广西各民族'),
('纹样类型', 'ich_pattern_type', '0', 'admin', NOW(), '广西特色纹样类型'),
('审核状态', 'ich_audit_status', '0', 'admin', NOW(), '项目审核状态'),
('活动类型', 'ich_activity_type', '0', 'admin', NOW(), '非遗活动类型'),
('资源类型', 'ich_resource_type', '0', 'admin', NOW(), '多媒体资源类型');

-- ===== 3. 重新插入字典值 =====

-- 非遗类别（10种）
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time) VALUES
(1,  '民间文学',              '1',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(2,  '传统音乐',              '2',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(3,  '传统舞蹈',              '3',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(4,  '传统戏剧',              '4',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(5,  '曲艺',                  '5',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(6,  '传统体育、游艺与杂技',  '6',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(7,  '传统美术',              '7',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(8,  '传统技艺',              '8',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(9,  '传统医药',              '9',  'ich_category', '', 'default', 'N', '0', 'admin', NOW()),
(10, '民俗',                  '10', 'ich_category', '', 'default', 'N', '0', 'admin', NOW());

-- 保护级别（4级：县、市、省/自治区、国家）
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time) VALUES
(1, '国家级',    '1', 'ich_protection_level', '', 'danger',  'N', '0', 'admin', NOW()),
(2, '自治区级',  '2', 'ich_protection_level', '', 'warning', 'N', '0', 'admin', NOW()),
(3, '市级',      '3', 'ich_protection_level', '', 'primary', 'N', '0', 'admin', NOW()),
(4, '县级',      '4', 'ich_protection_level', '', 'info',    'N', '0', 'admin', NOW());

-- 审核状态
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time) VALUES
(1, '草稿',       '0',  'ich_audit_status', '', 'info',    'N', '0', 'admin', NOW()),
(2, '乡镇初审',   '1',  'ich_audit_status', '', 'primary', 'N', '0', 'admin', NOW()),
(3, '县级复审',   '2',  'ich_audit_status', '', 'primary', 'N', '0', 'admin', NOW()),
(4, '市级终审',   '3',  'ich_audit_status', '', 'warning', 'N', '0', 'admin', NOW()),
(5, '已发布',     '4',  'ich_audit_status', '', 'success', 'N', '0', 'admin', NOW()),
(6, '已归档',     '5',  'ich_audit_status', '', 'default', 'N', '0', 'admin', NOW()),
(7, '已驳回',     '-1', 'ich_audit_status', '', 'danger',  'N', '0', 'admin', NOW());

-- 民族
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time) VALUES
(1,  '壮族',   '壮族',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(2,  '汉族',   '汉族',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(3,  '瑶族',   '瑶族',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(4,  '苗族',   '苗族',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(5,  '侗族',   '侗族',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(6,  '仫佬族', '仫佬族', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(7,  '毛南族', '毛南族', 'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(8,  '京族',   '京族',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(9,  '水族',   '水族',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(10, '彝族',   '彝族',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW()),
(11, '其他',   '其他',   'ich_ethnic_group', '', 'default', 'N', '0', 'admin', NOW());

-- 纹样类型
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time) VALUES
(1, '壮锦纹样', '壮锦纹样', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(2, '苗绣纹样', '苗绣纹样', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(3, '侗绣纹样', '侗绣纹样', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(4, '瑶绣纹样', '瑶绣纹样', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(5, '铜鼓纹样', '铜鼓纹样', 'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW()),
(6, '其他',     '其他',     'ich_pattern_type', '', 'default', 'N', '0', 'admin', NOW());

-- 活动类型
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time) VALUES
(1, '展览', '展览', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(2, '演出', '演出', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(3, '培训', '培训', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(4, '比赛', '比赛', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(5, '体验', '体验', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW()),
(6, '讲座', '讲座', 'ich_activity_type', '', 'default', 'N', '0', 'admin', NOW());

-- 资源类型
INSERT INTO sys_dict_data (dict_sort, dict_label, dict_value, dict_type, css_class, list_class, is_default, status, create_by, create_time) VALUES
(1, '图片', 'IMAGE',    'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(2, '音频', 'AUDIO',    'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(3, '视频', 'VIDEO',    'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW()),
(4, '文档', 'DOCUMENT', 'ich_resource_type', '', 'default', 'N', '0', 'admin', NOW());

SELECT '字典数据修复完成！' AS result;
