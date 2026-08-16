package com.ruoyi.ich.aspect;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.springframework.stereotype.Component;
import com.ruoyi.common.annotation.DataScope;

/**
 * 地域数据权限处理 - 暂时禁用
 */
@Aspect
@Component
public class RegionDataScopeAspect
{
    /**
     * 数据权限过滤关键字
     */
    public static final String DATA_SCOPE = "dataScope";

    /**
     * 地域编码字段名
     */
    public static final String REGION_CODE_FIELD = "regionCode";

    @Before("@annotation(com.ruoyi.common.annotation.DataScope)")
    public void doBefore(JoinPoint point) throws Throwable
    {
        // 地域数据权限功能暂时禁用
        // 如需启用，需要实现SysUser.getRegionCode()方法
    }
}
