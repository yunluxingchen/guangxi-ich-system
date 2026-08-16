SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

SELECT '=== REGION DISTRIBUTION ===' AS info;
SELECT region_name, region_code, count(*) as cnt FROM ich_project WHERE del_flag='0' GROUP BY region_code, region_name ORDER BY cnt DESC;

SELECT '=== YEAR DISTRIBUTION ===' AS info;
SELECT date_format(create_time, '%Y') as year_name, count(*) as cnt FROM ich_project WHERE del_flag='0' GROUP BY date_format(create_time, '%Y') ORDER BY year_name;

SELECT '=== DISTINCT REGION NAMES ===' AS info;
SELECT DISTINCT region_name FROM ich_project WHERE del_flag='0' ORDER BY region_name;
