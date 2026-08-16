package com.ruoyi.ich.mapper;

import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.ich.domain.IchInheritor;
import org.apache.ibatis.annotations.Param;

public interface IchInheritorMapper extends BaseMapper<IchInheritor>
{
    public IchInheritor selectIchInheritorByInheritorId(Long inheritorId);

    public List<IchInheritor> selectIchInheritorList(IchInheritor ichInheritor);

    public int insertIchInheritor(IchInheritor ichInheritor);

    public int updateIchInheritor(IchInheritor ichInheritor);

    public int deleteIchInheritorByInheritorId(Long inheritorId);

    public int deleteIchInheritorByInheritorIds(Long[] inheritorIds);

    public List<IchInheritor> selectInheritorsByProjectId(Long projectId);

    public IchInheritor selectInheritorByUserId(Long userId);

    public int updateInheritorStatus(@Param("inheritorId") Long inheritorId, @Param("status") String status);

    public List<Map<String, Object>> countByRegion();

    public List<Map<String, Object>> countByLevel();
}
