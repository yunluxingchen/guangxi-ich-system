SET NAMES utf8mb4;

-- 1. 添加缺失的 ich:inheritor:submit 权限菜单项（按钮级别）
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
VALUES (2204, '传承人提交', 2003, 6, '', NULL, 1, 0, 'F', '0', '0', 'ich:inheritor:submit', '#', 'admin', sysdate(), '', NULL, '');

-- 2. 给传承人角色 (role_id=101) 添加缺失的权限
-- ich:inheritor:query (menu_id=2031) - 查看传承人详情
-- ich:inheritor:edit  (menu_id=2033) - 编辑自己的传承人信息
-- ich:inheritor:submit (menu_id=2204) - 提交传承人审核
INSERT IGNORE INTO sys_role_menu (role_id, menu_id) VALUES (101, 2031);
INSERT IGNORE INTO sys_role_menu (role_id, menu_id) VALUES (101, 2033);
INSERT IGNORE INTO sys_role_menu (role_id, menu_id) VALUES (101, 2204);

-- 3. 确保管理员角色也有这个新权限
INSERT IGNORE INTO sys_role_menu (role_id, menu_id) VALUES (100, 2204);
