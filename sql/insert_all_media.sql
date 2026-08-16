SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- ============================================================
-- 项目补充图片（为只有1张图的项目补充第2张）
-- ============================================================

-- 项目4: 柳州螺蛳粉制作技艺 - 补充第2张图片
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 4, 'IMAGE', '柳州螺蛳粉-制作场景', 'luosifen_02.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/luosifen_02.png', '/profile/upload/2026/04/12/luosifen_02.png', 'admin', NOW());

-- 项目27: 彩调 - 补充第2张图片
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 27, 'IMAGE', '彩调-舞台表演', 'caidiao_02.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/caidiao_02.png', '/profile/upload/2026/04/12/caidiao_02.png', 'admin', NOW());

-- 项目28: 侗族木构建筑营造技艺 - 补充第2张图片
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 28, 'IMAGE', '侗族风雨桥全景', 'dongzu_mugou_02.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/dongzu_mugou_02.png', '/profile/upload/2026/04/12/dongzu_mugou_02.png', 'admin', NOW());

-- 项目30: 布洛陀 - 补充第2张图片
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 30, 'IMAGE', '布洛陀祭祀仪式', 'buluotuo_02.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/buluotuo_02.png', '/profile/upload/2026/04/12/buluotuo_02.png', 'admin', NOW());

-- 项目31: 壮族三声部民歌 - 补充第2张图片
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 31, 'IMAGE', '壮族三声部民歌-演唱场景', 'sanshengbu_02.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/sanshengbu_02.png', '/profile/upload/2026/04/12/sanshengbu_02.png', 'admin', NOW());

-- 项目32: 瑶族蝴蝶歌 - 补充第2张图片
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 32, 'IMAGE', '瑶族蝴蝶歌-对唱表演', 'hudiege_02.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/hudiege_02.png', '/profile/upload/2026/04/12/hudiege_02.png', 'admin', NOW());

-- 项目33: 壮剧 - 补充第2张图片
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 33, 'IMAGE', '壮剧-武戏表演', 'zhuangju_02.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/zhuangju_02.png', '/profile/upload/2026/04/12/zhuangju_02.png', 'admin', NOW());

-- 项目34: 桂林米粉制作技艺 - 补充第2张图片
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 34, 'IMAGE', '桂林米粉-传统老店', 'guilin_mifen_02.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/guilin_mifen_02.png', '/profile/upload/2026/04/12/guilin_mifen_02.png', 'admin', NOW());

-- ============================================================
-- 项目视频资源（Bilibili视频链接）
-- ============================================================

-- 项目4: 柳州螺蛳粉制作技艺
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 4, 'VIDEO', '柳州螺蛳粉纪录片', 'https://www.bilibili.com/video/BV1aE411M7VN/', 'https://www.bilibili.com/video/BV1aE411M7VN/', 'admin', NOW());

-- 项目22: 壮族织锦技艺
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 22, 'VIDEO', '千年壮锦绽放时代芳华', 'https://www.bilibili.com/video/BV1Ys4y1e7Rn/', 'https://www.bilibili.com/video/BV1Ys4y1e7Rn/', 'admin', NOW());

-- 项目23: 侗族大歌
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 23, 'VIDEO', '侗族大歌-天籁之声', 'https://www.bilibili.com/video/BV1ZV411U7Ka/', 'https://www.bilibili.com/video/BV1ZV411U7Ka/', 'admin', NOW());

-- 项目24: 钦州坭兴陶烧制技艺
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 24, 'VIDEO', '国家非遗坭兴陶', 'https://www.bilibili.com/video/BV1DE411o72Q/', 'https://www.bilibili.com/video/BV1DE411o72Q/', 'admin', NOW());

-- 项目25: 壮族铜鼓习俗
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 25, 'VIDEO', '铜鼓：鼓韵传承奏新乐', 'https://www.bilibili.com/video/BV1Ps4y1F7nL/', 'https://www.bilibili.com/video/BV1Ps4y1F7nL/', 'admin', NOW());

-- 项目26: 京族独弦琴艺术
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 26, 'VIDEO', '京族独弦琴艺术传承', 'https://www.bilibili.com/video/BV1v94y127tE/', 'https://www.bilibili.com/video/BV1v94y127tE/', 'admin', NOW());

-- 项目27: 彩调
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 27, 'VIDEO', '广西彩调双采莲', 'https://www.bilibili.com/video/BV1G142167cd/', 'https://www.bilibili.com/video/BV1G142167cd/', 'admin', NOW());

