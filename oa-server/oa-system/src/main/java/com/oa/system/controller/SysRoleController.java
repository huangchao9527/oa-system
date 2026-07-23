package com.oa.system.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.common.result.Result;
import com.oa.system.entity.SysRole;
import com.oa.system.entity.SysRoleMenu;
import com.oa.system.mapper.SysRoleMenuMapper;
import com.oa.system.service.SysRoleService;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/roles")
public class SysRoleController {

    private final SysRoleService sysRoleService;
    private final SysRoleMenuMapper sysRoleMenuMapper;

    public SysRoleController(SysRoleService sysRoleService, SysRoleMenuMapper sysRoleMenuMapper) {
        this.sysRoleService = sysRoleService;
        this.sysRoleMenuMapper = sysRoleMenuMapper;
    }

    @GetMapping
    public Result<Page<SysRole>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        return Result.success(sysRoleService.page(new Page<>(page, size),
                new LambdaQueryWrapper<SysRole>().orderByAsc(SysRole::getRoleSort)));
    }

    @GetMapping("/all")
    public Result<List<SysRole>> all() {
        return Result.success(sysRoleService.list());
    }

    @GetMapping("/{id}")
    public Result<SysRole> getById(@PathVariable Long id) {
        return Result.success(sysRoleService.getById(id));
    }

    @PostMapping
    public Result<Void> create(@RequestBody SysRole role) {
        sysRoleService.save(role);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody SysRole role) {
        role.setId(id);
        sysRoleService.updateById(role);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        sysRoleService.removeById(id);
        return Result.success();
    }

    @GetMapping("/{id}/menus")
    public Result<List<Long>> getMenus(@PathVariable Long id) {
        List<SysRoleMenu> list = sysRoleMenuMapper.selectList(
                new LambdaQueryWrapper<SysRoleMenu>().eq(SysRoleMenu::getRoleId, id));
        return Result.success(list.stream().map(SysRoleMenu::getMenuId).collect(Collectors.toList()));
    }

    @PutMapping("/{id}/menus")
    public Result<Void> setMenus(@PathVariable Long id, @RequestBody List<Long> menuIds) {
        sysRoleMenuMapper.delete(new LambdaQueryWrapper<SysRoleMenu>().eq(SysRoleMenu::getRoleId, id));
        for (Long menuId : menuIds) {
            SysRoleMenu rm = new SysRoleMenu();
            rm.setRoleId(id);
            rm.setMenuId(menuId);
            sysRoleMenuMapper.insert(rm);
        }
        return Result.success();
    }
}
