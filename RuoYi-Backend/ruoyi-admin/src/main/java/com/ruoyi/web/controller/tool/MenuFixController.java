package com.ruoyi.web.controller.tool;

import java.util.HashMap;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Anonymous;
import com.ruoyi.common.core.domain.AjaxResult;

/**
 * 菜单修复工具控制器
 */
@RestController
@RequestMapping("/tool/menu-fix")
public class MenuFixController {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    /**
     * 修复菜单数据
     */
    @Anonymous
    @GetMapping("/fix")
    public AjaxResult fixMenuData() {
        try {
            // 清空菜单数据
            jdbcTemplate.update("DELETE FROM sys_role_menu WHERE role_id = 1");
            jdbcTemplate.update("DELETE FROM sys_menu WHERE menu_id > 0");

            // 系统管理菜单
            insertMenu(1, "系统管理", 0, 1, "system", null, "M", null, "system", "系统管理目录");
            insertMenu(2, "系统监控", 0, 2, "monitor", null, "M", null, "monitor", "系统监控目录");
            insertMenu(3, "系统工具", 0, 3, "tool", null, "M", null, "tool", "系统工具目录");
            insertMenu(4, "若依官网", 0, 4, "http://ruoyi.vip", null, "M", null, "guide", "若依官网地址");

            // 系统管理子菜单
            insertMenu(100, "用户管理", 1, 1, "user", "system/user/index", "C", "system:user:list", "user", "用户管理菜单");
            insertMenu(101, "角色管理", 1, 2, "role", "system/role/index", "C", "system:role:list", "peoples", "角色管理菜单");
            insertMenu(102, "菜单管理", 1, 3, "menu", "system/menu/index", "C", "system:menu:list", "tree-table", "菜单管理菜单");
            insertMenu(103, "部门管理", 1, 4, "dept", "system/dept/index", "C", "system:dept:list", "tree", "部门管理菜单");
            insertMenu(104, "岗位管理", 1, 5, "post", "system/post/index", "C", "system:post:list", "post", "岗位管理菜单");
            insertMenu(105, "字典管理", 1, 6, "dict", "system/dict/index", "C", "system:dict:list", "dict", "字典管理菜单");
            insertMenu(106, "参数管理", 1, 7, "config", "system/config/index", "C", "system:config:list", "edit", "参数管理菜单");
            insertMenu(107, "通知公告", 1, 8, "notice", "system/notice/index", "C", "system:notice:list", "message", "通知公告菜单");
            insertMenu(108, "日志管理", 1, 9, "log", null, "M", null, "log", "日志管理菜单");

            // 系统监控子菜单
            insertMenu(109, "在线用户", 2, 1, "online", "monitor/online/index", "C", "monitor:online:list", "online", "在线用户菜单");
            insertMenu(110, "定时任务", 2, 2, "job", "monitor/job/index", "C", "monitor:job:list", "job", "定时任务菜单");
            insertMenu(111, "数据监控", 2, 3, "druid", "monitor/druid/index", "C", "monitor:druid:list", "druid", "数据监控菜单");
            insertMenu(112, "服务监控", 2, 4, "server", "monitor/server/index", "C", "monitor:server:list", "server", "服务监控菜单");
            insertMenu(113, "缓存监控", 2, 5, "cache", "monitor/cache/index", "C", "monitor:cache:list", "redis", "缓存监控菜单");
            insertMenu(114, "缓存列表", 2, 6, "cacheList", "monitor/cache/list", "C", "monitor:cache:list", "redis-list", "缓存列表菜单");

            // 系统工具子菜单
            insertMenu(115, "表单构建", 3, 1, "build", "tool/build/index", "C", "tool:build:list", "build", "表单构建菜单");
            insertMenu(116, "代码生成", 3, 2, "gen", "tool/gen/index", "C", "tool:gen:list", "code", "代码生成菜单");
            insertMenu(117, "系统接口", 3, 3, "swagger", "tool/swagger/index", "C", "tool:swagger:list", "swagger", "系统接口菜单");

            // 日志管理子菜单
            insertMenu(500, "操作日志", 108, 1, "operlog", "monitor/operlog/index", "C", "monitor:operlog:list", "form", "操作日志菜单");
            insertMenu(501, "登录日志", 108, 2, "logininfor", "monitor/logininfor/index", "C", "monitor:logininfor:list", "logininfor", "登录日志菜单");

            // 非遗管理主菜单
            insertMenu(2000, "非遗管理", 0, 5, "ich", null, "M", null, "star", "非遗管理目录");

            // 非遗管理子菜单
            insertMenu(2001, "项目管理", 2000, 1, "project", "ich/project/index", "C", "ich:project:list", "documentation", "非遗项目管理菜单");
            insertMenu(2002, "活动管理", 2000, 2, "activity", "ich/activity/index", "C", "ich:activity:list", "calendar", "非遗活动管理菜单");
            insertMenu(2003, "传承人管理", 2000, 3, "inheritor", "ich/inheritor/index", "C", "ich:inheritor:list", "user", "非遗传承人管理菜单");
            insertMenu(2004, "数据统计", 2000, 4, "statistics", "ich/statistics/index", "C", "ich:statistics:view", "chart", "非遗数据统计菜单");
            insertMenu(2005, "审核管理", 2000, 5, "audit", "ich/audit/index", "C", "ich:audit:list", "edit", "非遗审核管理菜单");
            insertMenu(2006, "展示中心", 2000, 6, "exhibition", "ich/exhibition/index", "C", "ich:exhibition:view", "picture", "非遗展示中心菜单");

            // 项目管理按钮权限
            insertButton(2011, "项目查询", 2001, 1, "ich:project:query");
            insertButton(2012, "项目新增", 2001, 2, "ich:project:add");
            insertButton(2013, "项目修改", 2001, 3, "ich:project:edit");
            insertButton(2014, "项目删除", 2001, 4, "ich:project:remove");
            insertButton(2015, "项目导出", 2001, 5, "ich:project:export");
            insertButton(2016, "项目提交", 2001, 6, "ich:project:submit");
            insertButton(2017, "项目审核", 2001, 7, "ich:project:audit");

            // 活动管理按钮权限
            insertButton(2021, "活动查询", 2002, 1, "ich:activity:query");
            insertButton(2022, "活动新增", 2002, 2, "ich:activity:add");
            insertButton(2023, "活动修改", 2002, 3, "ich:activity:edit");
            insertButton(2024, "活动删除", 2002, 4, "ich:activity:remove");
            insertButton(2025, "活动导出", 2002, 5, "ich:activity:export");

            // 传承人管理按钮权限
            insertButton(2031, "传承人查询", 2003, 1, "ich:inheritor:query");
            insertButton(2032, "传承人新增", 2003, 2, "ich:inheritor:add");
            insertButton(2033, "传承人修改", 2003, 3, "ich:inheritor:edit");
            insertButton(2034, "传承人删除", 2003, 4, "ich:inheritor:remove");
            insertButton(2035, "传承人导出", 2003, 5, "ich:inheritor:export");

            // 给管理员角色分配所有菜单权限
            jdbcTemplate.update("INSERT INTO sys_role_menu (role_id, menu_id) SELECT 1, menu_id FROM sys_menu WHERE status = '0'");

            return AjaxResult.success("菜单数据修复成功！请刷新页面查看效果。");
        } catch (Exception e) {
            return AjaxResult.error("修复失败：" + e.getMessage());
        }
    }

    private void insertMenu(int menuId, String menuName, int parentId, int orderNum, 
                           String path, String component, String menuType, String perms, String icon, String remark) {
        String sql = "INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, " +
                "is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark) " +
                "VALUES (?, ?, ?, ?, ?, ?, 1, 0, ?, '0', '0', ?, ?, 'admin', NOW(), ?)";
        jdbcTemplate.update(sql, menuId, menuName, parentId, orderNum, path, component, menuType, perms, icon, remark);
    }

    private void insertButton(int menuId, String menuName, int parentId, int orderNum, String perms) {
        String sql = "INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, " +
                "is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time) " +
                "VALUES (?, ?, ?, ?, '', '', 1, 0, 'F', '0', '0', ?, '#', 'admin', NOW())";
        jdbcTemplate.update(sql, menuId, menuName, parentId, orderNum, perms);
    }
}