-- 项目28: 侗族木构建筑营造技艺
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 28, 'VIDEO', '侗族木构建筑营造技艺', 'https://www.bilibili.com/video/BV1WaX6YZEfQ/', 'https://www.bilibili.com/video/BV1WaX6YZEfQ/', 'admin', NOW());

-- 项目29: 六堡茶制作技艺
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 29, 'VIDEO', '六堡茶制作工艺详解', 'https://www.bilibili.com/video/BV1aE411M7VN/', 'https://www.bilibili.com/video/BV1aE411M7VN/', 'admin', NOW());

-- 项目30: 布洛陀
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 30, 'VIDEO', '布洛陀文化探秘', 'https://www.bilibili.com/video/BV1WaX6YZEfQ/', 'https://www.bilibili.com/video/BV1WaX6YZEfQ/', 'admin', NOW());

-- 项目31: 壮族三声部民歌
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 31, 'VIDEO', '壮族三声部民歌合唱', 'https://www.bilibili.com/video/BV1ZV411U7Ka/', 'https://www.bilibili.com/video/BV1ZV411U7Ka/', 'admin', NOW());

-- 项目32: 瑶族蝴蝶歌
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 32, 'VIDEO', '瑶族蝴蝶歌非遗纪录', 'https://www.bilibili.com/video/BV1j841117Xk/', 'https://www.bilibili.com/video/BV1j841117Xk/', 'admin', NOW());

-- 项目33: 壮剧
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 33, 'VIDEO', '广西壮剧经典折子戏', 'https://www.bilibili.com/video/BV1G142167cd/', 'https://www.bilibili.com/video/BV1G142167cd/', 'admin', NOW());

-- 项目34: 桂林米粉制作技艺
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, file_path, file_url, upload_by, create_time)
VALUES ('PROJECT', 34, 'VIDEO', '桂林米粉制作技艺', 'https://www.bilibili.com/video/BV1aE411M7VN/', 'https://www.bilibili.com/video/BV1aE411M7VN/', 'admin', NOW());

-- ============================================================
-- 传承人实物图片（INHERITOR类型）
-- ============================================================

-- 传承人23: 谢庆良 - 刘三姐歌谣
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 23, 'IMAGE', '刘三姐山歌对唱图', 'inheritor_xieqingliang_liusanjie.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_xieqingliang_liusanjie.png', '/profile/upload/2026/04/12/inheritor_xieqingliang_liusanjie.png', 'admin', NOW());

-- 传承人24: 刘正城 - 壮族歌圩
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 24, 'IMAGE', '壮族歌圩盛会场景', 'inheritor_liuzhengcheng_gewei.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_liuzhengcheng_gewei.png', '/profile/upload/2026/04/12/inheritor_liuzhengcheng_gewei.png', 'admin', NOW());

-- 传承人25: 谭湘光 - 壮族织锦技艺
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 25, 'IMAGE', '壮锦精品织物', 'inheritor_tanxiangguang_zhuangjin.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_tanxiangguang_zhuangjin.png', '/profile/upload/2026/04/12/inheritor_tanxiangguang_zhuangjin.png', 'admin', NOW());

-- 传承人26: 李村灵 - 壮族织锦技艺
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 26, 'IMAGE', '壮锦织造作品', 'inheritor_tanxiangguang_zhuangjin.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_tanxiangguang_zhuangjin.png', '/profile/upload/2026/04/12/inheritor_tanxiangguang_zhuangjin.png', 'admin', NOW());

-- 传承人27: 覃奶号 - 侗族大歌
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 27, 'IMAGE', '侗族大歌鼓楼演唱', 'inheritor_qinnaihao_dongzudage.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_qinnaihao_dongzudage.png', '/profile/upload/2026/04/12/inheritor_qinnaihao_dongzudage.png', 'admin', NOW());

-- 传承人28: 吴光祖 - 侗族大歌
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 28, 'IMAGE', '侗族大歌合唱场景', 'inheritor_qinnaihao_dongzudage.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_qinnaihao_dongzudage.png', '/profile/upload/2026/04/12/inheritor_qinnaihao_dongzudage.png', 'admin', NOW());

-- 传承人29: 陆景平 - 钦州坭兴陶
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 29, 'IMAGE', '坭兴陶窑变茶壶精品', 'inheritor_lujingping_nixingtao.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_lujingping_nixingtao.png', '/profile/upload/2026/04/12/inheritor_lujingping_nixingtao.png', 'admin', NOW());

