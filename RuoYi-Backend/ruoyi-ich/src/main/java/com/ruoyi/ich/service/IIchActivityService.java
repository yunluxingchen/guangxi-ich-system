package com.ruoyi.ich.service;

import java.util.List;
import com.ruoyi.ich.domain.IchActivity;
import com.ruoyi.ich.domain.IchActivitySignup;

public interface IIchActivityService
{
    public IchActivity selectIchActivityByActivityId(Long activityId);

    public List<IchActivity> selectIchActivityList(IchActivity ichActivity);

    public List<IchActivity> selectPublicActivityList();

    public int insertIchActivity(IchActivity ichActivity);

    public int updateIchActivity(IchActivity ichActivity);

    public int deleteIchActivityByActivityIds(Long[] activityIds);

    public int deleteIchActivityByActivityId(Long activityId);

    public int signup(IchActivitySignup signup);

    public int cancelSignup(Long signupId);

    public List<IchActivitySignup> selectSignupByActivityId(Long activityId);

    public List<IchActivitySignup> selectMySignupList(Long userId);

    public int confirmSignup(Long signupId);

    public int checkIn(Long signupId);

    public int incrementViewCount(Long activityId);

    public String generateActivityNo();
}
