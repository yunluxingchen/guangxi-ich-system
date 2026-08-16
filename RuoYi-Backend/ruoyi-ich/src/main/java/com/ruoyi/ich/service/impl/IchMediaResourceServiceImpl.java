package com.ruoyi.ich.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.ich.domain.IchMediaResource;
import com.ruoyi.ich.mapper.IchMediaResourceMapper;
import com.ruoyi.ich.service.IIchMediaResourceService;

@Service
public class IchMediaResourceServiceImpl implements IIchMediaResourceService
{
    @Autowired
    private IchMediaResourceMapper mediaResourceMapper;

    @Override
    public IchMediaResource selectIchMediaResourceByResourceId(Long resourceId)
    {
        return mediaResourceMapper.selectIchMediaResourceByResourceId(resourceId);
    }

    @Override
    public List<IchMediaResource> selectIchMediaResourceList(IchMediaResource ichMediaResource)
    {
        return mediaResourceMapper.selectIchMediaResourceList(ichMediaResource);
    }

    @Override
    public List<IchMediaResource> selectMediaByBusiness(String businessType, Long businessId)
    {
        return mediaResourceMapper.selectMediaByBusiness(businessType, businessId);
    }

    @Override
    @Transactional
    public int insertIchMediaResource(IchMediaResource ichMediaResource)
    {
        ichMediaResource.setCreateTime(DateUtils.getNowDate());
        ichMediaResource.setUploadTime(DateUtils.getNowDate());
        ichMediaResource.setDelFlag("0");
        if (SecurityUtils.getAuthentication() != null) {
            ichMediaResource.setUploadBy(String.valueOf(SecurityUtils.getUserId()));
        }
        return mediaResourceMapper.insertIchMediaResource(ichMediaResource);
    }

    @Override
    @Transactional
    public int updateIchMediaResource(IchMediaResource ichMediaResource)
    {
        return mediaResourceMapper.updateIchMediaResource(ichMediaResource);
    }

    @Override
    @Transactional
    public int deleteIchMediaResourceByResourceIds(Long[] resourceIds)
    {
        return mediaResourceMapper.deleteIchMediaResourceByResourceIds(resourceIds);
    }

    @Override
    @Transactional
    public int deleteIchMediaResourceByResourceId(Long resourceId)
    {
        return mediaResourceMapper.deleteIchMediaResourceByResourceId(resourceId);
    }

    @Override
    @Transactional
    public int deleteByBusiness(String businessType, Long businessId)
    {
        return mediaResourceMapper.deleteByBusiness(businessType, businessId);
    }
}
