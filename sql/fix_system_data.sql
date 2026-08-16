-- ============================================================
-- 修复 RuoYi 系统基础数据乱码 + 贴合非遗资源管理主题
-- ============================================================

-- 一、修复部门表 sys_dept（改为非遗管理组织结构）
UPDATE sys_dept SET dept_name='广西非遗管理中心', leader='管理员',   email='admin@gxich.com',  phone='13900000000' WHERE dept_id = 100;
UPDATE sys_dept SET dept_name='非遗业务部',       leader='张主任',   email='ywb@gxich.com',    phone='13900000010' WHERE dept_id = 101;
UPDATE sys_dept SET dept_name='展示推广部',       leader='李主任',   email='tgb@gxich.com',    phone='13900000020' WHERE dept_id = 102;
UPDATE sys_dept SET dept_name='项目管理科',       leader='王科长',   email='xmk@gxich.com',    phone='13900000011' WHERE dept_id = 103;
UPDATE sys_dept SET dept_name='审核评估科',       leader='刘科长',   email='shk@gxich.com',    phone='13900000012' WHERE dept_id = 104;
UPDATE sys_dept SET dept_name='传承人服务科',     leader='陈科长',   email='ccr@gxich.com',    phone='13900000013' WHERE dept_id = 105;
UPDATE sys_dept SET dept_name='活动组织科',       leader='赵科长',   email='hdz@gxich.com',    phone='13900000014' WHERE dept_id = 106;
UPDATE sys_dept SET dept_name='数据信息科',       leader='孙科长',   email='sjk@gxich.com',    phone='13900000015' WHERE dept_id = 107;
UPDATE sys_dept SET dept_name='数字展厅科',       leader='周科长',   email='szt@gxich.com',    phone='13900000021' WHERE dept_id = 108;
UPDATE sys_dept SET dept_name='宣传推广科',       leader='吴科长',   email='xctg@gxich.com',   phone='13900000022' WHERE dept_id = 109;

-- 二、修复角色表 sys_role
UPDATE sys_role SET role_name='超级管理员' WHERE role_id = 1;
UPDATE sys_role SET role_name='普通角色'   WHERE role_id = 2;

-- 三、修复字典类型表 sys_dict_type
UPDATE sys_dict_type SET dict_name='用户性别',   status='0', remark='用户性别列表'       WHERE dict_type = 'sys_user_sex';
UPDATE sys_dict_type SET dict_name='菜单状态',   status='0', remark='菜单状态列表'       WHERE dict_type = 'sys_show_hide';
UPDATE sys_dict_type SET dict_name='系统开关',   status='0', remark='系统开关列表'       WHERE dict_type = 'sys_normal_disable';
UPDATE sys_dict_type SET dict_name='任务状态',   status='0', remark='任务状态列表'       WHERE dict_type = 'sys_job_status';
UPDATE sys_dict_type SET dict_name='任务分组',   status='0', remark='任务分组列表'       WHERE dict_type = 'sys_job_group';
UPDATE sys_dict_type SET dict_name='系统是否',   status='0', remark='系统是否列表'       WHERE dict_type = 'sys_yes_no';
UPDATE sys_dict_type SET dict_name='通知类型',   status='0', remark='通知类型列表'       WHERE dict_type = 'sys_notice_type';
UPDATE sys_dict_type SET dict_name='通知状态',   status='0', remark='通知状态列表'       WHERE dict_type = 'sys_notice_status';
UPDATE sys_dict_type SET dict_name='操作类型',   status='0', remark='操作类型列表'       WHERE dict_type = 'sys_oper_type';
UPDATE sys_dict_type SET dict_name='系统状态',   status='0', remark='系统状态列表'       WHERE dict_type = 'sys_common_status';

-- 四、修复字典数据表 sys_dict_data
-- 用户性别
UPDATE sys_dict_data SET dict_label='男',   remark='性别男',     status='0' WHERE dict_type='sys_user_sex' AND dict_value='0';
UPDATE sys_dict_data SET dict_label='女',   remark='性别女',     status='0' WHERE dict_type='sys_user_sex' AND dict_value='1';
UPDATE sys_dict_data SET dict_label='未知', remark='性别未知',   status='0' WHERE dict_type='sys_user_sex' AND dict_value='2';

-- 菜单状态（显示隐藏）
UPDATE sys_dict_data SET dict_label='显示', remark='显示菜单',   status='0' WHERE dict_type='sys_show_hide' AND dict_value='0';
UPDATE sys_dict_data SET dict_label='隐藏', remark='隐藏菜单',   status='0' WHERE dict_type='sys_show_hide' AND dict_value='1';

