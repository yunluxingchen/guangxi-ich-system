package com.ruoyi.ich.controller;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.ich.domain.IchAuditRecord;
import com.ruoyi.ich.domain.IchInheritor;
import com.ruoyi.ich.domain.IchProject;
import com.ruoyi.ich.service.IIchAuditRecordService;
import com.ruoyi.ich.service.IIchInheritorService;
import com.ruoyi.ich.service.IIchProjectService;

@RestController
@RequestMapping("/ich/audit")
public class IchAuditRecordController extends BaseController
{
    @Autowired
    private IIchAuditRecordService auditRecordService;

    @Autowired
    private IIchProjectService projectService;

    @Autowired
    private IIchInheritorService inheritorService;

    @PreAuthorize("@ss.hasPermi('ich:audit:list')")
    @GetMapping("/list")
    public TableDataInfo list(IchAuditRecord ichAuditRecord)
    {
        startPage();
        List<IchAuditRecord> list = auditRecordService.selectIchAuditRecordList(ichAuditRecord);
        return getDataTable(list);
    }

    @GetMapping("/my")
    public AjaxResult myRecords()
    {
        Long userId = SecurityUtils.getUserId();
        List<IchAuditRecord> records = new ArrayList<>();

        IchProject projectQuery = new IchProject();
        projectQuery.setSubmitBy(String.valueOf(userId));
        List<IchProject> projects = projectService.selectIchProjectList(projectQuery);
        for (IchProject project : projects)
        {
            records.addAll(auditRecordService.selectAuditRecordsByBusiness("PROJECT", project.getProjectId()));
        }

        IchInheritor inheritor = inheritorService.selectInheritorByUserId(userId);
        if (inheritor != null)
        {
            records.addAll(auditRecordService.selectAuditRecordsByBusiness("INHERITOR", inheritor.getInheritorId()));
        }

        records.sort(Comparator.comparing(IchAuditRecord::getAuditTime,
            Comparator.nullsLast(Comparator.reverseOrder())));
        return AjaxResult.success(records);
    }

    @GetMapping("/business")
    public AjaxResult getByBusiness(@RequestParam String businessType, @RequestParam Long businessId)
    {
        return AjaxResult.success(auditRecordService.selectAuditRecordsByBusiness(businessType, businessId));
    }

    @PreAuthorize("@ss.hasPermi('ich:audit:query')")
    @GetMapping(value = "/{recordId}")
    public AjaxResult getInfo(@PathVariable("recordId") Long recordId)
    {
        return AjaxResult.success(auditRecordService.selectIchAuditRecordByRecordId(recordId));
    }

    @PreAuthorize("@ss.hasPermi('ich:audit:remove')")
    @Log(title = "审核记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{recordIds}")
    public AjaxResult remove(@PathVariable Long[] recordIds)
    {
        return toAjax(auditRecordService.deleteIchAuditRecordByRecordIds(recordIds));
    }
}
