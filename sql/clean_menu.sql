SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

USE `ry-vue`;

-- 删除非非遗相关的菜单（保留首页menu_id=0和非遗管理menu_id>=2000）
-- 先删除角色菜单关联
DELETE FROM sys_role_menu WHERE menu_id IN (
    SELECT menu_id FROM sys_menu 
    WHERE menu_id > 0 AND menu_id < 2000
);

-- 删除系统管理、系统监控、系统工具、若依官网等菜单
DELETE FROM sys_menu WHERE menu_id > 0 AND menu_id < 2000;

-- 更新管理员角色的菜单权限（只保留首页和非遗管理）
DELETE FROM sys_role_menu WHERE role_id = 1;
INSERT INTO sys_role_menu (role_id, menu_id) 
SELECT 1, menu_id FROM sys_menu WHERE status = '0';

-- 查看剩余的菜单
SELECT menu_id, menu_name, parent_id, path, menu_type, icon 
FROM sys_menu 
WHERE status = '0' 
ORDER BY parent_id, order_num;
