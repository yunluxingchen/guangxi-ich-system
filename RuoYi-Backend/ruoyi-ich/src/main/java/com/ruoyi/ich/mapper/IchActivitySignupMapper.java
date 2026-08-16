package com.ruoyi.ich.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.ich.domain.IchActivitySignup;
import org.apache.ibatis.annotations.Param;

/**
 * 活动报名Mapper接口
 *
 * @author ruoyi
 * @date 2024-06-01
 */
public interface IchActivitySignupMapper extends BaseMapper<IchActivitySignup>
{
    /**
     * 查询活动报名
     *
     * @param signupId 活动报名主键
     * @return 活动报名
     */
    public IchActivitySignup selectIchActivitySignupBySignupId(Long signupId);

    /**
     * 查询活动报名列表
     *
     * @param ichActivitySignup 活动报名
     * @return 活动报名集合
     */
    public List<IchActivitySignup> selectIchActivitySignupList(IchActivitySignup ichActivitySignup);

    /**
     * 根据活动ID查询报名列表
     *
     * @param activityId 活动ID
     * @return 报名集合
     */
    public List<IchActivitySignup> selectSignupByActivityId(Long activityId);

    /**
     * 新增活动报名
     *
     * @param ichActivitySignup 活动报名
     * @return 结果
     */
    public int insertIchActivitySignup(IchActivitySignup ichActivitySignup);

    /**
     * 修改活动报名
     *
     * @param ichActivitySignup 活动报名
     * @return 结果
     */
    public int updateIchActivitySignup(IchActivitySignup ichActivitySignup);

    /**
     * 删除活动报名
     *
     * @param signupId 活动报名主键
     * @return 结果
     */
    public int deleteIchActivitySignupBySignupId(Long signupId);

    /**
     * 批量删除活动报名
     *
     * @param signupIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteIchActivitySignupBySignupIds(Long[] signupIds);

    /**
     * 检查用户是否已报名
     *
     * @param activityId 活动ID
     * @param userId 用户ID
     * @return 结果
     */
    public int checkUserSignup(@Param("activityId") Long activityId, @Param("userId") Long userId);

    /**
     * 更新签到时间
     *
     * @param signupId 报名ID
     * @return 结果
     */
    public int updateCheckInTime(Long signupId);
}
