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
import com.ruoyi.ich.domain.IchInheritor;
import com.ruoyi.ich.service.IIchInheritorService;

@RestController
@RequestMapping("/ich/inheritor")
public class IchInheritorController extends BaseController
{
    @Autowired
    private IIchInheritorService inheritorService;

    @PreAuthorize("@ss.hasPermi('ich:inheritor:list')")
    @GetMapping("/list")
    public TableDataInfo list(IchInheritor ichInheritor)
    {
        startPage();
        List<IchInheritor> list = inheritorService.selectIchInheritorList(ichInheritor);
        return getDataTable(list);
    }

    @PreAuthorize("@ss.hasPermi('ich:inheritor:export')")
    @Log(title = "传承人", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, IchInheritor ichInheritor)
    {
        List<IchInheritor> list = inheritorService.selectIchInheritorList(ichInheritor);
        ExcelUtil<IchInheritor> util = new ExcelUtil<IchInheritor>(IchInheritor.class);
        util.exportExcel(response, list, "传承人数据");
    }

    @GetMapping("/my")
    public AjaxResult myInfo()
    {
        return AjaxResult.success(inheritorService.selectInheritorByUserId(SecurityUtils.getUserId()));
    }

    @GetMapping("/project/{projectId}")
    public AjaxResult getByProject(@PathVariable Long projectId)
    {
        return AjaxResult.success(inheritorService.selectInheritorsByProjectId(projectId));
    }

    @PreAuthorize("@ss.hasPermi('ich:inheritor:query')")
    @GetMapping(value = "/{inheritorId}")
    public AjaxResult getInfo(@PathVariable("inheritorId") Long inheritorId)
    {
        return AjaxResult.success(inheritorService.selectIchInheritorByInheritorId(inheritorId));
    }

    @PreAuthorize("@ss.hasPermi('ich:inheritor:add')")
    @Log(title = "传承人", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody IchInheritor ichInheritor)
    {
        return toAjax(inheritorService.insertIchInheritor(ichInheritor));
    }

    @PreAuthorize("@ss.hasPermi('ich:inheritor:edit')")
    @Log(title = "传承人", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody IchInheritor ichInheritor)
    {
        return toAjax(inheritorService.updateIchInheritor(ichInheritor));
    }

    @PreAuthorize("@ss.hasPermi('ich:inheritor:remove')")
    @Log(title = "传承人", businessType = BusinessType.DELETE)
    @DeleteMapping("/{inheritorIds}")
    public AjaxResult remove(@PathVariable Long[] inheritorIds)
    {
        return toAjax(inheritorService.deleteIchInheritorByInheritorIds(inheritorIds));
    }

    @PreAuthorize("@ss.hasPermi('ich:inheritor:submit')")
    @Log(title = "传承人", businessType = BusinessType.UPDATE)
    @PutMapping("/submit/{inheritorId}")
    public AjaxResult submit(@PathVariable Long inheritorId)
    {
        return toAjax(inheritorService.submitInheritor(inheritorId));
    }

    @PreAuthorize("@ss.hasPermi('ich:inheritor:audit')")
    @Log(title = "传承人", businessType = BusinessType.UPDATE)
    @PutMapping("/audit")
    public AjaxResult audit(@RequestBody AuditRequest request)
    {
        return toAjax(inheritorService.auditInheritor(request.getId(), request.getAuditResult(), request.getAuditOpinion()));
    }

    @GetMapping("/public/list")
    public TableDataInfo publicList(IchInheritor ichInheritor)
    {
        startPage();
        ichInheritor.setCurrentStatus("4");
        List<IchInheritor> list = inheritorService.selectIchInheritorList(ichInheritor);
        return getDataTable(list);
    }

    @GetMapping("/public/detail/{inheritorId}")
    public AjaxResult publicDetail(@PathVariable("inheritorId") Long inheritorId)
    {
        return AjaxResult.success(inheritorService.selectIchInheritorByInheritorId(inheritorId));
    }

    public static class AuditRequest {
        private Long id;
        private String auditResult;
        private String auditOpinion;

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }
        public String getAuditResult() { return auditResult; }
        public void setAuditResult(String auditResult) { this.auditResult = auditResult; }
        public String getAuditOpinion() { return auditOpinion; }
        public void setAuditOpinion(String auditOpinion) { this.auditOpinion = auditOpinion; }
    }
}
