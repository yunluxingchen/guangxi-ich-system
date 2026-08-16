package com.ruoyi.ich.domain;

import java.util.Date;
import java.util.List;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 非遗项目对象 ich_project
 *
 * @author ruoyi
 * @date 2024-06-01
 */
@TableName("ich_project")
public class IchProject extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 项目ID */
    @TableId(type = IdType.AUTO)
    private Long projectId;

    /** 项目编号 */
    @Excel(name = "项目编号")
    private String projectNo;

    /** 项目名称 */
    @Excel(name = "项目名称")
    private String projectName;

    /** 非遗类别 */
    @Excel(name = "非遗类别", readConverterExp = "1=民间文学,2=传统音乐,3=传统舞蹈,4=传统戏剧,5=曲艺,6=传统体育游艺与杂技,7=传统美术,8=传统技艺,9=传统医药,10=民俗")
    private String projectCategory;

    /** 保护级别 */
    @Excel(name = "保护级别", readConverterExp = "1=国家级,2=自治区级,3=市级,4=县级")
    private String protectionLevel;

    /** 批次号 */
    @Excel(name = "批次号")
    private String batchNo;

    /** 所属地区代码 */
    private String regionCode;

    /** 所属地区名称 */
    @Excel(name = "所属地区")
    private String regionName;

    /** 所属民族 */
    @Excel(name = "所属民族")
    private String ethnicGroup;

    /** 纹样类型 */
    @Excel(name = "纹样类型")
    private String patternType;

    /** 项目简介 */
    private String projectIntro;

    /** 项目内容（富文本） */
    private String projectContent;

    /** 保护措施 */
    private String protectionMeasures;

    /** 传承状况 */
    private String inheritanceStatus;

    /** 历史渊源 */
    private String historicalOrigin;

    /** 审核状态（0草稿 1乡镇初审 2县级复审 3市级终审 4自治区发布 5已归档 -1已驳回） */
    @Excel(name = "审核状态", readConverterExp = "0=草稿,1=乡镇初审,2=县级复审,3=市级终审,4=自治区发布,5=已归档,-1=已驳回")
    private String currentStatus;

    /** 提交人ID */
    private String submitBy;

    /** 提交人名称 */
    @TableField(exist = false)
    private String submitByName;

    /** 提交时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "提交时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date submitTime;

    /** 发布时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "发布时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date publishTime;

    /** 浏览次数 */
    @Excel(name = "浏览次数")
    private Integer viewCount;

    /** 是否置顶（0否 1是） */
    private Integer isTop;

    /** 封面图片URL */
    private String coverImage;

    /** 状态（0正常 1停用） */
    private String status;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    /** 多媒体资源列表 */
    @TableField(exist = false)
    private List<IchMediaResource> mediaList;

    /** 审核记录列表 */
    @TableField(exist = false)
    private List<IchAuditRecord> auditRecords;

    /** 传承人列表 */
    @TableField(exist = false)
    private List<IchInheritor> inheritorList;

    public Long getProjectId() {
        return projectId;
    }

    public void setProjectId(Long projectId) {
        this.projectId = projectId;
    }

    public String getProjectNo() {
        return projectNo;
    }

    public void setProjectNo(String projectNo) {
        this.projectNo = projectNo;
    }

    public String getProjectName() {
        return projectName;
    }

    public void setProjectName(String projectName) {
        this.projectName = projectName;
    }

    public String getProjectCategory() {
        return projectCategory;
    }

    public void setProjectCategory(String projectCategory) {
        this.projectCategory = projectCategory;
    }

    public String getProtectionLevel() {
        return protectionLevel;
    }

    public void setProtectionLevel(String protectionLevel) {
        this.protectionLevel = protectionLevel;
    }

    public String getBatchNo() {
        return batchNo;
    }

    public void setBatchNo(String batchNo) {
        this.batchNo = batchNo;
    }

    public String getRegionCode() {
        return regionCode;
    }

    public void setRegionCode(String regionCode) {
        this.regionCode = regionCode;
    }

    public String getRegionName() {
        return regionName;
    }

    public void setRegionName(String regionName) {
        this.regionName = regionName;
    }

    public String getEthnicGroup() {
        return ethnicGroup;
    }

    public void setEthnicGroup(String ethnicGroup) {
        this.ethnicGroup = ethnicGroup;
    }

    public String getPatternType() {
        return patternType;
    }

    public void setPatternType(String patternType) {
        this.patternType = patternType;
    }

    public String getProjectIntro() {
        return projectIntro;
    }

    public void setProjectIntro(String projectIntro) {
        this.projectIntro = projectIntro;
    }

    public String getProjectContent() {
        return projectContent;
    }

    public void setProjectContent(String projectContent) {
        this.projectContent = projectContent;
    }

    public String getProtectionMeasures() {
        return protectionMeasures;
    }

    public void setProtectionMeasures(String protectionMeasures) {
        this.protectionMeasures = protectionMeasures;
    }

    public String getInheritanceStatus() {
        return inheritanceStatus;
    }

    public void setInheritanceStatus(String inheritanceStatus) {
        this.inheritanceStatus = inheritanceStatus;
    }

    public String getHistoricalOrigin() {
        return historicalOrigin;
    }

    public void setHistoricalOrigin(String historicalOrigin) {
        this.historicalOrigin = historicalOrigin;
    }

    public String getCurrentStatus() {
        return currentStatus;
    }

    public void setCurrentStatus(String currentStatus) {
        this.currentStatus = currentStatus;
    }

    public String getSubmitBy() {
        return submitBy;
    }

    public void setSubmitBy(String submitBy) {
        this.submitBy = submitBy;
    }

    public String getSubmitByName() {
        return submitByName;
    }

    public void setSubmitByName(String submitByName) {
        this.submitByName = submitByName;
    }

    public Date getSubmitTime() {
        return submitTime;
    }

    public void setSubmitTime(Date submitTime) {
        this.submitTime = submitTime;
    }

    public Date getPublishTime() {
        return publishTime;
    }

    public void setPublishTime(Date publishTime) {
        this.publishTime = publishTime;
    }

    public Integer getViewCount() {
        return viewCount;
    }

    public void setViewCount(Integer viewCount) {
        this.viewCount = viewCount;
    }

    public Integer getIsTop() {
        return isTop;
    }

    public void setIsTop(Integer isTop) {
        this.isTop = isTop;
    }

    public String getCoverImage() {
        return coverImage;
    }

    public void setCoverImage(String coverImage) {
        this.coverImage = coverImage;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getDelFlag() {
        return delFlag;
    }

    public void setDelFlag(String delFlag) {
        this.delFlag = delFlag;
    }

    public List<IchMediaResource> getMediaList() {
        return mediaList;
    }

    public void setMediaList(List<IchMediaResource> mediaList) {
        this.mediaList = mediaList;
    }

    public List<IchAuditRecord> getAuditRecords() {
        return auditRecords;
    }

    public void setAuditRecords(List<IchAuditRecord> auditRecords) {
        this.auditRecords = auditRecords;
    }

    public List<IchInheritor> getInheritorList() {
        return inheritorList;
    }

    public void setInheritorList(List<IchInheritor> inheritorList) {
        this.inheritorList = inheritorList;
    }
}
