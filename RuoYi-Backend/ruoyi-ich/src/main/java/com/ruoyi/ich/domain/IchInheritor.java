package com.ruoyi.ich.domain;

import java.util.Date;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 传承人对象 ich_inheritor
 *
 * @author ruoyi
 * @date 2024-06-01
 */
@TableName("ich_inheritor")
public class IchInheritor extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 传承人ID */
    @TableId(type = IdType.AUTO)
    private Long inheritorId;

    /** 传承人编号 */
    @Excel(name = "传承人编号")
    private String inheritorNo;

    /** 姓名 */
    @Excel(name = "姓名")
    private String inheritorName;

    /** 性别（0男 1女 2未知） */
    @Excel(name = "性别", readConverterExp = "0=男,1=女,2=未知")
    private String gender;

    /** 出生日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "出生日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date birthDate;

    /** 身份证号 */
    private String idCard;

    /** 民族 */
    @Excel(name = "民族")
    private String ethnicGroup;

    /** 学历 */
    @Excel(name = "学历")
    private String education;

    /** 关联项目ID */
    private Long projectId;

    /** 关联项目名称 */
    @Excel(name = "关联项目")
    private String projectName;

    /** 传承人级别 */
    @Excel(name = "传承人级别", readConverterExp = "1=国家级,2=自治区级,3=市级,4=县级")
    private String inheritorLevel;

    /** 批次号 */
    @Excel(name = "批次号")
    private String batchNo;

    /** 所属地区代码 */
    private String regionCode;

    /** 所属地区名称 */
    @Excel(name = "所属地区")
    private String regionName;

    /** 详细地址 */
    private String address;

    /** 联系电话 */
    @Excel(name = "联系电话")
    private String phone;

    /** 电子邮箱 */
    private String email;

    /** 工作单位 */
    private String workUnit;

    /** 传承经历 */
    private String inheritanceStory;

    /** 技艺特点 */
    private String artSkills;

    /** 获得荣誉 */
    private String honors;

    /** 照片URL */
    private String photoUrl;

    /** 审核状态 */
    @Excel(name = "审核状态")
    private String currentStatus;

    /** 提交人ID */
    private Long submitBy;

    /** 关联系统用户ID */
    private Long userId;

    /** 状态（0正常 1停用） */
    private String status;

    /** 删除标志（0代表存在 2代表删除） */
    private String delFlag;

    public Long getInheritorId() {
        return inheritorId;
    }

    public void setInheritorId(Long inheritorId) {
        this.inheritorId = inheritorId;
    }

    public String getInheritorNo() {
        return inheritorNo;
    }

    public void setInheritorNo(String inheritorNo) {
        this.inheritorNo = inheritorNo;
    }

    public String getInheritorName() {
        return inheritorName;
    }

    public void setInheritorName(String inheritorName) {
        this.inheritorName = inheritorName;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public Date getBirthDate() {
        return birthDate;
    }

    public void setBirthDate(Date birthDate) {
        this.birthDate = birthDate;
    }

    public String getIdCard() {
        return idCard;
    }

    public void setIdCard(String idCard) {
        this.idCard = idCard;
    }

    public String getEthnicGroup() {
        return ethnicGroup;
    }

    public void setEthnicGroup(String ethnicGroup) {
        this.ethnicGroup = ethnicGroup;
    }

    public String getEducation() {
        return education;
    }

    public void setEducation(String education) {
        this.education = education;
    }

    public Long getProjectId() {
        return projectId;
    }

    public void setProjectId(Long projectId) {
        this.projectId = projectId;
    }

    public String getProjectName() {
        return projectName;
    }

    public void setProjectName(String projectName) {
        this.projectName = projectName;
    }

    public String getInheritorLevel() {
        return inheritorLevel;
    }

    public void setInheritorLevel(String inheritorLevel) {
        this.inheritorLevel = inheritorLevel;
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

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getWorkUnit() {
        return workUnit;
    }

    public void setWorkUnit(String workUnit) {
        this.workUnit = workUnit;
    }

    public String getInheritanceStory() {
        return inheritanceStory;
    }

    public void setInheritanceStory(String inheritanceStory) {
        this.inheritanceStory = inheritanceStory;
    }

    public String getArtSkills() {
        return artSkills;
    }

    public void setArtSkills(String artSkills) {
        this.artSkills = artSkills;
    }

    public String getHonors() {
        return honors;
    }

    public void setHonors(String honors) {
        this.honors = honors;
    }

    public String getPhotoUrl() {
        return photoUrl;
    }

    public void setPhotoUrl(String photoUrl) {
        this.photoUrl = photoUrl;
    }

    public String getCurrentStatus() {
        return currentStatus;
    }

    public void setCurrentStatus(String currentStatus) {
        this.currentStatus = currentStatus;
    }

    public Long getSubmitBy() {
        return submitBy;
    }

    public void setSubmitBy(Long submitBy) {
        this.submitBy = submitBy;
    }

    public Long getUserId() {
        return userId;
    }

    public void setUserId(Long userId) {
        this.userId = userId;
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
}
