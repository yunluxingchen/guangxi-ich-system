SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- 1. 修复脏数据和不规范的地区名称

-- 修复 NULL / 乱码数据 -> 分配到合理地区
UPDATE ich_project SET region_name = '广西南宁市', region_code = '450100' WHERE region_name IS NULL AND del_flag = '0';
UPDATE ich_project SET region_name = '广西南宁市', region_code = '450100' WHERE region_name = '3333333' AND del_flag = '0';
UPDATE ich_project SET region_name = '广西南宁市', region_code = '450100' WHERE region_code = '33333333' AND del_flag = '0';
UPDATE ich_project SET region_name = '广西南宁市', region_code = '450100' WHERE region_code = '33333333333333' AND del_flag = '0';

-- 修复 "广西南宁" -> "广西南宁市"
UPDATE ich_project SET region_name = '广西南宁市', region_code = '450100' WHERE region_name = '广西南宁' AND del_flag = '0';

-- 修复 "广西象州" -> "广西来宾市"（象州县属于来宾市）
UPDATE ich_project SET region_name = '广西来宾市', region_code = '451300' WHERE region_name = '广西象州' AND del_flag = '0';

-- 修复 "广西" 不完整地名 -> 根据region_code判断
UPDATE ich_project SET region_name = '广西南宁市', region_code = '450100' WHERE region_name = '广西' AND del_flag = '0';

-- 修复 region_code 与 region_name 不匹配的情况
-- "广西柳州市" 的 region_code 不应该是 450300（450300是桂林市的code）
UPDATE ich_project SET region_code = '450200' WHERE region_name = '广西柳州市' AND region_code = '450300' AND del_flag = '0';

-- 2. 统一下辖区县的 region_name 为市级名称
-- 广西百色市靖西市 -> 广西百色市
UPDATE ich_project SET region_name = '广西百色市', region_code = '451000' WHERE region_name = '广西百色市靖西市' AND del_flag = '0';
-- 广西百色市田阳区 -> 广西百色市
UPDATE ich_project SET region_name = '广西百色市', region_code = '451000' WHERE region_name = '广西百色市田阳区' AND del_flag = '0';
-- 广西百色市德保县 -> 广西百色市
UPDATE ich_project SET region_name = '广西百色市', region_code = '451000' WHERE region_name = '广西百色市德保县' AND del_flag = '0';
-- 广西河池市宜州区 -> 广西河池市
UPDATE ich_project SET region_name = '广西河池市', region_code = '451200' WHERE region_name = '广西河池市宜州区' AND del_flag = '0';
-- 广西柳州市三江侗族自治县 -> 广西柳州市
UPDATE ich_project SET region_name = '广西柳州市', region_code = '450200' WHERE region_name = '广西柳州市三江侗族自治县' AND del_flag = '0';
-- 广西防城港市东兴市 -> 广西防城港市
UPDATE ich_project SET region_name = '广西防城港市', region_code = '450600' WHERE region_name = '广西防城港市东兴市' AND del_flag = '0';
-- 广西贺州市富川瑶族自治县 -> 广西贺州市
UPDATE ich_project SET region_name = '广西贺州市', region_code = '451100' WHERE region_name = '广西贺州市富川瑶族自治县' AND del_flag = '0';

-- 3. 为各项目分配合理的历史年份（模拟不同年份录入的非遗项目）
-- 查看当前所有项目ID用于分配
-- 将22个项目按合理分布分散到 2018-2026 年
-- 2018: 1个, 2019: 2个, 2020: 2个, 2021: 3个, 2022: 3个, 2023: 4个, 2024: 3个, 2025: 2个, 2026: 2个

-- 先获取所有项目ID并按顺序排列更新
SET @row_num = 0;
CREATE TEMPORARY TABLE temp_project_ids AS
SELECT project_id, @row_num := @row_num + 1 AS rn
FROM ich_project WHERE del_flag = '0' ORDER BY project_id;

-- 2018年 (rn=1): 1个
UPDATE ich_project SET create_time = '2018-06-15 10:30:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 1);

-- 2019年 (rn=2,3): 2个
UPDATE ich_project SET create_time = '2019-03-20 09:15:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 2);
UPDATE ich_project SET create_time = '2019-09-08 14:20:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 3);

-- 2020年 (rn=4,5): 2个
UPDATE ich_project SET create_time = '2020-04-12 11:45:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 4);
UPDATE ich_project SET create_time = '2020-11-25 16:30:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 5);

-- 2021年 (rn=6,7,8): 3个
UPDATE ich_project SET create_time = '2021-02-18 08:50:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 6);
UPDATE ich_project SET create_time = '2021-07-05 13:10:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 7);
UPDATE ich_project SET create_time = '2021-10-22 15:40:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 8);

-- 2022年 (rn=9,10,11): 3个
UPDATE ich_project SET create_time = '2022-01-10 10:05:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 9);
UPDATE ich_project SET create_time = '2022-05-28 12:30:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 10);
UPDATE ich_project SET create_time = '2022-08-16 09:55:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 11);

-- 2023年 (rn=12,13,14,15): 4个
UPDATE ich_project SET create_time = '2023-03-15 11:20:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 12);
UPDATE ich_project SET create_time = '2023-06-20 14:45:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 13);
UPDATE ich_project SET create_time = '2023-09-10 10:35:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 14);
UPDATE ich_project SET create_time = '2023-12-05 16:15:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 15);

-- 2024年 (rn=16,17,18): 3个
UPDATE ich_project SET create_time = '2024-02-28 09:40:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 16);
UPDATE ich_project SET create_time = '2024-07-15 13:55:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 17);
UPDATE ich_project SET create_time = '2024-11-20 15:25:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 18);

-- 2025年 (rn=19,20): 2个
UPDATE ich_project SET create_time = '2025-04-10 10:50:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 19);
UPDATE ich_project SET create_time = '2025-08-22 14:30:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 20);

-- 2026年 (rn=21,22): 2个 (保持最近创建的)
UPDATE ich_project SET create_time = '2026-01-15 11:10:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 21);
UPDATE ich_project SET create_time = '2026-03-20 09:30:00' WHERE project_id = (SELECT project_id FROM temp_project_ids WHERE rn = 22);

DROP TEMPORARY TABLE temp_project_ids;

-- 4. 验证修复结果
SELECT '=== FIXED REGION DISTRIBUTION ===' AS info;
SELECT region_name, count(*) as cnt FROM ich_project WHERE del_flag='0' GROUP BY region_name ORDER BY cnt DESC;

SELECT '=== FIXED YEAR DISTRIBUTION ===' AS info;
SELECT date_format(create_time, '%Y') as year_name, count(*) as cnt FROM ich_project WHERE del_flag='0' GROUP BY date_format(create_time, '%Y') ORDER BY year_name;
