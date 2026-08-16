SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

SELECT '=== ICH_INHERITOR TABLE STRUCTURE ===' AS info;
DESCRIBE ich_inheritor;

SELECT '=== INHERITOR DATA (first 5) ===' AS info;
SELECT inheritor_id, inheritor_name, project_id, project_name, inheritor_level FROM ich_inheritor LIMIT 5;

SELECT '=== CHECK FOR PROJECT-INHERITOR RELATION TABLE ===' AS info;
SHOW TABLES LIKE '%inheritor%';
SHOW TABLES LIKE '%project_inheritor%';
SHOW TABLES LIKE '%relation%';

SELECT '=== PROJECT 29 (六堡茶) DETAILS ===' AS info;
SELECT project_id, project_name FROM ich_project WHERE project_id = 29;

SELECT '=== INHERITORS WITH project_id=29 ===' AS info;
SELECT inheritor_id, inheritor_name, project_id, project_name FROM ich_inheritor WHERE project_id = 29;

SELECT '=== ALL INHERITOR project_id VALUES ===' AS info;
SELECT DISTINCT project_id, project_name FROM ich_inheritor ORDER BY project_id;
