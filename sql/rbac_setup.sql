-- =======================================
-- 广西非遗资源管理系统 - 角色权限体系建设
-- 三种角色：非遗管理员 / 传承人 / 公众用户
-- =======================================

SET NAMES utf8mb4;
USE `ry-vue`;

-- ===================================================================
-- 一、创建三个角色
-- ===================================================================
INSERT INTO sys_role (role_id, role_name, role_key, role_sort, data_scope, menu_check_strictly, dept_check_strictly, status, del_flag, create_by, create_time, remark)
VALUES
(100, '非遗管理员', 'ich_admin',    3, '1', 1, 1, '0', '0', 'admin', NOW(), '非遗业务管理员，负责项目管理、传承人管理、活动管理、审核等'),
(101, '非遗传承人', 'ich_inheritor', 4, '5', 1, 1, '0', '0', 'admin', NOW(), '传承人用户，可管理自己的项目申报、查看审核状态、参与活动'),
(102, '公众用户',   'ich_public',    5, '5', 1, 1, '0', '0', 'admin', NOW(), '公众用户，可浏览展厅、参与活动报名、发表评论');


-- ===================================================================
-- 二、创建传承人工作台菜单
-- ===================================================================

-- 2100: 传承人工作台（顶级目录）
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES
(2100, '传承人工作台', 0, 4, 'workspace', NULL, '', 1, 0, 'M', '0', '0', '', 'peoples', 'admin', NOW());

-- 2101: 个人中心
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES
(2101, '个人中心', 2100, 1, 'center', 'ich/user/center', '', 1, 0, 'C', '0', '0', 'ich:user:center', 'user', 'admin', NOW());

-- 2102: 我的项目
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES
(2102, '我的项目', 2100, 2, 'myproject', 'ich/inheritor/myproject', '', 1, 0, 'C', '0', '0', 'ich:project:list', 'documentation', 'admin', NOW());

-- 2103: 活动参与
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES
(2103, '活动参与', 2100, 3, 'myactivity', 'ich/inheritor/myactivity', '', 1, 0, 'C', '0', '0', 'ich:activity:list', 'date', 'admin', NOW());

-- 2104-2109: 传承人-我的项目 按钮权限
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES
(2104, '项目查询',   2102, 1, '', '', '', 1, 0, 'F', '0', '0', 'ich:project:query',  '#', 'admin', NOW()),
(2105, '项目新增',   2102, 2, '', '', '', 1, 0, 'F', '0', '0', 'ich:project:add',    '#', 'admin', NOW()),
(2106, '项目修改',   2102, 3, '', '', '', 1, 0, 'F', '0', '0', 'ich:project:edit',   '#', 'admin', NOW()),
(2107, '项目提交',   2102, 4, '', '', '', 1, 0, 'F', '0', '0', 'ich:project:submit', '#', 'admin', NOW()),
(2108, '活动查询',   2103, 1, '', '', '', 1, 0, 'F', '0', '0', 'ich:activity:query', '#', 'admin', NOW()),
(2109, '活动报名',   2103, 2, '', '', '', 1, 0, 'F', '0', '0', 'ich:activity:signup','#', 'admin', NOW());


-- ===================================================================
-- 三、创建公众用户菜单（简化版，仅个人设置）
-- ===================================================================

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, query, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES
(2200, '我的空间', 0, 6, 'myspace', NULL, '', 1, 0, 'M', '0', '0', '', 'example', 'admin', NOW()),
(2201, '个人设置', 2200, 1, 'profile', 'ich/public/profile', '', 1, 0, 'C', '0', '0', '', 'user', 'admin', NOW()),
(2202, '我的报名', 2200, 2, 'mysignup', 'ich/public/mysignup', '', 1, 0, 'C', '0', '0', '', 'date', 'admin', NOW()),
(2203, '我的评论', 2200, 3, 'mycomment', 'ich/public/mycomment', '', 1, 0, 'C', '0', '0', '', 'message', 'admin', NOW());


-- ===================================================================
-- 四、角色-菜单关联
-- ===================================================================

-- 4.1 非遗管理员（ich_admin, role_id=100）
--   可看：非遗管理所有菜单(2000-2006 + 2011-2017 + 2021-2025 + 2031-2035)
INSERT INTO sys_role_menu (role_id, menu_id) VALUES
(100, 2000),
(100, 2001), (100, 2011), (100, 2012), (100, 2013), (100, 2014), (100, 2015), (100, 2016), (100, 2017),
(100, 2002), (100, 2021), (100, 2022), (100, 2023), (100, 2024), (100, 2025),
(100, 2003), (100, 2031), (100, 2032), (100, 2033), (100, 2034), (100, 2035),
(100, 2004),
(100, 2005),
(100, 2006);

-- 4.2 传承人（ich_inheritor, role_id=101）
--   可看：传承人工作台(2100-2109)
INSERT INTO sys_role_menu (role_id, menu_id) VALUES
(101, 2100),
(101, 2101),
(101, 2102), (101, 2104), (101, 2105), (101, 2106), (101, 2107),
(101, 2103), (101, 2108), (101, 2109);

-- 4.3 公众用户（ich_public, role_id=102）
--   可看：我的空间(2200-2203)
INSERT INTO sys_role_menu (role_id, menu_id) VALUES
(102, 2200),
(102, 2201),
(102, 2202),
(102, 2203);


-- ===================================================================
-- 五、创建测试用户账号
-- 密码均为 admin123（与系统默认一致，BCrypt加密）
-- ===================================================================

INSERT INTO sys_user (user_id, dept_id, user_name, nick_name, user_type, email, phonenumber, sex, avatar, password, status, del_flag, login_ip, create_by, create_time, remark)
VALUES
(100, 103, 'ichadmin', '非遗管理员张三', '00', 'ichadmin@gxich.com', '13900000001', '0', '',
 '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2',
 '0', '0', '', 'admin', NOW(), '非遗业务管理员测试账号'),

(101, 103, 'inheritor', '传承人谭湘光', '00', 'inheritor@gxich.com', '13900000002', '1', '',
 '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2',
 '0', '0', '', 'admin', NOW(), '传承人测试账号'),

(102, 103, 'visitor', '公众用户李明', '00', 'visitor@gxich.com', '13900000003', '0', '',
 '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2',
 '0', '0', '', 'admin', NOW(), '公众用户测试账号');


-- ===================================================================
-- 六、用户-角色关联
-- ===================================================================

INSERT INTO sys_user_role (user_id, role_id) VALUES
(100, 100),
(101, 101),
(102, 102);


-- ===================================================================
-- 七、将传承人用户关联到已有的传承人数据（谭湘光）
-- ===================================================================

UPDATE ich_inheritor SET user_id = 101 WHERE inheritor_no = 'CCR-003';


SELECT '权限体系创建完成！' AS result;
SELECT '账号: ichadmin   密码: admin123  角色: 非遗管理员' AS info
UNION ALL
SELECT '账号: inheritor  密码: admin123  角色: 传承人'
UNION ALL
SELECT '账号: visitor    密码: admin123  角色: 公众用户';
