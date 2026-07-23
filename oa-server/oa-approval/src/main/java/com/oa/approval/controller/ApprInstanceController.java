package com.oa.approval.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.approval.entity.ApprForm;
import com.oa.approval.entity.ApprInstance;
import com.oa.approval.entity.ApprNodeRecord;
import com.oa.approval.mapper.ApprFormMapper;
import com.oa.approval.mapper.ApprInstanceMapper;
import com.oa.approval.mapper.ApprNodeRecordMapper;
import com.oa.approval.service.ApprovalEngineService;
import com.oa.common.context.CurrentUserContext;
import com.oa.common.exception.BusinessException;
import com.oa.common.result.Result;
import com.oa.common.result.ResultCode;
import com.oa.security.utils.SecurityUtils;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/v1/approvals")
public class ApprInstanceController {

    private final ApprovalEngineService engineService;
    private final ApprInstanceMapper instanceMapper;
    private final ApprNodeRecordMapper nodeRecordMapper;
    private final ApprFormMapper formMapper;
    private final CurrentUserContext currentUserContext;

    public ApprInstanceController(ApprovalEngineService engineService,
                                  ApprInstanceMapper instanceMapper,
                                  ApprNodeRecordMapper nodeRecordMapper,
                                  ApprFormMapper formMapper,
                                  CurrentUserContext currentUserContext) {
        this.engineService = engineService;
        this.instanceMapper = instanceMapper;
        this.nodeRecordMapper = nodeRecordMapper;
        this.formMapper = formMapper;
        this.currentUserContext = currentUserContext;
    }

    // ============ 提交审批 ============

    @PostMapping("/instances")
    public Result<ApprInstance> submit(@RequestBody Map<String, Object> body) {
        Long formId = Long.valueOf(body.get("formId").toString());
        String title = (String) body.get("title");
        @SuppressWarnings("unchecked")
        Map<String, Object> formData = (Map<String, Object>) body.get("formData");

        if (title == null || title.isEmpty()) {
            throw new BusinessException(ResultCode.BAD_REQUEST.getCode(), "审批标题不能为空");
        }
        if (formData == null || formData.isEmpty()) {
            throw new BusinessException(ResultCode.BAD_REQUEST.getCode(), "表单数据不能为空");
        }

        Long userId = currentUserContext.getUserId();
        ApprInstance instance = engineService.submit(formId, userId, title, formData);
        return Result.success(instance);
    }

    // ============ 我的申请列表 ============

