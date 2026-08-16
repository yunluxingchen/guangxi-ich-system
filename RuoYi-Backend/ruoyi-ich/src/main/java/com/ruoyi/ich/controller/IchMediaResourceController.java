package com.ruoyi.ich.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.ich.domain.IchMediaResource;
import com.ruoyi.ich.service.IIchMediaResourceService;

@RestController
@RequestMapping("/ich/media")
public class IchMediaResourceController extends BaseController
{
    @Autowired
    private IIchMediaResourceService mediaResourceService;

    @PreAuthorize("@ss.hasPermi('ich:media:list')")
    @GetMapping("/list")
    public TableDataInfo list(IchMediaResource ichMediaResource)
    {
        startPage();
        List<IchMediaResource> list = mediaResourceService.selectIchMediaResourceList(ichMediaResource);
        return getDataTable(list);
    }

    @GetMapping("/business")
    public AjaxResult getByBusiness(@RequestParam String businessType, @RequestParam Long businessId)
    {
        return AjaxResult.success(mediaResourceService.selectMediaByBusiness(businessType, businessId));
    }

    @PreAuthorize("@ss.hasPermi('ich:media:query')")
    @GetMapping(value = "/{resourceId}")
    public AjaxResult getInfo(@PathVariable("resourceId") Long resourceId)
    {
        return AjaxResult.success(mediaResourceService.selectIchMediaResourceByResourceId(resourceId));
    }

    @Log(title = "多媒体资源", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody IchMediaResource ichMediaResource)
    {
        return toAjax(mediaResourceService.insertIchMediaResource(ichMediaResource));
    }

    @Log(title = "多媒体资源", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody IchMediaResource ichMediaResource)
    {
        return toAjax(mediaResourceService.updateIchMediaResource(ichMediaResource));
    }

    @PreAuthorize("@ss.hasPermi('ich:media:remove')")
    @Log(title = "多媒体资源", businessType = BusinessType.DELETE)
    @DeleteMapping("/{resourceIds}")
    public AjaxResult remove(@PathVariable Long[] resourceIds)
    {
        return toAjax(mediaResourceService.deleteIchMediaResourceByResourceIds(resourceIds));
    }
}
