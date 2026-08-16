package com.ruoyi.ich.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.ich.domain.IchActivity;
import com.ruoyi.ich.domain.IchActivitySignup;
import com.ruoyi.ich.service.IIchActivityService;

@RestController
@RequestMapping("/ich/activity")
public class IchActivityController extends BaseController
{
    @Autowired
    private IIchActivityService activityService;

    @PreAuthorize("@ss.hasPermi('ich:activity:list')")
    @GetMapping("/list")
    public TableDataInfo list(IchActivity ichActivity)
    {
        startPage();
        List<IchActivity> list = activityService.selectIchActivityList(ichActivity);
        return getDataTable(list);
    }

    @PreAuthorize("@ss.hasPermi('ich:activity:export')")
    @Log(title = "活动", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, IchActivity ichActivity)
    {
        List<IchActivity> list = activityService.selectIchActivityList(ichActivity);
        ExcelUtil<IchActivity> util = new ExcelUtil<IchActivity>(IchActivity.class);
        util.exportExcel(response, list, "活动数据");
    }

    @PreAuthorize("@ss.hasPermi('ich:activity:query')")
    @GetMapping(value = "/{activityId}")
    public AjaxResult getInfo(@PathVariable("activityId") Long activityId)
    {
        return AjaxResult.success(activityService.selectIchActivityByActivityId(activityId));
    }

    @PreAuthorize("@ss.hasPermi('ich:activity:add')")
    @Log(title = "活动", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody IchActivity ichActivity)
    {
        return toAjax(activityService.insertIchActivity(ichActivity));
    }

    @PreAuthorize("@ss.hasPermi('ich:activity:edit')")
    @Log(title = "活动", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody IchActivity ichActivity)
    {
        return toAjax(activityService.updateIchActivity(ichActivity));
    }

    @PreAuthorize("@ss.hasPermi('ich:activity:remove')")
    @Log(title = "活动", businessType = BusinessType.DELETE)
    @DeleteMapping("/{activityIds}")
    public AjaxResult remove(@PathVariable Long[] activityIds)
    {
        return toAjax(activityService.deleteIchActivityByActivityIds(activityIds));
    }

    @GetMapping("/public/list")
    public TableDataInfo publicList(IchActivity ichActivity)
    {
        startPage();
        List<IchActivity> list = activityService.selectPublicActivityList();
        return getDataTable(list);
    }

    @GetMapping("/public/detail/{activityId}")
    public AjaxResult publicDetail(@PathVariable Long activityId)
    {
        activityService.incrementViewCount(activityId);
        return AjaxResult.success(activityService.selectIchActivityByActivityId(activityId));
    }

    @PostMapping("/signup")
    public AjaxResult signup(@RequestBody IchActivitySignup signup)
    {
        if (SecurityUtils.getAuthentication() != null) {
            signup.setUserId(SecurityUtils.getUserId());
        }
        return toAjax(activityService.signup(signup));
    }

    @PutMapping("/signup/cancel/{signupId}")
    public AjaxResult cancelSignup(@PathVariable Long signupId)
    {
        return toAjax(activityService.cancelSignup(signupId));
    }

    @PreAuthorize("@ss.hasPermi('ich:activity:list')")
    @GetMapping("/signup/list/{activityId}")
    public TableDataInfo signupList(@PathVariable Long activityId)
    {
        startPage();
        List<IchActivitySignup> list = activityService.selectSignupByActivityId(activityId);
        return getDataTable(list);
    }

    @GetMapping("/signup/my")
    public TableDataInfo mySignupList()
    {
        startPage();
        List<IchActivitySignup> list = activityService.selectMySignupList(SecurityUtils.getUserId());
        return getDataTable(list);
    }

    @PreAuthorize("@ss.hasPermi('ich:activity:edit')")
    @PutMapping("/signup/confirm/{signupId}")
    public AjaxResult confirmSignup(@PathVariable Long signupId)
    {
        return toAjax(activityService.confirmSignup(signupId));
    }

    @PreAuthorize("@ss.hasPermi('ich:activity:edit')")
    @PutMapping("/signup/checkin/{signupId}")
    public AjaxResult checkIn(@PathVariable Long signupId)
    {
        return toAjax(activityService.checkIn(signupId));
    }
}
