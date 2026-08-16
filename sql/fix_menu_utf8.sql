SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;
SET collation_connection = utf8mb4_unicode_ci;

USE `ry-vue`;

-- 更新系统菜单
UPDATE sys_menu SET menu_name = _utf8mb4 '系统管理' WHERE menu_id = 1;
UPDATE sys_menu SET menu_name = _utf8mb4 '系统监控' WHERE menu_id = 2;
UPDATE sys_menu SET menu_name = _utf8mb4 '系统工具' WHERE menu_id = 3;
UPDATE sys_menu SET menu_name = _utf8mb4 '若依官网' WHERE menu_id = 4;

-- 更新非遗菜单
UPDATE sys_menu SET menu_name = _utf8mb4 '非遗管理' WHERE menu_id = 2000;
UPDATE sys_menu SET menu_name = _utf8mb4 '项目管理' WHERE menu_id = 2001;
UPDATE sys_menu SET menu_name = _utf8mb4 '活动管理' WHERE menu_id = 2002;
UPDATE sys_menu SET menu_name = _utf8mb4 '传承人管理' WHERE menu_id = 2003;
UPDATE sys_menu SET menu_name = _utf8mb4 '数据统计' WHERE menu_id = 2004;
UPDATE sys_menu SET menu_name = _utf8mb4 '审核管理' WHERE menu_id = 2005;
UPDATE sys_menu SET menu_name = _utf8mb4 '展示中心' WHERE menu_id = 2006;

-- 更新按钮权限菜单
UPDATE sys_menu SET menu_name = _utf8mb4 '项目查询' WHERE menu_id = 2011;
UPDATE sys_menu SET menu_name = _utf8mb4 '项目新增' WHERE menu_id = 2012;
UPDATE sys_menu SET menu_name = _utf8mb4 '项目修改' WHERE menu_id = 2013;
UPDATE sys_menu SET menu_name = _utf8mb4 '项目删除' WHERE menu_id = 2014;
UPDATE sys_menu SET menu_name = _utf8mb4 '项目导出' WHERE menu_id = 2015;
UPDATE sys_menu SET menu_name = _utf8mb4 '项目提交' WHERE menu_id = 2016;
UPDATE sys_menu SET menu_name = _utf8mb4 '项目审核' WHERE menu_id = 2017;

UPDATE sys_menu SET menu_name = _utf8mb4 '活动查询' WHERE menu_id = 2021;
UPDATE sys_menu SET menu_name = _utf8mb4 '活动新增' WHERE menu_id = 2022;
UPDATE sys_menu SET menu_name = _utf8mb4 '活动修改' WHERE menu_id = 2023;
UPDATE sys_menu SET menu_name = _utf8mb4 '活动删除' WHERE menu_id = 2024;
UPDATE sys_menu SET menu_name = _utf8mb4 '活动导出' WHERE menu_id = 2025;

UPDATE sys_menu SET menu_name = _utf8mb4 '传承人查询' WHERE menu_id = 2031;
UPDATE sys_menu SET menu_name = _utf8mb4 '传承人新增' WHERE menu_id = 2032;
UPDATE sys_menu SET menu_name = _utf8mb4 '传承人修改' WHERE menu_id = 2033;
UPDATE sys_menu SET menu_name = _utf8mb4 '传承人删除' WHERE menu_id = 2034;
UPDATE sys_menu SET menu_name = _utf8mb4 '传承人导出' WHERE menu_id = 2035;

SELECT '菜单名称修复完成' AS result;
