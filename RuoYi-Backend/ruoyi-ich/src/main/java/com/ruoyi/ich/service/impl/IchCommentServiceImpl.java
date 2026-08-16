package com.ruoyi.ich.service.impl;

import java.util.ArrayList;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.ich.domain.IchComment;
import com.ruoyi.ich.mapper.IchCommentMapper;
import com.ruoyi.ich.service.IIchCommentService;

@Service
public class IchCommentServiceImpl implements IIchCommentService
{
    @Autowired
    private IchCommentMapper commentMapper;

    @Override
    public IchComment selectIchCommentByCommentId(Long commentId)
    {
        return commentMapper.selectIchCommentByCommentId(commentId);
    }

    @Override
    public List<IchComment> selectIchCommentList(IchComment ichComment)
    {
        return commentMapper.selectIchCommentList(ichComment);
    }

    @Override
    public List<IchComment> selectCommentTreeByProjectId(Long projectId)
    {
        List<IchComment> topComments = commentMapper.selectTopCommentsByProjectId(projectId);
        for (IchComment comment : topComments) {
            List<IchComment> children = commentMapper.selectChildrenComments(comment.getCommentId());
            comment.setChildren(children != null ? children : new ArrayList<>());
        }
        return topComments;
    }

    @Override
    @Transactional
    public int insertIchComment(IchComment ichComment)
    {
        ichComment.setCreateTime(DateUtils.getNowDate());
        ichComment.setLikeCount(0);
        ichComment.setIsTop(0);
        ichComment.setDelFlag("0");

        if (ichComment.getParentId() == null) {
            ichComment.setParentId(0L);
            ichComment.setAncestors("0");
        } else if (ichComment.getParentId() > 0) {
            IchComment parent = commentMapper.selectIchCommentByCommentId(ichComment.getParentId());
            if (parent != null) {
                ichComment.setAncestors(parent.getAncestors() + "," + parent.getCommentId());
            }
        }

        if (SecurityUtils.getAuthentication() != null) {
            ichComment.setCommentBy(SecurityUtils.getUserId());
            ichComment.setCommentName(SecurityUtils.getUsername());
        }

        ichComment.setStatus("0");
        return commentMapper.insertIchComment(ichComment);
    }

    @Override
    @Transactional
    public int updateIchComment(IchComment ichComment)
    {
        ichComment.setUpdateTime(DateUtils.getNowDate());
        return commentMapper.updateIchComment(ichComment);
    }

    @Override
    @Transactional
    public int deleteIchCommentByCommentIds(Long[] commentIds)
    {
        return commentMapper.deleteIchCommentByCommentIds(commentIds);
    }

    @Override
    @Transactional
    public int deleteIchCommentByCommentId(Long commentId)
    {
        return commentMapper.deleteIchCommentByCommentId(commentId);
    }

    @Override
    @Transactional
    public int likeComment(Long commentId)
    {
        return commentMapper.incrementLikeCount(commentId);
    }

    @Override
    @Transactional
    public int auditComment(Long commentId, String status)
    {
        IchComment comment = new IchComment();
        comment.setCommentId(commentId);
        comment.setStatus(status);
        comment.setUpdateTime(DateUtils.getNowDate());
        return commentMapper.updateIchComment(comment);
    }

    @Override
    public List<IchComment> selectPendingComments()
    {
        return commentMapper.selectPendingComments();
    }
}
