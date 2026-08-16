USE `ry-vue`;

-- 先清空所有菜单数据，重新插入
DELETE FROM sys_menu WHERE menu_id > 0;

-- 插入系统管理菜单
INSERT INTO sys_menu VALUES (1, '系统管理', 0, 1, 'system', NULL, '', 1, 0, 'M', '0', '0', NULL, 'system', 'admin', NOW(), '', NULL, '系统管理目录');
INSERT INTO sys_menu VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', 1, 0, 'M', '0', '0', NULL, 'monitor', 'admin', NOW(), '', NULL, '系统监控目录');
INSERT INTO sys_menu VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', 1, 0, 'M', '0', '0', NULL, 'tool', 'admin', NOW(), '', NULL, '系统工具目录');
INSERT INTO sys_menu VALUES (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', 0, 0, 'M', '0', '0', NULL, 'guide', 'admin', NOW(), '', NULL, '若依官网地址');

-- 插入用户管理
INSERT INTO sys_menu VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', NOW(), '', NULL, '用户管理菜单');
INSERT INTO sys_menu VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', NOW(), '', NULL, '角色管理菜单');
INSERT INTO sys_menu VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', NOW(), '', NULL, '菜单管理菜单');
INSERT INTO sys_menu VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', NOW(), '', NULL, '部门管理菜单');
INSERT INTO sys_menu VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', NOW(), '', NULL, '岗位管理菜单');
INSERT INTO sys_menu VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', NOW(), '', NULL, '字典管理菜单');
INSERT INTO sys_menu VALUES (106, '参数管理', 1, 7, 'config', 'system/config/index', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', NOW(), '', NULL, '参数管理菜单');
INSERT INTO sys_menu VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', NOW(), '', NULL, '通知公告菜单');
INSERT INTO sys_menu VALUES (108, '日志管理', 1, 9, 'log', '', '', 1, 0, 'M', '0', '0', NULL, 'log', 'admin', NOW(), '', NULL, '日志管理菜单');

-- 插入监控菜单
INSERT INTO sys_menu VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', NOW(), '', NULL, '在线用户菜单');
INSERT INTO sys_menu VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', NOW(), '', NULL, '定时任务菜单');
INSERT INTO sys_menu VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', NOW(), '', NULL, '数据监控菜单');
INSERT INTO sys_menu VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', NOW(), '', NULL, '服务监控菜单');
INSERT INTO sys_menu VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', NOW(), '', NULL, '缓存监控菜单');
INSERT INTO sys_menu VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', NOW(), '', NULL, '缓存列表菜单');

-- 插入工具菜单
INSERT INTO sys_menu VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', NOW(), '', NULL, '表单构建菜单');
INSERT INTO sys_menu VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', NOW(), '', NULL, '代码生成菜单');
INSERT INTO sys_menu VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', NOW(), '', NULL, '系统接口菜单');

-- 插入日志子菜单
INSERT INTO sys_menu VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', NOW(), '', NULL, '操作日志菜单');
INSERT INTO sys_menu VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', NOW(), '', NULL, '登录日志菜单');

-- 插入非遗管理主菜单
INSERT INTO sys_menu VALUES (2000, '非遗管理', 0, 5, 'ich', NULL, '', 1, 0, 'M', '0', '0', NULL, 'star', 'admin', NOW(), '', NULL, '非遗管理目录');

-- 插入非遗子菜单
INSERT INTO sys_menu VALUES (2001, '项目管理', 2000, 1, 'project', 'ich/project/index', '', 1, 0, 'C', '0', '0', 'ich:project:list', 'documentation', 'admin', NOW(), '', NULL, '非遗项目管理菜单');
INSERT INTO sys_menu VALUES (2002, '活动管理', 2000, 2, 'activity', 'ich/activity/index', '', 1, 0, 'C', '0', '0', 'ich:activity:list', 'calendar', 'admin', NOW(), '', NULL, '非遗活动管理菜单');
INSERT INTO sys_menu VALUES (2003, '传承人管理', 2000, 3, 'inheritor', 'ich/inheritor/index', '', 1, 0, 'C', '0', '0', 'ich:inheritor:list', 'user', 'admin', NOW(), '', NULL, '非遗传承人管理菜单');
INSERT INTO sys_menu VALUES (2004, '数据统计', 2000, 4, 'statistics', 'ich/statistics/index', '', 1, 0, 'C', '0', '0', 'ich:statistics:view', 'chart', 'admin', NOW(), '', NULL, '非遗数据统计菜单');
INSERT INTO sys_menu VALUES (2005, '审核管理', 2000, 5, 'audit', 'ich/audit/index', '', 1, 0, 'C', '0', '0', 'ich:audit:list', 'edit', 'admin', NOW(), '', NULL, '非遗审核管理菜单');
INSERT INTO sys_menu VALUES (2006, '展示中心', 2000, 6, 'exhibition', 'ich/exhibition/index', '', 1, 0, 'C', '0', '0', 'ich:exhibition:view', 'picture', 'admin', NOW(), '', NULL, '非遗展示中心菜单');

-- 插入项目管理按钮权限
INSERT INTO sys_menu VALUES (2011, '项目查询', 2001, 1, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:project:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2012, '项目新增', 2001, 2, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:project:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2013, '项目修改', 2001, 3, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:project:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2014, '项目删除', 2001, 4, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:project:remove', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2015, '项目导出', 2001, 5, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:project:export', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2016, '项目提交', 2001, 6, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:project:submit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2017, '项目审核', 2001, 7, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:project:audit', '#', 'admin', NOW(), '', NULL, '');

-- 插入活动管理按钮权限
INSERT INTO sys_menu VALUES (2021, '活动查询', 2002, 1, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2022, '活动新增', 2002, 2, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2023, '活动修改', 2002, 3, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2024, '活动删除', 2002, 4, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:remove', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2025, '活动导出', 2002, 5, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:activity:export', '#', 'admin', NOW(), '', NULL, '');

-- 插入传承人管理按钮权限
INSERT INTO sys_menu VALUES (2031, '传承人查询', 2003, 1, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:inheritor:query', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2032, '传承人新增', 2003, 2, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:inheritor:add', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2033, '传承人修改', 2003, 3, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:inheritor:edit', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2034, '传承人删除', 2003, 4, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:inheritor:remove', '#', 'admin', NOW(), '', NULL, '');
INSERT INTO sys_menu VALUES (2035, '传承人导出', 2003, 5, '', NULL, '', 1, 0, 'F', '0', '0', 'ich:inheritor:export', '#', 'admin', NOW(), '', NULL, '');

-- 更新管理员角色的菜单权限
DELETE FROM sys_role_menu WHERE role_id = 1;
INSERT INTO sys_role_menu (role_id, menu_id) 
SELECT 1, menu_id FROM sys_menu WHERE status = '0';

SELECT '菜单数据修复完成！' AS result;
