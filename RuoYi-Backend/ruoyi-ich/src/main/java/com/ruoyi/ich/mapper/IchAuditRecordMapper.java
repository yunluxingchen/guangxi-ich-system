package com.ruoyi.ich.mapper;

import java.util.List;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.ich.domain.IchAuditRecord;
import org.apache.ibatis.annotations.Param;

/**
 * 审核记录Mapper接口
 *
 * @author ruoyi
 * @date 2024-06-01
 */
public interface IchAuditRecordMapper extends BaseMapper<IchAuditRecord>
{
    /**
     * 查询审核记录
     *
     * @param recordId 审核记录主键
     * @return 审核记录
     */
    public IchAuditRecord selectIchAuditRecordByRecordId(Long recordId);

    /**
     * 查询审核记录列表
     *
     * @param ichAuditRecord 审核记录
     * @return 审核记录集合
     */
    public List<IchAuditRecord> selectIchAuditRecordList(IchAuditRecord ichAuditRecord);

    /**
     * 新增审核记录
     *
     * @param ichAuditRecord 审核记录
     * @return 结果
     */
    public int insertIchAuditRecord(IchAuditRecord ichAuditRecord);

    /**
     * 修改审核记录
     *
     * @param ichAuditRecord 审核记录
     * @return 结果
     */
    public int updateIchAuditRecord(IchAuditRecord ichAuditRecord);

    /**
     * 删除审核记录
     *
     * @param recordId 审核记录主键
     * @return 结果
     */
    public int deleteIchAuditRecordByRecordId(Long recordId);

    /**
     * 批量删除审核记录
     *
     * @param recordIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteIchAuditRecordByRecordIds(Long[] recordIds);

    /**
     * 根据业务查询审核记录
     *
     * @param businessType 业务类型
     * @param businessId 业务ID
     * @return 审核记录列表
     */
    public List<IchAuditRecord> selectAuditRecordsByBusiness(@Param("businessType") String businessType, @Param("businessId") Long businessId);
}
