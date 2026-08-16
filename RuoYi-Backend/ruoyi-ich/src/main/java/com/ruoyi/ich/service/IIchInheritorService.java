package com.ruoyi.ich.service;

import java.util.List;
import java.util.Map;
import com.ruoyi.ich.domain.IchInheritor;

public interface IIchInheritorService
{
    public IchInheritor selectIchInheritorByInheritorId(Long inheritorId);

    public List<IchInheritor> selectIchInheritorList(IchInheritor ichInheritor);

    public int insertIchInheritor(IchInheritor ichInheritor);

    public int updateIchInheritor(IchInheritor ichInheritor);

    public int deleteIchInheritorByInheritorIds(Long[] inheritorIds);

    public int deleteIchInheritorByInheritorId(Long inheritorId);

    public List<IchInheritor> selectInheritorsByProjectId(Long projectId);

    public IchInheritor selectInheritorByUserId(Long userId);

    public int submitInheritor(Long inheritorId);

    public int auditInheritor(Long inheritorId, String auditResult, String auditOpinion);

    public String generateInheritorNo();

    public List<Map<String, Object>> countByRegion();

    public List<Map<String, Object>> countByLevel();
}
