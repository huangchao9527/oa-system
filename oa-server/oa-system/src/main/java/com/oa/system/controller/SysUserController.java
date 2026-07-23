package com.oa.system.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.common.result.Result;
import com.oa.system.entity.SysUser;
import com.oa.system.entity.SysUserRole;
import com.oa.system.entity.SysDept;
import com.oa.system.mapper.SysUserRoleMapper;
import com.oa.system.service.SysDeptService;
import com.oa.system.service.SysUserService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/users")
public class SysUserController {

    private final SysUserService sysUserService;
    private final SysUserRoleMapper sysUserRoleMapper;
    private final SysDeptService sysDeptService;
    private final PasswordEncoder passwordEncoder;

    public SysUserController(SysUserService sysUserService, SysUserRoleMapper sysUserRoleMapper,
                             SysDeptService sysDeptService, PasswordEncoder passwordEncoder) {
        this.sysUserService = sysUserService;
        this.sysUserRoleMapper = sysUserRoleMapper;
        this.sysDeptService = sysDeptService;
        this.passwordEncoder = passwordEncoder;
    }

    @GetMapping
    public Result<Page<SysUser>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(required = false) String keyword,
            @RequestParam(required = false) Long deptId,
            @RequestParam(defaultValue = "false") boolean includeChildren) {
        LambdaQueryWrapper<SysUser> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(keyword)) {
            wrapper.and(w -> w.like(SysUser::getEmployeeId, keyword)
                             .or().like(SysUser::getUsername, keyword)
                             .or().like(SysUser::getRealName, keyword));
        }
        if (deptId != null) {
            if (includeChildren) {
                List<Long> deptIds = collectDescendantDeptIds(sysDeptService.getDeptTree(), deptId);
                if (deptIds.isEmpty()) {
                    // 未找到该部门,返回空结果
                    wrapper.eq(SysUser::getDeptId, deptId);
                } else {
                    wrapper.in(SysUser::getDeptId, deptIds);
                }
            } else {
                wrapper.eq(SysUser::getDeptId, deptId);
            }
        }
        wrapper.orderByDesc(SysUser::getCreateTime);
        return Result.success(sysUserService.page(new Page<>(page, size), wrapper));
    }

    /**
     * 从部门树中递归收集指定部门及其所有后代部门 id(含自身)。
     */
    private List<Long> collectDescendantDeptIds(List<SysDept> tree, Long deptId) {
        List<Long> result = new ArrayList<>();
        for (SysDept dept : tree) {
            if (dept.getId().equals(deptId)) {
                result.add(dept.getId());
                collectChildren(dept, result);
            } else if (dept.getChildren() != null && !dept.getChildren().isEmpty()) {
                result.addAll(collectDescendantDeptIds(dept.getChildren(), deptId));
            }
        }
        return result;
    }

    private void collectChildren(SysDept dept, List<Long> result) {
        if (dept.getChildren() == null) return;
        for (SysDept child : dept.getChildren()) {
            result.add(child.getId());
            collectChildren(child, result);
        }
    }

    @GetMapping("/{id}")
    public Result<SysUser> getById(@PathVariable Long id) {
        return Result.success(sysUserService.getById(id));
    }

    @PostMapping
    public Result<Void> create(@RequestBody SysUser user) {
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        sysUserService.save(user);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody SysUser user) {
        user.setId(id);
        if (StringUtils.hasText(user.getPassword())) {
            user.setPassword(passwordEncoder.encode(user.getPassword()));
        } else {
            user.setPassword(null);
        }
        sysUserService.updateById(user);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        sysUserService.removeById(id);
        return Result.success();
    }

    @GetMapping("/{id}/roles")
    public Result<List<Long>> getRoles(@PathVariable Long id) {
        List<SysUserRole> list = sysUserRoleMapper.selectList(
                new LambdaQueryWrapper<SysUserRole>().eq(SysUserRole::getUserId, id));
        return Result.success(list.stream().map(SysUserRole::getRoleId).collect(Collectors.toList()));
    }

    @PutMapping("/{id}/roles")
    public Result<Void> setRoles(@PathVariable Long id, @RequestBody List<Long> roleIds) {
        sysUserRoleMapper.delete(new LambdaQueryWrapper<SysUserRole>().eq(SysUserRole::getUserId, id));
        for (Long roleId : roleIds) {
            SysUserRole ur = new SysUserRole();
            ur.setUserId(id);
            ur.setRoleId(roleId);
            sysUserRoleMapper.insert(ur);
        }
        return Result.success();
    }
}
