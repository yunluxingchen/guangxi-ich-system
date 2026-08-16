package com.ruoyi.ich.service;

import java.util.List;
import com.ruoyi.ich.domain.IchAuditRecord;

public interface IIchAuditRecordService
{
    public IchAuditRecord selectIchAuditRecordByRecordId(Long recordId);

    public List<IchAuditRecord> selectIchAuditRecordList(IchAuditRecord ichAuditRecord);

    public List<IchAuditRecord> selectAuditRecordsByBusiness(String businessType, Long businessId);

    public int insertIchAuditRecord(IchAuditRecord ichAuditRecord);

    public int deleteIchAuditRecordByRecordId(Long recordId);

    public int deleteIchAuditRecordByRecordIds(Long[] recordIds);
}
