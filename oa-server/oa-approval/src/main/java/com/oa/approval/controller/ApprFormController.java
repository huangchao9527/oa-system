package com.oa.approval.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.oa.approval.entity.ApprForm;
import com.oa.approval.entity.json.ApprInitiator;
import com.oa.approval.mapper.ApprFormMapper;
import com.oa.common.context.CurrentUserContext;
import com.oa.common.exception.BusinessException;
import com.oa.common.result.Result;
import com.oa.common.result.ResultCode;
import com.oa.security.utils.SecurityUtils;
import com.oa.system.entity.SysRole;
import com.oa.system.entity.SysUserRole;
import com.oa.system.mapper.SysRoleMapper;
import com.oa.system.mapper.SysUserRoleMapper;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/approvals")
public class ApprFormController {

    private final ApprFormMapper formMapper;
    private final SysUserRoleMapper userRoleMapper;
    private final SysRoleMapper roleMapper;
    private final CurrentUserContext currentUserContext;

    public ApprFormController(ApprFormMapper formMapper,
                              SysUserRoleMapper userRoleMapper,
                              SysRoleMapper roleMapper,
                              CurrentUserContext currentUserContext) {
        this.formMapper = formMapper;
        this.userRoleMapper = userRoleMapper;
        this.roleMapper = roleMapper;
        this.currentUserContext = currentUserContext;
    }

    // ============ 获取当前用户可见的表单列表 (含发起人范围过滤) ============

    @GetMapping("/forms")
    public Result<List<ApprForm>> listForms() {
        Long userId = currentUserContext.getUserId();
        List<String> roles = SecurityUtils.getRoles();

        // 获取用户角色ID列表 (用于发起人范围匹配)
        List<Long> userRoleIds = Collections.emptyList();
        if (roles != null && !roles.isEmpty()) {
            List<SysRole> roleList = roleMapper.selectList(
                    new LambdaQueryWrapper<SysRole>().in(SysRole::getRoleKey, roles));
            userRoleIds = roleList.stream().map(SysRole::getId).collect(Collectors.toList());
        }

        List<ApprForm> allForms = formMapper.selectList(
                new LambdaQueryWrapper<ApprForm>()
                        .eq(ApprForm::getStatus, 1)
                        .orderByAsc(ApprForm::getId));

        // 过滤: 只返回当前用户有发起权限的表单
        List<Long> finalUserRoleIds = userRoleIds;
        List<ApprForm> visibleForms = allForms.stream()
                .filter(form -> canInitiate(form, userId, finalUserRoleIds))
                .collect(Collectors.toList());

        return Result.success(visibleForms);
    }

    // ============ 获取所有表单 (含禁用，超管用) ============

    @GetMapping("/forms/all")
    @PreAuthorize("hasRole('super_admin')")
    public Result<List<ApprForm>> listAllForms() {
        List<ApprForm> forms = formMapper.selectList(
                new LambdaQueryWrapper<ApprForm>().orderByAsc(ApprForm::getId));
        return Result.success(forms);
    }

    // ============ 获取单个表单详情 ============

    @GetMapping("/forms/{id}")
    public Result<ApprForm> getForm(@PathVariable Long id) {
        ApprForm form = formMapper.selectById(id);
        if (form == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "表单不存在");
        }
        return Result.success(form);
    }

    // ============ 新增表单 (超管) ============

    @PostMapping("/forms")
    @PreAuthorize("hasRole('super_admin')")
    public Result<ApprForm> createForm(@RequestBody ApprForm form) {
        if (form.getFormName() == null || form.getFormKey() == null || form.getFormType() == null) {
            throw new BusinessException(ResultCode.BAD_REQUEST.getCode(), "表单名称/标识/类型不能为空");
        }
        form.setStatus(1);
        formMapper.insert(form);
        return Result.success(form);
    }

    // ============ 更新表单 (超管) ============

    @PutMapping("/forms/{id}")
    @PreAuthorize("hasRole('super_admin')")
    public Result<Void> updateForm(@PathVariable Long id, @RequestBody ApprForm form) {
        ApprForm existing = formMapper.selectById(id);
        if (existing == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "表单不存在");
        }
        form.setId(id);
        formMapper.updateById(form);
        return Result.success();
    }

    // ============ 删除表单 (超管，软删除) ============

    @DeleteMapping("/forms/{id}")
    @PreAuthorize("hasRole('super_admin')")
    public Result<Void> deleteForm(@PathVariable Long id) {
        ApprForm existing = formMapper.selectById(id);
        if (existing == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "表单不存在");
        }
        existing.setStatus(0);
        formMapper.updateById(existing);
        return Result.success();
    }

    // ============ 内部方法 ============

    private boolean canInitiate(ApprForm form, Long userId, List<Long> userRoleIds) {
        ApprInitiator init = form.getInitiators();
        if (init == null) return true;

        List<Long> roleIds = init.getRoleIds();
        List<Long> userIds = init.getUserIds();

        boolean hasRoleRestriction = roleIds != null && !roleIds.isEmpty();
        boolean hasUserRestriction = userIds != null && !userIds.isEmpty();

        if (!hasRoleRestriction && !hasUserRestriction) return true;

        if (hasUserRestriction && userIds.contains(userId)) return true;

        if (hasRoleRestriction && userRoleIds != null) {
            for (Long roleId : userRoleIds) {
                if (roleIds.contains(roleId)) return true;
            }
        }

        return false;
    }
}
