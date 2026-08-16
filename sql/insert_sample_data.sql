USE `ry-vue`;

-- 示例非遗项目
INSERT INTO `ich_project` (`project_no`, `project_name`, `project_category`, `protection_level`, `batch_no`, `region_code`, `region_name`, `ethnic_group`, `pattern_type`, `project_intro`, `current_status`, `view_count`, `create_by`, `create_time`) VALUES
('ICH20240001', '壮族铜鼓习俗', '10', '1', '第一批', '450000', '广西壮族自治区', '1', '2', '壮族铜鼓习俗是壮族人民在长期的历史发展过程中形成的独特文化现象，铜鼓在壮族社会中具有重要的地位和作用。', '4', 1256, 'admin', NOW()),
('ICH20240002', '桂剧', '4', '2', '第二批', '450300', '桂林市', '2', NULL, '桂剧是广西主要的地方剧种之一，流行于广西桂林、柳州等地，具有悠久的历史和独特的艺术风格。', '4', 856, 'admin', NOW()),
('ICH20240003', '壮锦织造技艺', '8', '1', '第一批', '450000', '广西壮族自治区', '1', '1', '壮锦是壮族人民独创的纺织工艺品，具有悠久的历史和独特的民族风格，是中国四大名锦之一。', '4', 2341, 'admin', NOW());

-- 示例活动
INSERT INTO `ich_activity` (`activity_no`, `activity_name`, `activity_type`, `activity_desc`, `start_time`, `end_time`, `registration_start`, `registration_end`, `location`, `region_code`, `region_name`, `max_participants`, `contact_name`, `contact_phone`, `organizer`, `current_status`, `create_by`, `create_time`) VALUES
('ACT20240001', '壮族铜鼓文化展览', '1', '展示壮族铜鼓的历史、制作工艺和文化内涵', DATE_ADD(NOW(), INTERVAL 7 DAY), DATE_ADD(NOW(), INTERVAL 14 DAY), NOW(), DATE_ADD(NOW(), INTERVAL 5 DAY), '广西民族博物馆', '450000', '广西壮族自治区', 200, '李主任', '0771-12345678', '广西文化和旅游厅', '4', 'admin', NOW());

SELECT '示例数据插入完成！' AS message;
