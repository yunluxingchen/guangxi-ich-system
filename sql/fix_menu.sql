USE `ry-vue`;

-- 设置字符集
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- 更新系统菜单名称
UPDATE sys_menu SET menu_name = '系统管理' WHERE menu_id = 1;
UPDATE sys_menu SET menu_name = '系统监控' WHERE menu_id = 2;
UPDATE sys_menu SET menu_name = '系统工具' WHERE menu_id = 3;
UPDATE sys_menu SET menu_name = '若依官网' WHERE menu_id = 4;
UPDATE sys_menu SET menu_name = '用户管理' WHERE menu_id = 100;
UPDATE sys_menu SET menu_name = '角色管理' WHERE menu_id = 101;
UPDATE sys_menu SET menu_name = '菜单管理' WHERE menu_id = 102;
UPDATE sys_menu SET menu_name = '部门管理' WHERE menu_id = 103;
UPDATE sys_menu SET menu_name = '岗位管理' WHERE menu_id = 104;
UPDATE sys_menu SET menu_name = '字典管理' WHERE menu_id = 105;
UPDATE sys_menu SET menu_name = '参数管理' WHERE menu_id = 106;
UPDATE sys_menu SET menu_name = '通知公告' WHERE menu_id = 107;
UPDATE sys_menu SET menu_name = '日志管理' WHERE menu_id = 108;
UPDATE sys_menu SET menu_name = '在线用户' WHERE menu_id = 109;
UPDATE sys_menu SET menu_name = '定时任务' WHERE menu_id = 110;
UPDATE sys_menu SET menu_name = '数据监控' WHERE menu_id = 111;
UPDATE sys_menu SET menu_name = '服务监控' WHERE menu_id = 112;
UPDATE sys_menu SET menu_name = '缓存监控' WHERE menu_id = 113;
UPDATE sys_menu SET menu_name = '缓存列表' WHERE menu_id = 114;
UPDATE sys_menu SET menu_name = '表单构建' WHERE menu_id = 115;
UPDATE sys_menu SET menu_name = '代码生成' WHERE menu_id = 116;
UPDATE sys_menu SET menu_name = '系统接口' WHERE menu_id = 117;
UPDATE sys_menu SET menu_name = '操作日志' WHERE menu_id = 500;
UPDATE sys_menu SET menu_name = '登录日志' WHERE menu_id = 501;

-- 删除可能存在的非遗菜单（避免重复）
DELETE FROM sys_menu WHERE menu_id >= 2000 AND menu_id < 3000;

-- 添加非遗管理主菜单
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time) VALUES
(2000, '非遗管理', 0, 1, 'ich', NULL, 1, 0, 'M', '0', '0', NULL, 'el-icon-collection', 'admin', NOW());

-- 添加非遗子菜单
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time) VALUES
(2001, '项目管理', 2000, 1, 'project', 'ich/project/index', 1, 0, 'C', '0', '0', 'ich:project:list', 'el-icon-document', 'admin', NOW()),
(2002, '活动管理', 2000, 2, 'activity', 'ich/activity/index', 1, 0, 'C', '0', '0', 'ich:activity:list', 'el-icon-s-promotion', 'admin', NOW()),
(2003, '传承人管理', 2000, 3, 'inheritor', 'ich/inheritor/index', 1, 0, 'C', '0', '0', 'ich:inheritor:list', 'el-icon-user-solid', 'admin', NOW()),
(2004, '数据统计', 2000, 4, 'statistics', 'ich/statistics/index', 1, 0, 'C', '0', '0', 'ich:statistics:view', 'el-icon-data-analysis', 'admin', NOW()),
(2005, '审核管理', 2000, 5, 'audit', 'ich/audit/index', 1, 0, 'C', '0', '0', 'ich:audit:list', 'el-icon-edit-outline', 'admin', NOW()),
(2006, '展示中心', 2000, 6, 'exhibition', 'ich/exhibition/index', 1, 0, 'C', '0', '0', 'ich:exhibition:view', 'el-icon-picture', 'admin', NOW());

-- 添加项目管理的按钮权限
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, create_by, create_time) VALUES
(2011, '项目查询', 2001, 1, '', NULL, 'F', '0', '0', 'ich:project:query', 'admin', NOW()),
(2012, '项目新增', 2001, 2, '', NULL, 'F', '0', '0', 'ich:project:add', 'admin', NOW()),
(2013, '项目修改', 2001, 3, '', NULL, 'F', '0', '0', 'ich:project:edit', 'admin', NOW()),
(2014, '项目删除', 2001, 4, '', NULL, 'F', '0', '0', 'ich:project:remove', 'admin', NOW()),
(2015, '项目导出', 2001, 5, '', NULL, 'F', '0', '0', 'ich:project:export', 'admin', NOW()),
(2016, '项目提交', 2001, 6, '', NULL, 'F', '0', '0', 'ich:project:submit', 'admin', NOW()),
(2017, '项目审核', 2001, 7, '', NULL, 'F', '0', '0', 'ich:project:audit', 'admin', NOW());

-- 添加活动管理的按钮权限
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, create_by, create_time) VALUES
(2021, '活动查询', 2002, 1, '', NULL, 'F', '0', '0', 'ich:activity:query', 'admin', NOW()),
(2022, '活动新增', 2002, 2, '', NULL, 'F', '0', '0', 'ich:activity:add', 'admin', NOW()),
(2023, '活动修改', 2002, 3, '', NULL, 'F', '0', '0', 'ich:activity:edit', 'admin', NOW()),
(2024, '活动删除', 2002, 4, '', NULL, 'F', '0', '0', 'ich:activity:remove', 'admin', NOW()),
(2025, '活动导出', 2002, 5, '', NULL, 'F', '0', '0', 'ich:activity:export', 'admin', NOW());

-- 添加传承人管理的按钮权限
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, create_by, create_time) VALUES
(2031, '传承人查询', 2003, 1, '', NULL, 'F', '0', '0', 'ich:inheritor:query', 'admin', NOW()),
(2032, '传承人新增', 2003, 2, '', NULL, 'F', '0', '0', 'ich:inheritor:add', 'admin', NOW()),
(2033, '传承人修改', 2003, 3, '', NULL, 'F', '0', '0', 'ich:inheritor:edit', 'admin', NOW()),
(2034, '传承人删除', 2003, 4, '', NULL, 'F', '0', '0', 'ich:inheritor:remove', 'admin', NOW()),
(2035, '传承人导出', 2003, 5, '', NULL, 'F', '0', '0', 'ich:inheritor:export', 'admin', NOW());

SELECT '菜单修复完成！' AS message;
