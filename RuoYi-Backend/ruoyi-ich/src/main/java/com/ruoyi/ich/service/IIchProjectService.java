package com.ruoyi.ich.service;

import java.util.List;
import java.util.Map;
import com.ruoyi.ich.domain.IchProject;

/**
 * 非遗项目Service接口
 *
 * @author ruoyi
 * @date 2024-06-01
 */
public interface IIchProjectService
{
    /**
     * 查询非遗项目
     *
     * @param projectId 非遗项目主键
     * @return 非遗项目
     */
    public IchProject selectIchProjectByProjectId(Long projectId);

    /**
     * 查询非遗项目列表
     *
     * @param ichProject 非遗项目
     * @return 非遗项目集合
     */
    public List<IchProject> selectIchProjectList(IchProject ichProject);

    /**
     * 新增非遗项目
     *
     * @param ichProject 非遗项目
     * @return 结果
     */
    public int insertIchProject(IchProject ichProject);

    /**
     * 修改非遗项目
     *
     * @param ichProject 非遗项目
     * @return 结果
     */
    public int updateIchProject(IchProject ichProject);

    /**
     * 批量删除非遗项目
     *
     * @param projectIds 需要删除的非遗项目主键集合
     * @return 结果
     */
    public int deleteIchProjectByProjectIds(Long[] projectIds);

    /**
     * 删除非遗项目信息
     *
     * @param projectId 非遗项目主键
     * @return 结果
     */
    public int deleteIchProjectByProjectId(Long projectId);

    /**
     * 提交项目审核
     *
     * @param projectId 项目ID
     * @return 结果
     */
    public int submitProject(Long projectId);

    /**
     * 审核项目
     *
     * @param projectId 项目ID
     * @param auditResult 审核结果（1通过 0驳回）
     * @param auditOpinion 审核意见
     * @return 结果
     */
    public int auditProject(Long projectId, String auditResult, String auditOpinion);

    /**
     * 获取项目详情（包含多媒体资源）
     *
     * @param projectId 项目ID
     * @return 项目详情
     */
    public IchProject getProjectDetail(Long projectId);

    /**
     * 增加浏览次数
     *
     * @param projectId 项目ID
     * @return 结果
     */
    public int incrementViewCount(Long projectId);

    /**
     * 获取公开项目列表
     *
     * @param ichProject 查询条件
     * @return 项目列表
     */
    public List<IchProject> selectPublicProjectList(IchProject ichProject);

    /**
     * 统计各地区项目数量
     *
     * @return 统计结果
     */
    public List<Map<String, Object>> countByRegion();

    /**
     * 统计各类别项目数量
     *
     * @return 统计结果
     */
    public List<Map<String, Object>> countByCategory();

    /**
     * 按年份统计项目数量
     *
     * @return 统计结果
     */
    public List<Map<String, Object>> countByYear();

    /**
     * 获取热门项目排行
     *
     * @param limit 限制数量
     * @return 项目列表
     */
    public List<IchProject> selectHotProjects(Integer limit);

    /**
     * 生成项目编号
     *
     * @return 项目编号
     */
    public String generateProjectNo();
}
