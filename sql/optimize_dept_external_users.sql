SET NAMES utf8mb4;
SET CHARACTER_SET_CLIENT = utf8mb4;

-- ============================================================
-- 部门优化说明（结合现实情况）：
-- 1. 「广西非遗管理中心」及其下设部、科 = 事业单位内设机构，仅挂接在编/管理端工作人员。
-- 2. 通过数字平台注册的「代表性传承人」「社会公众/游客」不属于内设科室人员，
--    单独挂在根级「数字平台外部账号」下，与管理中心并行，避免与「传承人服务科」等内部科室混淆。
-- ============================================================

-- 根级：与 dept_id=100 管理中心并列的外部账号体系
INSERT INTO sys_dept (dept_id, parent_id, ancestors, dept_name, order_num, leader, phone, email, status, del_flag, create_by, create_time)
VALUES
(110, 0, '0', '数字平台外部账号', 10, NULL, NULL, NULL, '0', '0', 'admin', NOW())
ON DUPLICATE KEY UPDATE
  parent_id = VALUES(parent_id),
  ancestors = VALUES(ancestors),
  dept_name = VALUES(dept_name),
  order_num = VALUES(order_num),
  status = '0',
  del_flag = '0',
  update_by = 'admin',
  update_time = NOW();

-- 子级：库外认定传承人（系统账号，非「传承人服务科」在编人员）
INSERT INTO sys_dept (dept_id, parent_id, ancestors, dept_name, order_num, leader, phone, email, status, del_flag, create_by, create_time)
VALUES
(111, 110, '0,110', '代表性传承人用户', 1, NULL, NULL, NULL, '0', '0', 'admin', NOW())
ON DUPLICATE KEY UPDATE
  parent_id = VALUES(parent_id),
  ancestors = VALUES(ancestors),
  dept_name = VALUES(dept_name),
  order_num = VALUES(order_num),
  status = '0',
  del_flag = '0',
  update_by = 'admin',
  update_time = NOW();

-- 子级：公众、游客等注册体验账号
INSERT INTO sys_dept (dept_id, parent_id, ancestors, dept_name, order_num, leader, phone, email, status, del_flag, create_by, create_time)
VALUES
(112, 110, '0,110', '社会公众用户', 2, NULL, NULL, NULL, '0', '0', 'admin', NOW())
ON DUPLICATE KEY UPDATE
  parent_id = VALUES(parent_id),
  ancestors = VALUES(ancestors),
  dept_name = VALUES(dept_name),
  order_num = VALUES(order_num),
  status = '0',
  del_flag = '0',
  update_by = 'admin',
  update_time = NOW();

-- 在编/管理端账号：保留在「项目管理科」（与常见超级管理员归属一致）
-- ichadmin 作为业务管理员，调整到「审核评估科」更贴近审核职责（可选；此处保持项目管理科以免与既有习惯冲突）
-- 若希望业务管理员在审核科，可将下一行 ichadmin 改为 104：
-- UPDATE sys_user SET dept_id = 104, update_time = NOW() WHERE user_id = 100;

-- 传承人系统账号 → 代表性传承人用户（非内部「传承人服务科」）
UPDATE sys_user SET dept_id = 111, update_time = NOW()
WHERE user_id IN (101, 103) AND del_flag = '0';

-- 公众、游客、未分配部门的公众测试号 → 社会公众用户
UPDATE sys_user SET dept_id = 112, update_time = NOW()
WHERE user_id IN (102, 104) AND del_flag = '0';

UPDATE sys_user SET dept_id = 112, update_time = NOW()
WHERE user_id BETWEEN 105 AND 112 AND del_flag = '0';

-- 验证
SELECT '=== DEPT TREE (top + external) ===' AS info;
SELECT dept_id, parent_id, ancestors, dept_name, order_num FROM sys_dept WHERE del_flag = '0' AND (parent_id = 0 OR parent_id = 110 OR dept_id = 110) ORDER BY parent_id, order_num;

SELECT '=== USER DEPT ASSIGNMENT ===' AS info;
SELECT u.user_id, u.user_name, u.nick_name, u.dept_id, d.dept_name
FROM sys_user u
LEFT JOIN sys_dept d ON u.dept_id = d.dept_id
WHERE u.del_flag = '0'
ORDER BY u.user_id;
