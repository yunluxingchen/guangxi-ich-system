SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

SELECT '=== FINAL COMMENT SUMMARY ===' AS info;
SELECT p.project_name, 
       SUM(CASE WHEN c.parent_id = 0 THEN 1 ELSE 0 END) as top_comments,
       SUM(CASE WHEN c.parent_id > 0 THEN 1 ELSE 0 END) as replies,
       COUNT(c.comment_id) as total
FROM ich_project p
LEFT JOIN ich_comment c ON p.project_id = c.project_id AND c.del_flag = '0' AND c.status = '0'
WHERE p.del_flag = '0' AND p.project_id IN (4,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34)
GROUP BY p.project_id, p.project_name
ORDER BY total DESC;

SELECT '=== TOURIST USER ACCOUNTS ===' AS info;
SELECT u.user_name, u.nick_name, r.role_id
FROM sys_user u
JOIN sys_user_role r ON u.user_id = r.user_id
WHERE u.user_name LIKE 'tourist_%'
ORDER BY u.user_id;
