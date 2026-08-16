package com.ruoyi.ich.service;

import java.util.List;
import com.ruoyi.ich.domain.IchMediaResource;

public interface IIchMediaResourceService
{
    public IchMediaResource selectIchMediaResourceByResourceId(Long resourceId);

    public List<IchMediaResource> selectIchMediaResourceList(IchMediaResource ichMediaResource);

    public List<IchMediaResource> selectMediaByBusiness(String businessType, Long businessId);

    public int insertIchMediaResource(IchMediaResource ichMediaResource);

    public int updateIchMediaResource(IchMediaResource ichMediaResource);

    public int deleteIchMediaResourceByResourceIds(Long[] resourceIds);

    public int deleteIchMediaResourceByResourceId(Long resourceId);

    public int deleteByBusiness(String businessType, Long businessId);
}
