package com.ruoyi.ich.service.impl;

import java.util.List;
import java.util.Map;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.ich.domain.IchAuditRecord;
import com.ruoyi.ich.domain.IchInheritor;
import com.ruoyi.ich.mapper.IchAuditRecordMapper;
import com.ruoyi.ich.mapper.IchInheritorMapper;
import com.ruoyi.ich.service.IIchInheritorService;

@Service
public class IchInheritorServiceImpl implements IIchInheritorService
{
    @Autowired
    private IchInheritorMapper inheritorMapper;

    @Autowired
    private IchAuditRecordMapper auditRecordMapper;

    private static final String STATUS_DRAFT = "0";
    private static final String STATUS_TOWN_AUDIT = "1";
    private static final String STATUS_COUNTY_AUDIT = "2";
    private static final String STATUS_CITY_AUDIT = "3";
    private static final String STATUS_PUBLISHED = "4";
    private static final String STATUS_REJECTED = "-1";

    @Override
    public IchInheritor selectIchInheritorByInheritorId(Long inheritorId)
    {
        return inheritorMapper.selectIchInheritorByInheritorId(inheritorId);
    }

    @Override
    public List<IchInheritor> selectIchInheritorList(IchInheritor ichInheritor)
    {
        return inheritorMapper.selectIchInheritorList(ichInheritor);
    }

    @Override
    @Transactional
    public int insertIchInheritor(IchInheritor ichInheritor)
    {
        ichInheritor.setCreateTime(DateUtils.getNowDate());
        ichInheritor.setInheritorNo(generateInheritorNo());
        ichInheritor.setCurrentStatus(STATUS_DRAFT);
        ichInheritor.setDelFlag("0");
        if (SecurityUtils.getAuthentication() != null) {
            ichInheritor.setSubmitBy(SecurityUtils.getUserId());
        }
        return inheritorMapper.insertIchInheritor(ichInheritor);
    }

    @Override
    @Transactional
    public int updateIchInheritor(IchInheritor ichInheritor)
    {
        ichInheritor.setUpdateTime(DateUtils.getNowDate());
        ichInheritor.setUpdateBy(String.valueOf(SecurityUtils.getUserId()));
        return inheritorMapper.updateIchInheritor(ichInheritor);
    }

    @Override
    @Transactional
    public int deleteIchInheritorByInheritorIds(Long[] inheritorIds)
    {
        return inheritorMapper.deleteIchInheritorByInheritorIds(inheritorIds);
    }

    @Override
    @Transactional
    public int deleteIchInheritorByInheritorId(Long inheritorId)
    {
        return inheritorMapper.deleteIchInheritorByInheritorId(inheritorId);
    }

    @Override
    public List<IchInheritor> selectInheritorsByProjectId(Long projectId)
    {
        return inheritorMapper.selectInheritorsByProjectId(projectId);
    }

    @Override
    public IchInheritor selectInheritorByUserId(Long userId)
    {
        return inheritorMapper.selectInheritorByUserId(userId);
    }

    @Override
    @Transactional
    public int submitInheritor(Long inheritorId)
    {
        IchInheritor inheritor = inheritorMapper.selectIchInheritorByInheritorId(inheritorId);
        if (inheritor == null) {
            throw new RuntimeException("传承人信息不存在");
        }
        if (!STATUS_DRAFT.equals(inheritor.getCurrentStatus()) && !STATUS_REJECTED.equals(inheritor.getCurrentStatus())) {
            throw new RuntimeException("当前状态不允许提交");
        }

        int result = inheritorMapper.updateInheritorStatus(inheritorId, STATUS_TOWN_AUDIT);
        if (result > 0) {
            IchAuditRecord record = new IchAuditRecord();
            record.setBusinessType("INHERITOR");
            record.setBusinessId(inheritorId);
            record.setBusinessName(inheritor.getInheritorName());
            record.setFromStatus(inheritor.getCurrentStatus());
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
    public int auditInheritor(Long inheritorId, String auditResult, String auditOpinion)
    {
        IchInheritor inheritor = inheritorMapper.selectIchInheritorByInheritorId(inheritorId);
        if (inheritor == null) {
            throw new RuntimeException("传承人信息不存在");
        }

        String currentStatus = inheritor.getCurrentStatus();
        String nextStatus;

        if ("0".equals(auditResult)) {
            nextStatus = STATUS_REJECTED;
        } else {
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

        int result = inheritorMapper.updateInheritorStatus(inheritorId, nextStatus);
        if (result > 0) {
            IchAuditRecord record = new IchAuditRecord();
            record.setBusinessType("INHERITOR");
            record.setBusinessId(inheritorId);
            record.setBusinessName(inheritor.getInheritorName());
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
    public String generateInheritorNo()
    {
        String prefix = "CR";
        String dateStr = DateUtils.dateTimeNow("yyyyMMdd");
        String seq = String.format("%04d", (int)(Math.random() * 10000));
        return prefix + dateStr + seq;
    }

    @Override
    public List<Map<String, Object>> countByRegion()
    {
        return inheritorMapper.countByRegion();
    }

    @Override
    public List<Map<String, Object>> countByLevel()
    {
        return inheritorMapper.countByLevel();
    }
}
