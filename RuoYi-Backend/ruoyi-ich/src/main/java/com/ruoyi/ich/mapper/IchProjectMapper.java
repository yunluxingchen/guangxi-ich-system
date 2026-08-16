package com.ruoyi.ich.mapper;

import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.ich.domain.IchProject;
import org.apache.ibatis.annotations.Param;

/**
 * 非遗项目Mapper接口
 *
 * @author ruoyi
 * @date 2024-06-01
 */
public interface IchProjectMapper extends BaseMapper<IchProject>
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
     * 删除非遗项目
     *
     * @param projectId 非遗项目主键
     * @return 结果
     */
    public int deleteIchProjectByProjectId(Long projectId);

    /**
     * 批量删除非遗项目
     *
     * @param projectIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteIchProjectByProjectIds(Long[] projectIds);

    /**
     * 根据状态查询项目列表
     *
     * @param status 状态
     * @return 项目集合
     */
    public List<IchProject> selectIchProjectByStatus(@Param("status") String status);

    /**
     * 更新项目状态
     *
     * @param projectId 项目ID
     * @param status 状态
     * @return 结果
     */
    public int updateProjectStatus(@Param("projectId") Long projectId, @Param("status") String status);

    /**
     * 增加浏览次数
     *
     * @param projectId 项目ID
     * @return 结果
     */
    public int incrementViewCount(Long projectId);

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
    public List<IchProject> selectHotProjects(@Param("limit") Integer limit);
}
