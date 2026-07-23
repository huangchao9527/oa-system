package com.oa.system.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.oa.common.context.CurrentUserContext;
import com.oa.common.result.Result;
import com.oa.system.entity.SysMenu;
import com.oa.system.service.SysMenuService;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/menus")
public class SysMenuController {

    private final SysMenuService sysMenuService;
    private final CurrentUserContext currentUserContext;

    public SysMenuController(SysMenuService sysMenuService, CurrentUserContext currentUserContext) {
        this.sysMenuService = sysMenuService;
        this.currentUserContext = currentUserContext;
    }

    @GetMapping("/tree")
    public Result<List<SysMenu>> tree() {
        return Result.success(sysMenuService.getMenuTree());
    }

    @GetMapping("/tree/all")
    public Result<List<SysMenu>> allTree() {
        List<SysMenu> all = sysMenuService.list(new LambdaQueryWrapper<SysMenu>()
                .orderByAsc(SysMenu::getSort));
        return Result.success(buildTree(all, 0L));
    }

    @GetMapping("/user")
    public Result<List<SysMenu>> userMenus() {
        Long userId = currentUserContext.getUserId();
        return Result.success(sysMenuService.getUserMenus(userId));
    }

    private List<SysMenu> buildTree(List<SysMenu> all, Long parentId) {
        return all.stream()
                .filter(m -> m.getParentId().equals(parentId))
                .peek(m -> m.setChildren(buildTree(all, m.getId())))
                .collect(Collectors.toList());
    }

    @GetMapping
    public Result<List<SysMenu>> list() {
        return Result.success(sysMenuService.list());
    }

    @GetMapping("/{id}")
    public Result<SysMenu> getById(@PathVariable Long id) {
        return Result.success(sysMenuService.getById(id));
    }

    @PostMapping
    public Result<Void> create(@RequestBody SysMenu menu) {
        sysMenuService.save(menu);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody SysMenu menu) {
        menu.setId(id);
        sysMenuService.updateById(menu);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        sysMenuService.removeById(id);
        return Result.success();
    }
}
