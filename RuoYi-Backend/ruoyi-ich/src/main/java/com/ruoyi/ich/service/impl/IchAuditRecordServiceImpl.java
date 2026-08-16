package com.ruoyi.ich.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.ich.mapper.IchAuditRecordMapper;
import com.ruoyi.ich.domain.IchAuditRecord;
import com.ruoyi.ich.service.IIchAuditRecordService;

@Service
public class IchAuditRecordServiceImpl implements IIchAuditRecordService
{
    @Autowired
    private IchAuditRecordMapper auditRecordMapper;

    @Override
    public IchAuditRecord selectIchAuditRecordByRecordId(Long recordId)
    {
        return auditRecordMapper.selectIchAuditRecordByRecordId(recordId);
    }

    @Override
    public List<IchAuditRecord> selectIchAuditRecordList(IchAuditRecord ichAuditRecord)
    {
        return auditRecordMapper.selectIchAuditRecordList(ichAuditRecord);
    }

    @Override
    public List<IchAuditRecord> selectAuditRecordsByBusiness(String businessType, Long businessId)
    {
        return auditRecordMapper.selectAuditRecordsByBusiness(businessType, businessId);
    }

    @Override
    public int insertIchAuditRecord(IchAuditRecord ichAuditRecord)
    {
        return auditRecordMapper.insertIchAuditRecord(ichAuditRecord);
    }

    @Override
    public int deleteIchAuditRecordByRecordId(Long recordId)
    {
        return auditRecordMapper.deleteIchAuditRecordByRecordId(recordId);
    }

    @Override
    public int deleteIchAuditRecordByRecordIds(Long[] recordIds)
    {
        return auditRecordMapper.deleteIchAuditRecordByRecordIds(recordIds);
    }
}
