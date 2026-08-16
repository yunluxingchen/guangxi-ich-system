package com.ruoyi.ich.domain;

import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 审核记录对象 ich_audit_record
 *
 * @author ruoyi
 * @date 2024-06-01
 */
@TableName("ich_audit_record")
public class IchAuditRecord extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 记录ID */
    @TableId(type = IdType.AUTO)
    private Long recordId;

    /** 业务类型（PROJECT项目 INHERITOR传承人 ACTIVITY活动） */
    @Excel(name = "业务类型")
    private String businessType;

    /** 业务ID */
    private Long businessId;

    /** 业务名称 */
    @Excel(name = "业务名称")
    private String businessName;

    /** 原状态 */
    private String fromStatus;

    /** 目标状态 */
    @Excel(name = "目标状态")
    private String toStatus;

    /** 审核意见 */
    @Excel(name = "审核意见")
    private String auditOpinion;

    /** 审核结果（1通过 0驳回） */
    @Excel(name = "审核结果", readConverterExp = "1=通过,0=驳回")
    private String auditResult;

    /** 审核人ID */
    private String auditBy;

    /** 审核人姓名 */
    @Excel(name = "审核人")
    private String auditName;

    /** 审核部门 */
    @Excel(name = "审核部门")
    private String auditDept;

    /** 审核人所属地区 */
    private String auditRegion;

    /** 审核时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "审核时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date auditTime;

    public Long getRecordId() {
        return recordId;
    }

    public void setRecordId(Long recordId) {
        this.recordId = recordId;
    }

    public String getBusinessType() {
        return businessType;
    }

    public void setBusinessType(String businessType) {
        this.businessType = businessType;
    }

    public Long getBusinessId() {
        return businessId;
    }

    public void setBusinessId(Long businessId) {
        this.businessId = businessId;
    }

    public String getBusinessName() {
        return businessName;
    }

    public void setBusinessName(String businessName) {
        this.businessName = businessName;
    }

    public String getFromStatus() {
        return fromStatus;
    }

    public void setFromStatus(String fromStatus) {
        this.fromStatus = fromStatus;
    }

    public String getToStatus() {
        return toStatus;
    }

    public void setToStatus(String toStatus) {
        this.toStatus = toStatus;
    }

    public String getAuditOpinion() {
        return auditOpinion;
    }

    public void setAuditOpinion(String auditOpinion) {
        this.auditOpinion = auditOpinion;
    }

    public String getAuditResult() {
        return auditResult;
    }

    public void setAuditResult(String auditResult) {
        this.auditResult = auditResult;
    }

    public String getAuditBy() {
        return auditBy;
    }

    public void setAuditBy(String auditBy) {
        this.auditBy = auditBy;
    }

    public String getAuditName() {
        return auditName;
    }

    public void setAuditName(String auditName) {
        this.auditName = auditName;
    }

    public String getAuditDept() {
        return auditDept;
    }

    public void setAuditDept(String auditDept) {
        this.auditDept = auditDept;
    }

    public String getAuditRegion() {
        return auditRegion;
    }

    public void setAuditRegion(String auditRegion) {
        this.auditRegion = auditRegion;
    }

    public Date getAuditTime() {
        return auditTime;
    }

    public void setAuditTime(Date auditTime) {
        this.auditTime = auditTime;
    }
}
