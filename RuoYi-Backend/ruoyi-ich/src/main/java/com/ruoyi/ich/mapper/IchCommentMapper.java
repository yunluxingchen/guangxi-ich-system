package com.ruoyi.ich.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.ich.domain.IchComment;
import org.apache.ibatis.annotations.Param;

/**
 * 评论Mapper接口
 *
 * @author ruoyi
 * @date 2024-06-01
 */
public interface IchCommentMapper extends BaseMapper<IchComment>
{
    /**
     * 查询评论
     *
     * @param commentId 评论主键
     * @return 评论
     */
    public IchComment selectIchCommentByCommentId(Long commentId);

    /**
     * 查询评论列表
     *
     * @param ichComment 评论
     * @return 评论集合
     */
    public List<IchComment> selectIchCommentList(IchComment ichComment);

    /**
     * 查询项目的顶级评论
     *
     * @param projectId 项目ID
     * @return 评论集合
     */
    public List<IchComment> selectTopCommentsByProjectId(Long projectId);

    /**
     * 查询子评论
     *
     * @param parentId 父评论ID
     * @return 评论集合
     */
    public List<IchComment> selectChildrenComments(Long parentId);

    /**
     * 新增评论
     *
     * @param ichComment 评论
     * @return 结果
     */
    public int insertIchComment(IchComment ichComment);

    /**
     * 修改评论
     *
     * @param ichComment 评论
     * @return 结果
     */
    public int updateIchComment(IchComment ichComment);

    /**
     * 删除评论
     *
     * @param commentId 评论主键
     * @return 结果
     */
    public int deleteIchCommentByCommentId(Long commentId);

    /**
     * 批量删除评论
     *
     * @param commentIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteIchCommentByCommentIds(Long[] commentIds);

    /**
     * 增加点赞数
     *
     * @param commentId 评论ID
     * @return 结果
     */
    public int incrementLikeCount(Long commentId);

    /**
     * 查询待审核评论列表
     *
     * @return 评论集合
     */
    public List<IchComment> selectPendingComments();
}
