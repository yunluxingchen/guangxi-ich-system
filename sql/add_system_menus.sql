-- 补充系统管理核心菜单
-- 系统管理目录
INSERT INTO sys_menu VALUES(1, '系统管理', 0, 1, 'system', null, '', 1, 0, 'M', '0', '0', '', 'system', 'admin', NOW(), '', null, '系统管理目录');

-- 用户管理
INSERT INTO sys_menu VALUES(100, '用户管理', 1, 1, 'user', 'system/user/index', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', NOW(), '', null, '用户管理菜单');
-- 角色管理
INSERT INTO sys_menu VALUES(101, '角色管理', 1, 2, 'role', 'system/role/index', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', NOW(), '', null, '角色管理菜单');
-- 菜单管理
INSERT INTO sys_menu VALUES(102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', NOW(), '', null, '菜单管理菜单');
-- 字典管理
INSERT INTO sys_menu VALUES(105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', NOW(), '', null, '字典管理菜单');

-- 用户管理按钮
INSERT INTO sys_menu VALUES(1000, '用户查询', 100, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1001, '用户新增', 100, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1002, '用户修改', 100, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1003, '用户删除', 100, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1004, '用户导出', 100, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1005, '用户导入', 100, 6, '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1006, '重置密码', 100, 7, '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', NOW(), '', null, '');

-- 角色管理按钮
INSERT INTO sys_menu VALUES(1007, '角色查询', 101, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1008, '角色新增', 101, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1009, '角色修改', 101, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1010, '角色删除', 101, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1011, '角色导出', 101, 5, '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', NOW(), '', null, '');

-- 菜单管理按钮
INSERT INTO sys_menu VALUES(1012, '菜单查询', 102, 1, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1013, '菜单新增', 102, 2, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1014, '菜单修改', 102, 3, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1015, '菜单删除', 102, 4, '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', NOW(), '', null, '');

-- 字典管理按钮
INSERT INTO sys_menu VALUES(1025, '字典查询', 105, 1, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1026, '字典新增', 105, 2, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1027, '字典修改', 105, 3, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1028, '字典删除', 105, 4, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', NOW(), '', null, '');
INSERT INTO sys_menu VALUES(1029, '字典导出', 105, 5, '#', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', NOW(), '', null, '');

-- 给 ich_admin 角色(role_id=100) 分配系统管理菜单
INSERT INTO sys_role_menu (role_id, menu_id) VALUES
(100, 1),
(100, 100), (100, 1000), (100, 1001), (100, 1002), (100, 1003), (100, 1004), (100, 1005), (100, 1006),
(100, 101), (100, 1007), (100, 1008), (100, 1009), (100, 1010), (100, 1011),
(100, 102), (100, 1012), (100, 1013), (100, 1014), (100, 1015),
(100, 105), (100, 1025), (100, 1026), (100, 1027), (100, 1028), (100, 1029);