-- 系统开关（正常停用）
UPDATE sys_dict_data SET dict_label='正常', remark='正常状态',   status='0' WHERE dict_type='sys_normal_disable' AND dict_value='0';
UPDATE sys_dict_data SET dict_label='停用', remark='停用状态',   status='0' WHERE dict_type='sys_normal_disable' AND dict_value='1';

-- 任务状态
UPDATE sys_dict_data SET dict_label='正常', remark='正常状态',   status='0' WHERE dict_type='sys_job_status' AND dict_value='0';
UPDATE sys_dict_data SET dict_label='暂停', remark='暂停状态',   status='0' WHERE dict_type='sys_job_status' AND dict_value='1';

-- 任务分组
UPDATE sys_dict_data SET dict_label='默认', remark='默认分组',   status='0' WHERE dict_type='sys_job_group' AND dict_value='DEFAULT';
UPDATE sys_dict_data SET dict_label='系统', remark='系统分组',   status='0' WHERE dict_type='sys_job_group' AND dict_value='SYSTEM';

-- 系统是否
UPDATE sys_dict_data SET dict_label='是', remark='系统默认是',   status='0' WHERE dict_type='sys_yes_no' AND dict_value='Y';
UPDATE sys_dict_data SET dict_label='否', remark='系统默认否',   status='0' WHERE dict_type='sys_yes_no' AND dict_value='N';

-- 通知类型
UPDATE sys_dict_data SET dict_label='通知', remark='通知', status='0' WHERE dict_type='sys_notice_type' AND dict_value='1';
UPDATE sys_dict_data SET dict_label='公告', remark='公告', status='0' WHERE dict_type='sys_notice_type' AND dict_value='2';

-- 通知状态
UPDATE sys_dict_data SET dict_label='正常', remark='正常状态', status='0' WHERE dict_type='sys_notice_status' AND dict_value='0';
UPDATE sys_dict_data SET dict_label='关闭', remark='关闭状态', status='0' WHERE dict_type='sys_notice_status' AND dict_value='1';

-- 操作类型
UPDATE sys_dict_data SET dict_label='其他',   remark='其他操作',   status='0' WHERE dict_type='sys_oper_type' AND dict_value='0';
UPDATE sys_dict_data SET dict_label='新增',   remark='新增操作',   status='0' WHERE dict_type='sys_oper_type' AND dict_value='1';
UPDATE sys_dict_data SET dict_label='修改',   remark='修改操作',   status='0' WHERE dict_type='sys_oper_type' AND dict_value='2';
UPDATE sys_dict_data SET dict_label='删除',   remark='删除操作',   status='0' WHERE dict_type='sys_oper_type' AND dict_value='3';
UPDATE sys_dict_data SET dict_label='授权',   remark='授权操作',   status='0' WHERE dict_type='sys_oper_type' AND dict_value='4';
UPDATE sys_dict_data SET dict_label='导出',   remark='导出操作',   status='0' WHERE dict_type='sys_oper_type' AND dict_value='5';
UPDATE sys_dict_data SET dict_label='导入',   remark='导入操作',   status='0' WHERE dict_type='sys_oper_type' AND dict_value='6';
UPDATE sys_dict_data SET dict_label='强退',   remark='强退操作',   status='0' WHERE dict_type='sys_oper_type' AND dict_value='7';
UPDATE sys_dict_data SET dict_label='生成代码', remark='生成操作', status='0' WHERE dict_type='sys_oper_type' AND dict_value='8';
UPDATE sys_dict_data SET dict_label='清空数据', remark='清空操作', status='0' WHERE dict_type='sys_oper_type' AND dict_value='9';

-- 系统状态
UPDATE sys_dict_data SET dict_label='成功', remark='正常状态', status='0' WHERE dict_type='sys_common_status' AND dict_value='0';
UPDATE sys_dict_data SET dict_label='失败', remark='停用状态', status='0' WHERE dict_type='sys_common_status' AND dict_value='1';

-- 五、修复用户昵称/部门分配
UPDATE sys_user SET nick_name='若依',       dept_id=103 WHERE user_id = 2;
UPDATE sys_user SET dept_id=103 WHERE user_id = 100;
UPDATE sys_user SET dept_id=105 WHERE user_id = 101;
UPDATE sys_user SET dept_id=103 WHERE user_id = 102;

-- 六、清理 Redis 缓存中的旧字典数据（需要重启后端或手动清理）
-- 后端重启后会自动重新加载字典缓存
