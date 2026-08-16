SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- 将所有新插入的评论 status 从 '1' 改为 '0'（可直接显示）
UPDATE ich_comment SET status = '0' WHERE status = '1' AND del_flag = '0';

-- 验证
SELECT '=== COMMENTS STATUS CHECK ===' AS info;
SELECT status, COUNT(*) as cnt FROM ich_comment WHERE del_flag = '0' GROUP BY status;

SELECT '=== SAMPLE COMMENTS FOR PROJECT 29 ===' AS info;
SELECT comment_id, project_id, parent_id, comment_name, LEFT(content, 30) as content_preview, like_count, status, create_time 
FROM ich_comment WHERE project_id = 29 AND del_flag = '0' ORDER BY create_time;
