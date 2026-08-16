package com.ruoyi.ich.service.impl;

import java.util.Date;
import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.ich.domain.IchAuditRecord;
import com.ruoyi.ich.domain.IchInheritor;
import com.ruoyi.ich.domain.IchMediaResource;
import com.ruoyi.ich.domain.IchProject;
import com.ruoyi.ich.mapper.IchAuditRecordMapper;
import com.ruoyi.ich.mapper.IchInheritorMapper;
import com.ruoyi.ich.mapper.IchMediaResourceMapper;
import com.ruoyi.ich.mapper.IchProjectMapper;
import com.ruoyi.ich.service.IIchProjectService;
import com.ruoyi.system.service.ISysUserService;

/**
 * 非遗项目Service业务层处理
 *
 * @author ruoyi
 * @date 2024-06-01
 */
@Service
public class IchProjectServiceImpl implements IIchProjectService
{
    @Autowired
    private IchProjectMapper ichProjectMapper;

    @Autowired
    private IchMediaResourceMapper mediaResourceMapper;

    @Autowired
    private IchAuditRecordMapper auditRecordMapper;

    @Autowired
    private IchInheritorMapper inheritorMapper;

    @Autowired
    private ISysUserService userService;

    /**
     * 审核状态流转定义
     */
    private static final String STATUS_DRAFT = "0";           // 草稿
    private static final String STATUS_TOWN_AUDIT = "1";      // 乡镇初审
    private static final String STATUS_COUNTY_AUDIT = "2";    // 县级复审
    private static final String STATUS_CITY_AUDIT = "3";      // 市级终审
    private static final String STATUS_PUBLISHED = "4";       // 自治区发布
    private static final String STATUS_ARCHIVED = "5";        // 已归档
    private static final String STATUS_REJECTED = "-1";       // 已驳回

    @Override
    public IchProject selectIchProjectByProjectId(Long projectId)
    {
        return ichProjectMapper.selectIchProjectByProjectId(projectId);
    }

    @Override
    public List<IchProject> selectIchProjectList(IchProject ichProject)
    {
        return ichProjectMapper.selectIchProjectList(ichProject);
    }

    @Override
    @Transactional
    public int insertIchProject(IchProject ichProject)
    {
        ichProject.setCreateTime(DateUtils.getNowDate());
        ichProject.setProjectNo(generateProjectNo());
        ichProject.setCurrentStatus(STATUS_DRAFT);
        ichProject.setViewCount(0);
        ichProject.setDelFlag("0");

        // 设置提交人信息
        if (SecurityUtils.getAuthentication() != null && SecurityUtils.getAuthentication().getPrincipal() != null) {
            ichProject.setSubmitBy(String.valueOf(SecurityUtils.getUserId()));
            ichProject.setSubmitTime(DateUtils.getNowDate());
        }

        int result = ichProjectMapper.insertIchProject(ichProject);

        if (StringUtils.isNotEmpty(ichProject.getMediaList())) {
            for (IchMediaResource media : ichProject.getMediaList()) {
                media.setBusinessType("PROJECT");
                media.setBusinessId(ichProject.getProjectId());
                media.setUploadTime(DateUtils.getNowDate());
                media.setUploadBy(String.valueOf(SecurityUtils.getUserId()));
                mediaResourceMapper.insertIchMediaResource(media);
            }
        }

        return result;
    }

    @Override
    @Transactional
    public int updateIchProject(IchProject ichProject)
    {
        ichProject.setUpdateTime(DateUtils.getNowDate());
        ichProject.setUpdateBy(String.valueOf(SecurityUtils.getUserId()));

        int result = ichProjectMapper.updateIchProject(ichProject);

        if (ichProject.getMediaList() != null)
        {
            mediaResourceMapper.deleteByBusiness("PROJECT", ichProject.getProjectId());
            for (IchMediaResource media : ichProject.getMediaList())
            {
                media.setBusinessType("PROJECT");
                media.setBusinessId(ichProject.getProjectId());
                media.setUploadTime(DateUtils.getNowDate());
                media.setUploadBy(String.valueOf(SecurityUtils.getUserId()));
                mediaResourceMapper.insertIchMediaResource(media);
            }
        }

        return result;
    }

    @Override
    @Transactional
    public int deleteIchProjectByProjectIds(Long[] projectIds)
    {
        return ichProjectMapper.deleteIchProjectByProjectIds(projectIds);
    }

    @Override
    @Transactional
    public int deleteIchProjectByProjectId(Long projectId)
    {
        return ichProjectMapper.deleteIchProjectByProjectId(projectId);
    }

