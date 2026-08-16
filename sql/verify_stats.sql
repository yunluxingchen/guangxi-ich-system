SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

SELECT '=== New Region Query Result ===' AS info;
SELECT 
    CASE
        WHEN region_name REGEXP '^广西.+市' THEN REGEXP_SUBSTR(region_name, '^广西[^市]+市')
        WHEN region_name IS NOT NULL AND region_name != '' THEN region_name
        ELSE '未知地区'
    END as name,
    count(*) as value 
FROM ich_project 
WHERE del_flag = '0' 
GROUP BY name
ORDER BY value DESC;

SELECT '=== Year Query Result ===' AS info;
SELECT date_format(create_time, '%Y') as name, count(*) as value
FROM ich_project
WHERE del_flag = '0'
GROUP BY date_format(create_time, '%Y')
ORDER BY name;