    @GetMapping("/instances/mine")
    public Result<Page<ApprInstance>> myInstances(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) Long formId,
            @RequestParam(required = false) String status) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<ApprInstance> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ApprInstance::getApplicantId, userId);
        if (formId != null) wrapper.eq(ApprInstance::getFormId, formId);
        if (status != null && !status.isEmpty()) wrapper.eq(ApprInstance::getStatus, status);
        wrapper.orderByDesc(ApprInstance::getCreateTime);
        return Result.success(instanceMapper.selectPage(new Page<>(page, size), wrapper));
    }

    // ============ 实例详情 (申请人或审批人可见) ============

    @GetMapping("/instances/{id}")
    public Result<Map<String, Object>> instanceDetail(@PathVariable Long id) {
        Long userId = currentUserContext.getUserId();
        List<String> roles = SecurityUtils.getRoles();

        ApprInstance instance = instanceMapper.selectById(id);
        if (instance == null) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "审批实例不存在");
        }

        // 可见性校验: 申请人、当前节点审批人、或同角色审批人可见
        boolean isApplicant = userId.equals(instance.getApplicantId());
        boolean isApprover = engineService.isCurrentApprover(id, userId);
        // 曾经审批过该实例的人也可见
        boolean wasApprover = nodeRecordMapper.selectCount(
                new LambdaQueryWrapper<ApprNodeRecord>()
                        .eq(ApprNodeRecord::getInstanceId, id)
                        .eq(ApprNodeRecord::getApproverId, userId)) > 0;

        if (!isApplicant && !isApprover && !wasApprover) {
            throw new BusinessException(ResultCode.FORBIDDEN.getCode(), "您无权查看此审批");
        }

        // 组装详情
        Map<String, Object> detail = new LinkedHashMap<>();
        detail.put("id", instance.getId());
        detail.put("formId", instance.getFormId());
        detail.put("applicantId", instance.getApplicantId());
        detail.put("title", instance.getTitle());
        detail.put("status", instance.getStatus());
        detail.put("formData", instance.getFormData());
        detail.put("currentNodeIndex", instance.getCurrentNodeIndex());
        detail.put("createTime", instance.getCreateTime());
        detail.put("updateTime", instance.getUpdateTime());

        // 表单定义 (用于前端动态渲染)
        ApprForm form = formMapper.selectById(instance.getFormId());
        if (form != null) {
            detail.put("formName", form.getFormName());
            detail.put("formSchema", form.getFormSchemaFields());
            detail.put("flowNodes", form.getFlowNodeList());
        }

        // 审批节点记录 (时间线)
        List<ApprNodeRecord> records = nodeRecordMapper.selectList(
                new LambdaQueryWrapper<ApprNodeRecord>()
                        .eq(ApprNodeRecord::getInstanceId, id)
                        .orderByAsc(ApprNodeRecord::getNodeIndex)
                        .orderByAsc(ApprNodeRecord::getCreateTime));
        detail.put("nodeRecords", records);

        // 当前用户是否为待审人
        detail.put("isCurrentApprover", isApprover);

        return Result.success(detail);
    }

    // ============ 审批通过 ============

    @PostMapping("/instances/{id}/approve")
    public Result<Void> approve(@PathVariable Long id, @RequestBody Map<String, String> body) {
        Long userId = currentUserContext.getUserId();
        String comment = body.getOrDefault("comment", "");
        engineService.approve(id, userId, comment);
        return Result.success();
    }

    // ============ 驳回 ============

    @PostMapping("/instances/{id}/reject")
    public Result<Void> reject(@PathVariable Long id, @RequestBody Map<String, String> body) {
        Long userId = currentUserContext.getUserId();
        String comment = body.getOrDefault("comment", "");
        engineService.reject(id, userId, comment);
        return Result.success();
    }

    // ============ 撤回 ============

    @DeleteMapping("/instances/{id}")
    public Result<Void> cancel(@PathVariable Long id) {
        Long userId = currentUserContext.getUserId();
        engineService.cancel(id, userId);
        return Result.success();
    }

    // ============ 待我审批列表 ============

    @GetMapping("/instances/todo")
    public Result<Page<Map<String, Object>>> todoList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();

        // 查询用户作为 PENDING 审批人的记录
        List<ApprNodeRecord> pendingRecords = nodeRecordMapper.selectList(
                new LambdaQueryWrapper<ApprNodeRecord>()
                        .eq(ApprNodeRecord::getApproverId, userId)
                        .eq(ApprNodeRecord::getAction, "PENDING")
                        .orderByDesc(ApprNodeRecord::getCreateTime));

        if (pendingRecords.isEmpty()) {
            return Result.success(new Page<>(page, size));
        }

        // 获取对应的实例
        List<Long> instanceIds = pendingRecords.stream()
                .map(ApprNodeRecord::getInstanceId)
                .distinct()
                .collect(Collectors.toList());

        // 分页处理 (简单实现: 内存分页)
        int total = instanceIds.size();
        int fromIndex = (page - 1) * size;
        int toIndex = Math.min(fromIndex + size, total);

        Page<Map<String, Object>> result = new Page<>(page, size, total);
        if (fromIndex < total) {
            List<Map<String, Object>> items = new ArrayList<>();
            for (Long instanceId : instanceIds.subList(fromIndex, toIndex)) {
                ApprInstance instance = instanceMapper.selectById(instanceId);
                if (instance == null) continue;

                ApprForm form = formMapper.selectById(instance.getFormId());
                ApprNodeRecord currentRecord = pendingRecords.stream()
                        .filter(r -> r.getInstanceId().equals(instanceId))
                        .findFirst().orElse(null);

                Map<String, Object> item = new LinkedHashMap<>();
                item.put("id", instance.getId());
                item.put("formId", instance.getFormId());
                item.put("formName", form != null ? form.getFormName() : null);
                item.put("title", instance.getTitle());
                item.put("status", instance.getStatus());
                item.put("applicantId", instance.getApplicantId());
                item.put("currentNodeName", currentRecord != null ? currentRecord.getNodeName() : null);
                item.put("createTime", instance.getCreateTime());
                items.add(item);
            }
            result.setRecords(items);
        }

        return Result.success(result);
    }

    // ============ 我已处理列表 ============

    @GetMapping("/instances/done")
    public Result<Page<Map<String, Object>>> doneList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();

        // 查询用户已处理的审批记录 (APPROVE/REJECT)
        List<ApprNodeRecord> doneRecords = nodeRecordMapper.selectList(
                new LambdaQueryWrapper<ApprNodeRecord>()
                        .eq(ApprNodeRecord::getApproverId, userId)
                        .in(ApprNodeRecord::getAction, "APPROVE", "REJECT")
                        .orderByDesc(ApprNodeRecord::getActionTime));

        if (doneRecords.isEmpty()) {
            return Result.success(new Page<>(page, size));
        }

        List<Long> instanceIds = doneRecords.stream()
                .map(ApprNodeRecord::getInstanceId)
                .distinct()
                .collect(Collectors.toList());

        int total = instanceIds.size();
        int fromIndex = (page - 1) * size;
        int toIndex = Math.min(fromIndex + size, total);

        Page<Map<String, Object>> result = new Page<>(page, size, total);
        if (fromIndex < total) {
            List<Map<String, Object>> items = new ArrayList<>();
            for (Long instanceId : instanceIds.subList(fromIndex, toIndex)) {
                ApprInstance instance = instanceMapper.selectById(instanceId);
                if (instance == null) continue;

                ApprForm form = formMapper.selectById(instance.getFormId());
                ApprNodeRecord myRecord = doneRecords.stream()
                        .filter(r -> r.getInstanceId().equals(instanceId))
                        .findFirst().orElse(null);

                Map<String, Object> item = new LinkedHashMap<>();
                item.put("id", instance.getId());
                item.put("formId", instance.getFormId());
                item.put("formName", form != null ? form.getFormName() : null);
                item.put("title", instance.getTitle());
                item.put("status", instance.getStatus());
                item.put("applicantId", instance.getApplicantId());
                item.put("myAction", myRecord != null ? myRecord.getAction() : null);
                item.put("myComment", myRecord != null ? myRecord.getComment() : null);
                item.put("actionTime", myRecord != null ? myRecord.getActionTime() : null);
                item.put("createTime", instance.getCreateTime());
                items.add(item);
            }
            result.setRecords(items);
        }

        return Result.success(result);
    }
}
