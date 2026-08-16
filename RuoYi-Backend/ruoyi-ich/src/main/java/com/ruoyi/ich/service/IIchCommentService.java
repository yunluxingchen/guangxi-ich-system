package com.ruoyi.ich.service;

import java.util.List;
import com.ruoyi.ich.domain.IchComment;

public interface IIchCommentService
{
    public IchComment selectIchCommentByCommentId(Long commentId);

    public List<IchComment> selectIchCommentList(IchComment ichComment);

    public List<IchComment> selectCommentTreeByProjectId(Long projectId);

    public int insertIchComment(IchComment ichComment);

    public int updateIchComment(IchComment ichComment);

    public int deleteIchCommentByCommentIds(Long[] commentIds);

    public int deleteIchCommentByCommentId(Long commentId);

    public int likeComment(Long commentId);

    public int auditComment(Long commentId, String status);

    public List<IchComment> selectPendingComments();
}
