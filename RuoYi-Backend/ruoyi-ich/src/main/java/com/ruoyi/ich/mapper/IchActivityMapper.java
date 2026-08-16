package com.ruoyi.ich.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.ich.domain.IchActivity;
import org.apache.ibatis.annotations.Param;

/**
 * 活动Mapper接口
 *
 * @author ruoyi
 * @date 2024-06-01
 */
public interface IchActivityMapper extends BaseMapper<IchActivity>
{
    /**
     * 查询活动
     *
     * @param activityId 活动主键
     * @return 活动
     */
    public IchActivity selectIchActivityByActivityId(Long activityId);

    /**
     * 查询活动列表
     *
     * @param ichActivity 活动
     * @return 活动集合
     */
    public List<IchActivity> selectIchActivityList(IchActivity ichActivity);

    /**
     * 查询公开活动列表
     *
     * @return 活动集合
     */
    public List<IchActivity> selectPublicActivityList();

    /**
     * 新增活动
     *
     * @param ichActivity 活动
     * @return 结果
     */
    public int insertIchActivity(IchActivity ichActivity);

    /**
     * 修改活动
     *
     * @param ichActivity 活动
     * @return 结果
     */
    public int updateIchActivity(IchActivity ichActivity);

    /**
     * 删除活动
     *
     * @param activityId 活动主键
     * @return 结果
     */
    public int deleteIchActivityByActivityId(Long activityId);

    /**
     * 批量删除活动
     *
     * @param activityIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteIchActivityByActivityIds(Long[] activityIds);

    /**
     * 增加当前报名人数
     *
     * @param activityId 活动ID
         * @param count 增加数量
     * @return 结果
     */
    public int incrementParticipants(@Param("activityId") Long activityId, @Param("count") Integer count);

    /**
     * 减少当前报名人数
     *
     * @param activityId 活动ID
     * @param count 减少数量
     * @return 结果
     */
    public int decrementParticipants(@Param("activityId") Long activityId, @Param("count") Integer count);

    /**
     * 增加浏览次数
     *
     * @param activityId 活动ID
     * @return 结果
     */
    public int incrementViewCount(Long activityId);
}
