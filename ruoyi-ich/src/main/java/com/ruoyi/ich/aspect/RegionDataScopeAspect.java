package com.ruoyi.ich.aspect;

import java.lang.reflect.Method;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.springframework.stereotype.Component;
import com.ruoyi.common.annotation.DataScope;
import com.ruoyi.common.core.domain.BaseEntity;
import com.ruoyi.common.core.domain.entity.SysRole;
import com.ruoyi.common.core.domain.entity.SysUser;
import com.ruoyi.common.core.text.Convert;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.common.utils.spring.SpringUtils;
import com.ruoyi.ich.domain.IchActivity;
import com.ruoyi.ich.domain.IchInheritor;
import com.ruoyi.ich.domain.IchProject;
import com.ruoyi.system.service.ISysRoleService;

/**
 * 地域数据权限处理
 *
 * @author ruoyi
 */
@Aspect
@Component
public class RegionDataScopeAspect
{
    /**
     * 全部数据权限
     */
    public static final String DATA_SCOPE_ALL = "1";

    /**
     * 自定义数据权限
     */
    public static final String DATA_SCOPE_CUSTOM = "2";

    /**
     * 本部门数据权限
     */
    public static final String DATA_SCOPE_DEPT = "3";

    /**
     * 本部门及以下数据权限
     */
    public static final String DATA_SCOPE_DEPT_AND_CHILD = "4";

    /**
     * 仅本人数据权限
     */
    public static final String DATA_SCOPE_SELF = "5";

    /**
     * 按地域数据权限
     */
    public static final String DATA_SCOPE_REGION = "6";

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
        handleDataScope(point);
    }

    protected void handleDataScope(final JoinPoint joinPoint)
    {
        // 获得注解
        DataScope controllerDataScope = getAnnotationLog(joinPoint);
        if (controllerDataScope == null)
        {
            return;
        }
        // 获取当前的用户
        SysUser currentUser = com.ruoyi.common.utils.SecurityUtils.getLoginUser().getUser();
        if (currentUser != null)
        {
            // 如果是超级管理员，则不过滤数据
            if (!currentUser.isAdmin())
            {
                dataScopeFilter(joinPoint, currentUser, controllerDataScope.deptAlias(),
                        controllerDataScope.userAlias());
            }
        }
    }

    /**
     * 数据范围过滤
     *
     * @param joinPoint 切点
     * @param user 用户
     * @param deptAlias 部门别名
     * @param userAlias 用户别名
     */
    public static void dataScopeFilter(JoinPoint joinPoint, SysUser user, String deptAlias, String userAlias)
    {
        StringBuilder sqlString = new StringBuilder();

        for (SysRole role : user.getRoles())
        {
            String dataScope = role.getDataScope();
            // 按地域数据权限
            if (DATA_SCOPE_REGION.equals(dataScope))
            {
                // 根据用户的地域编码进行数据过滤
                String regionCode = user.getRegionCode();
                if (StringUtils.isNotEmpty(regionCode))
                {
                    // 使用 LIKE 匹配前缀，实现上级可看下级数据
                    sqlString.append(StringUtils.format(
                            " OR {}.region_code LIKE CONCAT('{}', '%') ",
                            deptAlias, regionCode));
                }
            }
            // 其他数据权限类型保持原有逻辑
            else if (DATA_SCOPE_ALL.equals(dataScope))
            {
                sqlString = new StringBuilder();
                break;
            }
            else if (DATA_SCOPE_CUSTOM.equals(dataScope))
            {
                sqlString.append(StringUtils.format(
                        " OR {}.dept_id IN ( SELECT dept_id FROM sys_role_dept WHERE role_id = {} ) ", deptAlias,
                        role.getRoleId()));
            }
            else if (DATA_SCOPE_DEPT.equals(dataScope))
            {
                sqlString.append(StringUtils.format(" OR {}.dept_id = {} ", deptAlias, user.getDeptId()));
            }
            else if (DATA_SCOPE_DEPT_AND_CHILD.equals(dataScope))
            {
                sqlString.append(StringUtils.format(
                        " OR {}.dept_id IN ( SELECT dept_id FROM sys_dept WHERE dept_id = {} or find_in_set( {} , ancestors ) )",
                        deptAlias, user.getDeptId(), user.getDeptId()));
            }
            else if (DATA_SCOPE_SELF.equals(dataScope))
            {
                if (StringUtils.isNotBlank(userAlias))
                {
                    sqlString.append(StringUtils.format(" OR {}.user_id = {} ", userAlias, user.getUserId()));
                }
                else
                {
                    // 业务表提交人字段过滤
                    sqlString.append(StringUtils.format(" OR {}.submit_by = {} ", deptAlias, user.getUserId()));
                }
            }
        }

        if (StringUtils.isNotBlank(sqlString.toString()))
        {
            Object params = joinPoint.getArgs()[0];
            if (StringUtils.isNotNull(params) && params instanceof BaseEntity)
            {
                BaseEntity baseEntity = (BaseEntity) params;
                baseEntity.getParams().put(DATA_SCOPE, " AND (" + sqlString.substring(4) + ")");
            }
        }
    }

    /**
     * 为实体对象设置地域编码条件
     *
     * @param entity 实体对象
     * @param user 当前用户
     */
    public static void setRegionCodeCondition(Object entity, SysUser user)
    {
        if (entity == null || user == null)
        {
            return;
        }

        String regionCode = user.getRegionCode();
        if (StringUtils.isEmpty(regionCode))
        {
            return;
        }

        // 根据实体类型设置地域编码
        if (entity instanceof IchProject)
        {
            IchProject project = (IchProject) entity;
            if (StringUtils.isEmpty(project.getRegionCode()))
            {
                project.setRegionCode(regionCode);
            }
        }
        else if (entity instanceof IchInheritor)
        {
            IchInheritor inheritor = (IchInheritor) entity;
            if (StringUtils.isEmpty(inheritor.getRegionCode()))
            {
                inheritor.setRegionCode(regionCode);
            }
        }
        else if (entity instanceof IchActivity)
        {
            IchActivity activity = (IchActivity) entity;
            if (StringUtils.isEmpty(activity.getRegionCode()))
            {
                activity.setRegionCode(regionCode);
            }
        }
    }

    /**
     * 是否存在注解，如果存在就获取
     */
    private DataScope getAnnotationLog(JoinPoint joinPoint)
    {
        Method signature = ((org.aspectj.lang.reflect.MethodSignature) joinPoint.getSignature()).getMethod();
        if (signature != null)
        {
            return signature.getAnnotation(DataScope.class);
        }
        return null;
    }
}