    @Override
    @Transactional
    public int submitProject(Long projectId)
    {
        IchProject project = ichProjectMapper.selectIchProjectByProjectId(projectId);
        if (project == null) {
            throw new RuntimeException("项目不存在");
        }

        // 只有草稿或驳回状态才能提交
        if (!STATUS_DRAFT.equals(project.getCurrentStatus()) && !STATUS_REJECTED.equals(project.getCurrentStatus())) {
            throw new RuntimeException("当前状态不允许提交");
        }

        // 更新状态为乡镇初审
        int result = ichProjectMapper.updateProjectStatus(projectId, STATUS_TOWN_AUDIT);

        // 记录审核日志
        if (result > 0) {
            IchAuditRecord record = new IchAuditRecord();
            record.setBusinessType("PROJECT");
            record.setBusinessId(projectId);
            record.setBusinessName(project.getProjectName());
            record.setFromStatus(project.getCurrentStatus());
            record.setToStatus(STATUS_TOWN_AUDIT);
            record.setAuditResult("1");
            record.setAuditOpinion("提交审核");
            record.setAuditBy(String.valueOf(SecurityUtils.getUserId()));
            record.setAuditName(SecurityUtils.getUsername());
            record.setAuditTime(DateUtils.getNowDate());
            auditRecordMapper.insertIchAuditRecord(record);
        }

        return result;
    }

    @Override
    @Transactional
    public int auditProject(Long projectId, String auditResult, String auditOpinion)
    {
        IchProject project = ichProjectMapper.selectIchProjectByProjectId(projectId);
        if (project == null) {
            throw new RuntimeException("项目不存在");
        }

        String currentStatus = project.getCurrentStatus();
        String nextStatus;

        // 根据当前状态和审核结果确定下一状态
        if ("0".equals(auditResult)) {
            // 驳回
            nextStatus = STATUS_REJECTED;
        } else {
            // 通过，状态递进
            switch (currentStatus) {
                case STATUS_TOWN_AUDIT:
                    nextStatus = STATUS_COUNTY_AUDIT;
                    break;
                case STATUS_COUNTY_AUDIT:
                    nextStatus = STATUS_CITY_AUDIT;
                    break;
                case STATUS_CITY_AUDIT:
                    nextStatus = STATUS_PUBLISHED;
                    break;
                default:
                    throw new RuntimeException("当前状态不允许审核");
            }
        }

        // 更新项目状态
        int result = ichProjectMapper.updateProjectStatus(projectId, nextStatus);

        // 如果是发布状态，设置发布时间
        if (STATUS_PUBLISHED.equals(nextStatus)) {
            IchProject updateProject = new IchProject();
            updateProject.setProjectId(projectId);
            updateProject.setPublishTime(DateUtils.getNowDate());
            ichProjectMapper.updateIchProject(updateProject);
        }

        // 记录审核日志
        if (result > 0) {
            IchAuditRecord record = new IchAuditRecord();
            record.setBusinessType("PROJECT");
            record.setBusinessId(projectId);
            record.setBusinessName(project.getProjectName());
            record.setFromStatus(currentStatus);
            record.setToStatus(nextStatus);
            record.setAuditResult(auditResult);
            record.setAuditOpinion(auditOpinion);
            record.setAuditBy(String.valueOf(SecurityUtils.getUserId()));
            record.setAuditName(SecurityUtils.getUsername());
            record.setAuditTime(DateUtils.getNowDate());
            auditRecordMapper.insertIchAuditRecord(record);
        }

        return result;
    }

    @Override
    public IchProject getProjectDetail(Long projectId)
    {
        IchProject project = ichProjectMapper.selectIchProjectByProjectId(projectId);
        if (project != null) {
            List<IchMediaResource> mediaList = mediaResourceMapper.selectMediaByBusiness("PROJECT", projectId);
            project.setMediaList(mediaList);

            List<IchAuditRecord> auditRecords = auditRecordMapper.selectAuditRecordsByBusiness("PROJECT", projectId);
            project.setAuditRecords(auditRecords);

            List<IchInheritor> inheritorList = inheritorMapper.selectInheritorsByProjectId(projectId);
            project.setInheritorList(inheritorList);
        }
        return project;
    }

    @Override
    public int incrementViewCount(Long projectId)
    {
        return ichProjectMapper.incrementViewCount(projectId);
    }

    @Override
    public List<IchProject> selectPublicProjectList(IchProject ichProject)
    {
        ichProject.setCurrentStatus(STATUS_PUBLISHED);
        return ichProjectMapper.selectIchProjectList(ichProject);
    }

    @Override
    public List<Map<String, Object>> countByRegion()
    {
        return ichProjectMapper.countByRegion();
    }

    @Override
    public List<Map<String, Object>> countByCategory()
    {
        return ichProjectMapper.countByCategory();
    }

    @Override
    public List<Map<String, Object>> countByYear()
    {
        return ichProjectMapper.countByYear();
    }

    @Override
    public List<IchProject> selectHotProjects(Integer limit)
    {
        return ichProjectMapper.selectHotProjects(limit);
    }

    @Override
    public String generateProjectNo()
    {
        String prefix = "GX";
        String dateStr = DateUtils.dateTimeNow("yyyyMMdd");
        String seq = String.format("%04d", (int)(Math.random() * 10000));
        return prefix + dateStr + seq;
    }
}
