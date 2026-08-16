SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- 1. 将展示中心(2006)提升为顶级目录菜单
--    parent_id改为0，menu_type改为M，清空component，设置图标
UPDATE sys_menu SET parent_id = 0, menu_type = 'M', component = NULL, icon = 'guide', order_num = 3 WHERE menu_id = 2006;

-- 2. 添加三个子菜单
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES (2061, '数字展厅', 2006, 1, 'digital-hall', 'ich/exhibition/index', 'C', '0', '0', '', 'peoples', 'admin', NOW());

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES (2062, '传承人风采', 2006, 2, 'inheritor-showcase', 'ich/exhibition/inheritor', 'C', '0', '0', '', 'tree', 'admin', NOW());

INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, icon, create_by, create_time)
VALUES (2063, '非遗活动', 2006, 3, 'activity-public', 'ich/activity/list', 'C', '0', '0', '', 'date', 'admin', NOW());

-- 3. 为所有角色分配权限
-- 非遗管理员 (role_id=100)
INSERT IGNORE INTO sys_role_menu (role_id, menu_id) VALUES (100, 2006), (100, 2061), (100, 2062), (100, 2063);
-- 非遗传承人 (role_id=101) - 添加展示中心及其子菜单
INSERT IGNORE INTO sys_role_menu (role_id, menu_id) VALUES (101, 2006), (101, 2061), (101, 2062), (101, 2063);
-- 公众用户 (role_id=102) - 添加展示中心及其子菜单
INSERT IGNORE INTO sys_role_menu (role_id, menu_id) VALUES (102, 2006), (102, 2061), (102, 2062), (102, 2063);