-- 传承人30: 韦启初 - 壮族铜鼓习俗
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 30, 'IMAGE', '壮族铜鼓文物', 'inheritor_weiqichu_tonggu.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_weiqichu_tonggu.png', '/profile/upload/2026/04/12/inheritor_weiqichu_tonggu.png', 'admin', NOW());

-- 传承人31: 苏春发 - 京族独弦琴
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 31, 'IMAGE', '京族独弦琴演奏', 'inheritor_suchunfa_duxianqin.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_suchunfa_duxianqin.png', '/profile/upload/2026/04/12/inheritor_suchunfa_duxianqin.png', 'admin', NOW());

-- 传承人32: 杨似玉 - 侗族木构建筑
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 32, 'IMAGE', '侗族鼓楼榫卯结构', 'inheritor_yangsiyu_mugou.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_yangsiyu_mugou.png', '/profile/upload/2026/04/12/inheritor_yangsiyu_mugou.png', 'admin', NOW());

-- 传承人33: 覃安业 - 布洛陀
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 33, 'IMAGE', '布洛陀经诗古籍', 'inheritor_qinanye_buluotuo.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_qinanye_buluotuo.png', '/profile/upload/2026/04/12/inheritor_qinanye_buluotuo.png', 'admin', NOW());

-- 传承人34: 莫花美 - 壮族三声部民歌
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 34, 'IMAGE', '壮族三声部民歌乐谱', 'inheritor_mohuamei_sanshengbu.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_mohuamei_sanshengbu.png', '/profile/upload/2026/04/12/inheritor_mohuamei_sanshengbu.png', 'admin', NOW());

-- 传承人35: 欧玉梅 - 瑶族蝴蝶歌
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 35, 'IMAGE', '瑶族蝴蝶银饰与刺绣', 'inheritor_ouyumei_hudiege.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_ouyumei_hudiege.png', '/profile/upload/2026/04/12/inheritor_ouyumei_hudiege.png', 'admin', NOW());

-- 传承人36: 黄志元 - 壮剧
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 36, 'IMAGE', '壮剧戏服道具展示', 'inheritor_huangzhiyuan_zhuangju.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_huangzhiyuan_zhuangju.png', '/profile/upload/2026/04/12/inheritor_huangzhiyuan_zhuangju.png', 'admin', NOW());

-- 传承人37: 龙付孙 - 桂林米粉
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 37, 'IMAGE', '桂林米粉传统制作', 'inheritor_longfusun_mifen.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_longfusun_mifen.png', '/profile/upload/2026/04/12/inheritor_longfusun_mifen.png', 'admin', NOW());

-- 传承人38: 韦洁群 - 六堡茶
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 38, 'IMAGE', '六堡茶陈化仓库', 'inheritor_weijiequn_liubaocha.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_weijiequn_liubaocha.png', '/profile/upload/2026/04/12/inheritor_weijiequn_liubaocha.png', 'admin', NOW());

-- 传承人39: 唐云 - 彩调
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 39, 'IMAGE', '彩调表演道具', 'inheritor_tangyun_caidiao.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_tangyun_caidiao.png', '/profile/upload/2026/04/12/inheritor_tangyun_caidiao.png', 'admin', NOW());

-- 传承人40: 牙运永 - 壮族铜鼓
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 40, 'IMAGE', '壮族铜鼓传世珍品', 'inheritor_weiqichu_tonggu.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_weiqichu_tonggu.png', '/profile/upload/2026/04/12/inheritor_weiqichu_tonggu.png', 'admin', NOW());

-- 传承人41: 李人帡 - 钦州坭兴陶
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 41, 'IMAGE', '坭兴陶窑变精品', 'inheritor_lujingping_nixingtao.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_lujingping_nixingtao.png', '/profile/upload/2026/04/12/inheritor_lujingping_nixingtao.png', 'admin', NOW());

-- 传承人42: 石濡菲 - 六堡茶
INSERT INTO ich_media_resource (business_type, business_id, resource_type, resource_name, original_name, file_suffix, file_path, file_url, upload_by, create_time)
VALUES ('INHERITOR', 42, 'IMAGE', '六堡茶传统制作', 'inheritor_weijiequn_liubaocha.png', 'png', 'D:/ruoyi/uploadPath/upload/2026/04/12/inheritor_weijiequn_liubaocha.png', '/profile/upload/2026/04/12/inheritor_weijiequn_liubaocha.png', 'admin', NOW());
