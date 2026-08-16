SET NAMES utf8mb4;

-- Fix business_type: 'ich_project' -> 'PROJECT' to match backend query
UPDATE ich_media_resource SET business_type = 'PROJECT' WHERE business_type = 'ich_project';

-- Fix resource_type: 'image' -> 'IMAGE', 'video' -> 'VIDEO' to match frontend filter
UPDATE ich_media_resource SET resource_type = 'IMAGE' WHERE resource_type = 'image';
UPDATE ich_media_resource SET resource_type = 'VIDEO' WHERE resource_type = 'video';
UPDATE ich_media_resource SET resource_type = 'AUDIO' WHERE resource_type = 'audio';
