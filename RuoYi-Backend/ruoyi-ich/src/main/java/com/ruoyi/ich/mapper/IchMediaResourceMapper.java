package com.ruoyi.ich.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.ich.domain.IchMediaResource;
import org.apache.ibatis.annotations.Param;

public interface IchMediaResourceMapper extends BaseMapper<IchMediaResource>
{
    public IchMediaResource selectIchMediaResourceByResourceId(Long resourceId);

    public List<IchMediaResource> selectIchMediaResourceList(IchMediaResource ichMediaResource);

    public List<IchMediaResource> selectMediaByBusiness(@Param("businessType") String businessType, @Param("businessId") Long businessId);

    public int insertIchMediaResource(IchMediaResource ichMediaResource);

    public int updateIchMediaResource(IchMediaResource ichMediaResource);

    public int deleteIchMediaResourceByResourceId(Long resourceId);

    public int deleteIchMediaResourceByResourceIds(Long[] resourceIds);

    public int deleteByBusiness(@Param("businessType") String businessType, @Param("businessId") Long businessId);
}
