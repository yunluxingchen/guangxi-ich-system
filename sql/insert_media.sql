SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- Update cover images for the two projects
UPDATE ich_project SET cover_image = '/profile/upload/2026/04/08/liusanjie_cover_20260408A001.jpg' WHERE project_id = 20;
UPDATE ich_project SET cover_image = '/profile/upload/2026/04/08/gewei_cover_20260408A003.jpg' WHERE project_id = 21;

-- Insert media resources for 刘三姐歌谣 (project_id=20)
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_size, file_path, file_url, is_cover, description, upload_by, upload_time, sort_order, status, del_flag, create_time)
VALUES
('ich_project', 20, 'image', 'liusanjie_cover_20260408A001.jpg', '刘三姐歌谣封面图.jpg', 'jpg', 2129147,
 'D:/ruoyi/uploadPath/upload/2026/04/08/liusanjie_cover_20260408A001.jpg',
 '/profile/upload/2026/04/08/liusanjie_cover_20260408A001.jpg',
 1, '刘三姐在广西桂林漓江畔演唱壮族歌谣的水彩画风格展示图', 'admin', NOW(), 1, '0', '0', NOW()),

('ich_project', 20, 'image', 'liusanjie_gallery1_20260408A002.jpg', '壮族歌谣传承展示.jpg', 'jpg', 2076879,
 'D:/ruoyi/uploadPath/upload/2026/04/08/liusanjie_gallery1_20260408A002.jpg',
 '/profile/upload/2026/04/08/liusanjie_gallery1_20260408A002.jpg',
 0, '壮族妇女在漓江边进行传统歌谣演唱传承展示', 'admin', NOW(), 2, '0', '0', NOW()),

('ich_project', 20, 'video', 'impression_liusanjie.mp4', '印象刘三姐三月三壮乡歌圩节.mp4', 'mp4', 0,
 'https://www.bilibili.com/video/BV1WaX6YZEfQ/',
 'https://www.bilibili.com/video/BV1WaX6YZEfQ/',
 0, '印象刘三姐三月三壮乡歌圩节演出视频', 'admin', NOW(), 3, '0', '0', NOW());

-- Insert media resources for 壮族歌圩 (project_id=21)
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_size, file_path, file_url, is_cover, description, upload_by, upload_time, sort_order, status, del_flag, create_time)
VALUES
('ich_project', 21, 'image', 'gewei_cover_20260408A003.jpg', '壮族歌圩活动封面图.jpg', 'jpg', 2209554,
 'D:/ruoyi/uploadPath/upload/2026/04/08/gewei_cover_20260408A003.jpg',
 '/profile/upload/2026/04/08/gewei_cover_20260408A003.jpg',
 1, '广西壮族三月三歌圩盛况', 'admin', NOW(), 1, '0', '0', NOW()),

('ich_project', 21, 'image', 'gewei_gallery1_20260408A004.jpg', '三月三歌圩大型庆典.jpg', 'jpg', 2160773,
 'D:/ruoyi/uploadPath/upload/2026/04/08/gewei_gallery1_20260408A004.jpg',
 '/profile/upload/2026/04/08/gewei_gallery1_20260408A004.jpg',
 0, '壮族三月三歌圩大型庆典活动全景', 'admin', NOW(), 2, '0', '0', NOW()),

('ich_project', 21, 'image', 'gewei_gallery2_20260408A005.jpg', '壮族对歌场景.jpg', 'jpg', 2104668,
 'D:/ruoyi/uploadPath/upload/2026/04/08/gewei_gallery2_20260408A005.jpg',
 '/profile/upload/2026/04/08/gewei_gallery2_20260408A005.jpg',
 0, '壮族青年男女在竹林间进行传统对歌', 'admin', NOW(), 3, '0', '0', NOW()),

('ich_project', 21, 'video', 'gewei_bilibili.mp4', '壮族歌圩三月三活动视频.mp4', 'mp4', 0,
 'https://www.bilibili.com/video/BV1WaX6YZEfQ/',
 'https://www.bilibili.com/video/BV1WaX6YZEfQ/',
 0, '印象刘三姐三月三壮乡歌圩节精彩片段', 'admin', NOW(), 4, '0', '0', NOW());
