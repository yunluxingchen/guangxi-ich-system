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
import com.ruoyi.common.annotation.DataScope;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.ich.domain.IchProject;
import com.ruoyi.ich.service.IIchProjectService;

/**
 * 非遗项目Controller
 *
 * @author ruoyi
 * @date 2024-06-01
 */
@RestController
@RequestMapping("/ich/project")
public class IchProjectController extends BaseController
{
    @Autowired
    private IIchProjectService ichProjectService;

    /**
     * 查询非遗项目列表
     */
    @PreAuthorize("@ss.hasPermi('ich:project:list')")
    @DataScope(deptAlias = "d")
    @GetMapping("/list")
    public TableDataInfo list(IchProject ichProject)
    {
        startPage();
        List<IchProject> list = ichProjectService.selectIchProjectList(ichProject);
        return getDataTable(list);
    }

    /**
     * 导出非遗项目列表
     */
    @PreAuthorize("@ss.hasPermi('ich:project:export')")
    @Log(title = "非遗项目", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, IchProject ichProject)
    {
        List<IchProject> list = ichProjectService.selectIchProjectList(ichProject);
        ExcelUtil<IchProject> util = new ExcelUtil<IchProject>(IchProject.class);
        util.exportExcel(response, list, "非遗项目数据");
    }

    /**
     * 获取非遗项目详细信息
     */
    @PreAuthorize("@ss.hasPermi('ich:project:query')")
    @GetMapping(value = "/{projectId}")
    public AjaxResult getInfo(@PathVariable("projectId") Long projectId)
    {
        return AjaxResult.success(ichProjectService.getProjectDetail(projectId));
    }

    /**
     * 新增非遗项目
     */
    @PreAuthorize("@ss.hasPermi('ich:project:add')")
    @Log(title = "非遗项目", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody IchProject ichProject)
    {
        return toAjax(ichProjectService.insertIchProject(ichProject));
    }

    /**
     * 修改非遗项目
     */
    @PreAuthorize("@ss.hasPermi('ich:project:edit')")
    @Log(title = "非遗项目", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody IchProject ichProject)
    {
        return toAjax(ichProjectService.updateIchProject(ichProject));
    }

    /**
     * 删除非遗项目
     */
    @PreAuthorize("@ss.hasPermi('ich:project:remove')")
    @Log(title = "非遗项目", businessType = BusinessType.DELETE)
    @DeleteMapping("/{projectIds}")
    public AjaxResult remove(@PathVariable Long[] projectIds)
    {
        return toAjax(ichProjectService.deleteIchProjectByProjectIds(projectIds));
    }

    /**
     * 提交项目审核
     */
    @PreAuthorize("@ss.hasPermi('ich:project:submit')")
    @Log(title = "非遗项目", businessType = BusinessType.UPDATE)
    @PutMapping("/submit/{projectId}")
    public AjaxResult submit(@PathVariable Long projectId)
    {
        return toAjax(ichProjectService.submitProject(projectId));
    }

    /**
     * 审核项目
     */
    @PreAuthorize("@ss.hasPermi('ich:project:audit')")
    @Log(title = "非遗项目", businessType = BusinessType.UPDATE)
    @PutMapping("/audit")
    public AjaxResult audit(@RequestBody AuditRequest request)
    {
        return toAjax(ichProjectService.auditProject(request.getProjectId(), request.getAuditResult(), request.getAuditOpinion()));
    }

    /**
     * 获取公开项目列表（数字展厅用）
     */
    @GetMapping("/public/list")
    public TableDataInfo publicList(IchProject ichProject)
    {
        startPage();
        List<IchProject> list = ichProjectService.selectPublicProjectList(ichProject);
        return getDataTable(list);
    }

    /**
     * 获取项目详情（公开访问）
     */
    @GetMapping("/public/detail/{projectId}")
    public AjaxResult publicDetail(@PathVariable Long projectId)
    {
        // 增加浏览次数
        ichProjectService.incrementViewCount(projectId);
        return AjaxResult.success(ichProjectService.getProjectDetail(projectId));
    }

    /**
     * 获取热门项目
     */
    @GetMapping("/hot/{limit}")
    public AjaxResult hotProjects(@PathVariable Integer limit)
    {
        return AjaxResult.success(ichProjectService.selectHotProjects(limit));
    }

    /**
     * 审核请求对象
     */
    public static class AuditRequest {
        private Long projectId;
        private String auditResult;
        private String auditOpinion;

        public Long getProjectId() {
            return projectId;
        }

        public void setProjectId(Long projectId) {
            this.projectId = projectId;
        }

        public String getAuditResult() {
            return auditResult;
        }

        public void setAuditResult(String auditResult) {
            this.auditResult = auditResult;
        }

        public String getAuditOpinion() {
            return auditOpinion;
        }

        public void setAuditOpinion(String auditOpinion) {
            this.auditOpinion = auditOpinion;
        }
    }
}
