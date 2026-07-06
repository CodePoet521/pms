package com.codepoet.owner.controller;

import com.codepoet.common.annotation.Log;
import com.codepoet.common.core.controller.BaseController;
import com.codepoet.common.core.domain.AjaxResult;
import com.codepoet.common.core.page.TableDataInfo;
import com.codepoet.common.enums.BusinessType;
import com.codepoet.common.utils.poi.ExcelUtil;
import com.codepoet.owner.domain.OwnerUser;
import com.codepoet.owner.service.IOwnerUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 业主信息Controller
 * 
 * @author CodePoet
 * @date 2024-01-15
 */
@RestController
@RequestMapping("/owner/user")
public class OwnerUserController extends BaseController
{
    @Autowired
    private IOwnerUserService ownerUserService;

    /**
     * 查询业主信息列表
     */
    @PreAuthorize("@ss.hasPermi('owner:user:list')")
    @GetMapping("/list")
    public TableDataInfo list(OwnerUser ownerUser)
    {
        startPage();
        List<OwnerUser> list = ownerUserService.selectOwnerUserList(ownerUser);
        return getDataTable(list);
    }

    /**
     * 导出业主信息列表
     */
    @PreAuthorize("@ss.hasPermi('owner:user:export')")
    @Log(title = "业主信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, OwnerUser ownerUser)
    {
        List<OwnerUser> list = ownerUserService.selectOwnerUserList(ownerUser);
        ExcelUtil<OwnerUser> util = new ExcelUtil<OwnerUser>(OwnerUser.class);
        util.exportExcel(response, list, "业主信息数据");
    }

    /**
     * 获取业主信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('owner:user:query')")
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(ownerUserService.selectOwnerUserById(id));
    }

    /**
     * 新增业主信息
     */
    @PreAuthorize("@ss.hasPermi('owner:user:add')")
    @Log(title = "业主信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody OwnerUser ownerUser)
    {
        ownerUser.setCreateBy(getUsername());
        return toAjax(ownerUserService.insertOwnerUser(ownerUser));
    }

    /**
     * 修改业主信息
     */
    @PreAuthorize("@ss.hasPermi('owner:user:edit')")
    @Log(title = "业主信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody OwnerUser ownerUser)
    {
        ownerUser.setUpdateBy(getUsername());
        return toAjax(ownerUserService.updateOwnerUser(ownerUser));
    }

    /**
     * 删除业主信息
     */
    @PreAuthorize("@ss.hasPermi('owner:user:remove')")
    @Log(title = "业主信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(ownerUserService.deleteOwnerUserByIds(ids));
    }
}
