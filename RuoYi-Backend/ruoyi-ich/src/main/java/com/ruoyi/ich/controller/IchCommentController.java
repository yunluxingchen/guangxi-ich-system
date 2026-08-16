package com.ruoyi.ich.controller;

import java.util.List;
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
import com.ruoyi.ich.domain.IchComment;
import com.ruoyi.ich.service.IIchCommentService;

@RestController
@RequestMapping("/ich/comment")
public class IchCommentController extends BaseController
{
    @Autowired
    private IIchCommentService commentService;

    @PreAuthorize("@ss.hasPermi('ich:comment:list')")
    @GetMapping("/list")
    public TableDataInfo list(IchComment ichComment)
    {
        startPage();
        List<IchComment> list = commentService.selectIchCommentList(ichComment);
        return getDataTable(list);
    }

    @GetMapping("/my")
    public TableDataInfo myComments(IchComment query)
    {
        startPage();
        query.setCommentBy(SecurityUtils.getUserId());
        List<IchComment> list = commentService.selectIchCommentList(query);
        return getDataTable(list);
    }

    @GetMapping("/tree/{projectId}")
    public AjaxResult commentTree(@PathVariable Long projectId)
    {
        return AjaxResult.success(commentService.selectCommentTreeByProjectId(projectId));
    }

    @PostMapping
    public AjaxResult add(@RequestBody IchComment ichComment)
    {
        return toAjax(commentService.insertIchComment(ichComment));
    }

    @PreAuthorize("@ss.hasPermi('ich:comment:edit')")
    @Log(title = "评论", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody IchComment ichComment)
    {
        return toAjax(commentService.updateIchComment(ichComment));
    }

    @PreAuthorize("@ss.hasPermi('ich:comment:remove')")
    @Log(title = "评论", businessType = BusinessType.DELETE)
    @DeleteMapping("/{commentIds}")
    public AjaxResult remove(@PathVariable Long[] commentIds)
    {
        return toAjax(commentService.deleteIchCommentByCommentIds(commentIds));
    }

    @PutMapping("/like/{commentId}")
    public AjaxResult like(@PathVariable Long commentId)
    {
        return toAjax(commentService.likeComment(commentId));
    }

    @PreAuthorize("@ss.hasPermi('ich:comment:audit')")
    @PutMapping("/audit/{commentId}/{status}")
    public AjaxResult audit(@PathVariable Long commentId, @PathVariable String status)
    {
        return toAjax(commentService.auditComment(commentId, status));
    }

    @PreAuthorize("@ss.hasPermi('ich:comment:list')")
    @GetMapping("/pending")
    public TableDataInfo pending()
    {
        startPage();
        List<IchComment> list = commentService.selectPendingComments();
        return getDataTable(list);
    }
}
