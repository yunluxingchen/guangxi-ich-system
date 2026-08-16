SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

SELECT '=== COMMENT TABLE STRUCTURE ===' AS info;
DESCRIBE ich_comment;

SELECT '=== EXISTING COMMENTS ===' AS info;
SELECT * FROM ich_comment LIMIT 5;

SELECT '=== ALL PROJECT IDS ===' AS info;
SELECT project_id, project_name FROM ich_project WHERE del_flag='0' ORDER BY project_id;

SELECT '=== PUBLIC USER INFO ===' AS info;
SELECT user_id, user_name, nick_name FROM sys_user WHERE status='0' AND del_flag='0';
