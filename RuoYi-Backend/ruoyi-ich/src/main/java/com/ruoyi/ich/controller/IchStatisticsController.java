package com.ruoyi.ich.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.ich.domain.IchActivity;
import com.ruoyi.ich.domain.IchProject;
import com.ruoyi.ich.service.IIchActivityService;
import com.ruoyi.ich.service.IIchProjectService;

/**
 * 非遗统计Controller
 *
 * @author ruoyi
 * @date 2024-06-01
 */
@RestController
@RequestMapping("/ich/statistics")
public class IchStatisticsController extends BaseController
{
    @Autowired
    private IIchProjectService ichProjectService;

    @Autowired
    private IIchActivityService ichActivityService;

    /**
     * 获取统计概览
     */
    @GetMapping("/overview")
    public AjaxResult overview()
    {
        IchProject query = new IchProject();
        List<IchProject> allProjects = ichProjectService.selectIchProjectList(query);

        int totalCount = allProjects.size();
        int publishedCount = 0;
        int pendingCount = 0;
        int draftCount = 0;

        for (IchProject project : allProjects) {
            String status = project.getCurrentStatus();
            if ("4".equals(status)) {
                publishedCount++;
            } else if ("0".equals(status)) {
                draftCount++;
            } else if (!"-1".equals(status) && !"5".equals(status)) {
                pendingCount++;
            }
        }

        IchActivity activityQuery = new IchActivity();
        int activityCount = ichActivityService.selectIchActivityList(activityQuery).size();

        Map<String, Object> data = new HashMap<>();
        data.put("totalCount", totalCount);
        data.put("publishedCount", publishedCount);
        data.put("pendingCount", pendingCount);
        data.put("draftCount", draftCount);
        data.put("activityCount", activityCount);

        return AjaxResult.success(data);
    }

    /**
     * 按地区统计
     */
    @GetMapping("/byRegion")
    public AjaxResult byRegion()
    {
        List<Map<String, Object>> data = ichProjectService.countByRegion();
        return AjaxResult.success(data);
    }

    /**
     * 按类别统计
     */
    @GetMapping("/byCategory")
    public AjaxResult byCategory()
    {
        List<Map<String, Object>> data = ichProjectService.countByCategory();
        return AjaxResult.success(data);
    }

    /**
     * 按年份统计
     */
    @GetMapping("/byYear")
    public AjaxResult byYear()
    {
        List<Map<String, Object>> data = ichProjectService.countByYear();
        return AjaxResult.success(data);
    }

    /**
     * 获取热门项目排行
     */
    @GetMapping("/hotProjects")
    public AjaxResult hotProjects()
    {
        List<IchProject> data = ichProjectService.selectHotProjects(10);
        return AjaxResult.success(data);
    }
}
