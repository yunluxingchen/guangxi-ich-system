package com.ruoyi.ich.service.impl;

import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.ich.domain.IchActivity;
import com.ruoyi.ich.domain.IchActivitySignup;
import com.ruoyi.ich.mapper.IchActivityMapper;
import com.ruoyi.ich.mapper.IchActivitySignupMapper;
import com.ruoyi.ich.service.IIchActivityService;

@Service
public class IchActivityServiceImpl implements IIchActivityService
{
    @Autowired
    private IchActivityMapper activityMapper;

    @Autowired
    private IchActivitySignupMapper signupMapper;

    @Override
    public IchActivity selectIchActivityByActivityId(Long activityId)
    {
        return activityMapper.selectIchActivityByActivityId(activityId);
    }

    @Override
    public List<IchActivity> selectIchActivityList(IchActivity ichActivity)
    {
        return activityMapper.selectIchActivityList(ichActivity);
    }

    @Override
    public List<IchActivity> selectPublicActivityList()
    {
        return activityMapper.selectPublicActivityList();
    }

    @Override
    @Transactional
    public int insertIchActivity(IchActivity ichActivity)
    {
        ichActivity.setCreateTime(DateUtils.getNowDate());
        ichActivity.setActivityNo(generateActivityNo());
        ichActivity.setCurrentStatus("4");
        ichActivity.setCurrentParticipants(0);
        ichActivity.setViewCount(0);
        ichActivity.setDelFlag("0");
        return activityMapper.insertIchActivity(ichActivity);
    }

    @Override
    @Transactional
    public int updateIchActivity(IchActivity ichActivity)
    {
        ichActivity.setUpdateTime(DateUtils.getNowDate());
        return activityMapper.updateIchActivity(ichActivity);
    }

    @Override
    @Transactional
    public int deleteIchActivityByActivityIds(Long[] activityIds)
    {
        return activityMapper.deleteIchActivityByActivityIds(activityIds);
    }

    @Override
    @Transactional
    public int deleteIchActivityByActivityId(Long activityId)
    {
        return activityMapper.deleteIchActivityByActivityId(activityId);
    }

    @Override
    @Transactional
    public int signup(IchActivitySignup signup)
    {
        IchActivity activity = activityMapper.selectIchActivityByActivityId(signup.getActivityId());
        if (activity == null) {
            throw new RuntimeException("活动不存在");
        }

        Date now = new Date();
        if (activity.getRegistrationEnd() != null && now.after(activity.getRegistrationEnd())) {
            throw new RuntimeException("报名已截止");
        }
        if (activity.getMaxParticipants() > 0 && activity.getCurrentParticipants() >= activity.getMaxParticipants()) {
            throw new RuntimeException("报名人数已满");
        }

        if (signup.getUserId() != null) {
            int exists = signupMapper.checkUserSignup(signup.getActivityId(), signup.getUserId());
            if (exists > 0) {
                throw new RuntimeException("您已报名该活动");
            }
        }

        signup.setActivityName(activity.getActivityName());
        signup.setStatus("0");
        signup.setSignupCount(signup.getSignupCount() == null ? 1 : signup.getSignupCount());
        signup.setCreateTime(DateUtils.getNowDate());

        int result = signupMapper.insertIchActivitySignup(signup);
        if (result > 0) {
            activityMapper.incrementParticipants(signup.getActivityId(), signup.getSignupCount());
        }
        return result;
    }

    @Override
    @Transactional
    public int cancelSignup(Long signupId)
    {
        IchActivitySignup signup = signupMapper.selectIchActivitySignupBySignupId(signupId);
        if (signup == null) {
            throw new RuntimeException("报名记录不存在");
        }
        signup.setStatus("2");
        signup.setUpdateTime(DateUtils.getNowDate());
        int result = signupMapper.updateIchActivitySignup(signup);
        if (result > 0) {
            activityMapper.decrementParticipants(signup.getActivityId(), signup.getSignupCount());
        }
        return result;
    }

    @Override
    public List<IchActivitySignup> selectSignupByActivityId(Long activityId)
    {
        return signupMapper.selectSignupByActivityId(activityId);
    }

    @Override
    public List<IchActivitySignup> selectMySignupList(Long userId)
    {
        IchActivitySignup query = new IchActivitySignup();
        query.setUserId(userId);
        return signupMapper.selectIchActivitySignupList(query);
    }

    @Override
    @Transactional
    public int confirmSignup(Long signupId)
    {
        IchActivitySignup signup = signupMapper.selectIchActivitySignupBySignupId(signupId);
        if (signup == null) {
            throw new RuntimeException("报名记录不存在");
        }
        signup.setStatus("1");
        signup.setUpdateTime(DateUtils.getNowDate());
        return signupMapper.updateIchActivitySignup(signup);
    }

    @Override
    @Transactional
    public int checkIn(Long signupId)
    {
        return signupMapper.updateCheckInTime(signupId);
    }

    @Override
    public int incrementViewCount(Long activityId)
    {
        return activityMapper.incrementViewCount(activityId);
    }

    @Override
    public String generateActivityNo()
    {
        String prefix = "HD";
        String dateStr = DateUtils.dateTimeNow("yyyyMMdd");
        String seq = String.format("%04d", (int)(Math.random() * 10000));
        return prefix + dateStr + seq;
    }
}
