package com.oa.approval.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.approval.entity.*;
import com.oa.approval.mapper.*;
import com.oa.approval.service.ApprInstanceService;
import com.oa.attendance.entity.AttLeaveQuota;
import com.oa.attendance.mapper.AttLeaveQuotaMapper;
import com.oa.common.exception.BusinessException;
import com.oa.system.entity.SysDept;
import com.oa.system.entity.SysUser;
import com.oa.system.entity.SysUserRole;
import com.oa.system.mapper.SysDeptMapper;
import com.oa.system.mapper.SysUserMapper;
import com.oa.system.mapper.SysUserRoleMapper;
import org.flowable.engine.RuntimeService;
import org.flowable.engine.TaskService;
import org.flowable.engine.runtime.ProcessInstance;
import org.flowable.task.api.Task;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

@Service
public class ApprInstanceServiceImpl extends ServiceImpl<ApprInstanceMapper, ApprInstance> implements ApprInstanceService {

    private final RuntimeService runtimeService;
    private final TaskService taskService;
    private final ApprLeaveMapper apprLeaveMapper;
    private final ApprNodeRecordMapper apprNodeRecordMapper;
    private final ApprExpenseMapper apprExpenseMapper;
    private final ApprTravelMapper apprTravelMapper;
    private final ApprSealMapper apprSealMapper;
    private final ApprOvertimeMapper apprOvertimeMapper;
    private final ApprPurchaseMapper apprPurchaseMapper;
    private final SysUserMapper sysUserMapper;
    private final SysDeptMapper sysDeptMapper;
    private final SysUserRoleMapper sysUserRoleMapper;
    private final AttLeaveQuotaMapper attLeaveQuotaMapper;

    public ApprInstanceServiceImpl(RuntimeService runtimeService, TaskService taskService,
                                   ApprLeaveMapper apprLeaveMapper, ApprNodeRecordMapper apprNodeRecordMapper,
                                   ApprExpenseMapper apprExpenseMapper, ApprTravelMapper apprTravelMapper,
                                   ApprSealMapper apprSealMapper, ApprOvertimeMapper apprOvertimeMapper,
                                   ApprPurchaseMapper apprPurchaseMapper,
                                   SysUserMapper sysUserMapper, SysDeptMapper sysDeptMapper,
                                   SysUserRoleMapper sysUserRoleMapper, AttLeaveQuotaMapper attLeaveQuotaMapper) {
        this.runtimeService = runtimeService;
        this.taskService = taskService;
        this.apprLeaveMapper = apprLeaveMapper;
        this.apprNodeRecordMapper = apprNodeRecordMapper;
        this.apprExpenseMapper = apprExpenseMapper;
        this.apprTravelMapper = apprTravelMapper;
        this.apprSealMapper = apprSealMapper;
        this.apprOvertimeMapper = apprOvertimeMapper;
        this.apprPurchaseMapper = apprPurchaseMapper;
        this.sysUserMapper = sysUserMapper;
        this.sysDeptMapper = sysDeptMapper;
        this.sysUserRoleMapper = sysUserRoleMapper;
        this.attLeaveQuotaMapper = attLeaveQuotaMapper;
    }

    @Override
    @Transactional
    public ApprInstance submitLeave(Long applicantId, String title,
                                    String leaveType, String startDate, String endDate,
                                    BigDecimal duration, String reason) {
        SysUser applicant = sysUserMapper.selectById(applicantId);
        if (applicant == null) throw new BusinessException(404, "用户不存在");

        SysDept dept = sysDeptMapper.selectById(applicant.getDeptId());
        Long managerId = dept != null ? dept.getLeaderId() : null;

        Long hrUserId = findHrUser();

        ApprInstance instance = new ApprInstance();
        instance.setFormId(1L);
        instance.setApplicantId(applicantId);
        instance.setTitle(title != null ? title : applicant.getRealName() + "的请假申请");
        instance.setStatus("PENDING");
        instance.setCreateTime(LocalDateTime.now());
        baseMapper.insert(instance);

        ApprLeave leave = new ApprLeave();
        leave.setInstanceId(instance.getId());
        leave.setLeaveType(leaveType);
        leave.setStartDate(LocalDate.parse(startDate));
        leave.setEndDate(LocalDate.parse(endDate));
        leave.setDuration(duration);
        leave.setReason(reason);
        leave.setCreateTime(LocalDateTime.now());
        apprLeaveMapper.insert(leave);

        Map<String, Object> vars = new HashMap<>();
        vars.put("applicantId", applicantId.toString());
        vars.put("leaveType", leaveType);
        vars.put("duration", duration);
        vars.put("startDate", startDate);
        vars.put("endDate", endDate);
        vars.put("managerId", managerId != null ? managerId.toString() : "");
        vars.put("hrUserId", hrUserId != null ? hrUserId.toString() : "");
        vars.put("approvalResult", null);

        ProcessInstance pi = runtimeService.startProcessInstanceByKey(
                "leave-approval", String.valueOf(instance.getId()), vars);

        instance.setProcessDefId(pi.getProcessDefinitionId());
        instance.setProcessInstId(pi.getId());
        baseMapper.updateById(instance);

        assignManagerTask(pi, managerId, hrUserId, applicant, instance.getId());

        return instance;
    }

    @Override
    @Transactional
    public ApprInstance submitExpense(Long applicantId, String title,
                                      String expenseType, BigDecimal amount, String reason, Integer receiptCount) {
        SysUser applicant = sysUserMapper.selectById(applicantId);
        if (applicant == null) throw new BusinessException(404, "用户不存在");
        SysDept dept = sysDeptMapper.selectById(applicant.getDeptId());
        Long managerId = dept != null ? dept.getLeaderId() : null;
        Long hrUserId = findHrUser();

        ApprInstance instance = new ApprInstance();
        instance.setFormId(2L);
        instance.setApplicantId(applicantId);
        instance.setTitle(title != null ? title : applicant.getRealName() + "的报销申请");
        instance.setStatus("PENDING");
        instance.setCreateTime(LocalDateTime.now());
        baseMapper.insert(instance);

        ApprExpense expense = new ApprExpense();
        expense.setInstanceId(instance.getId());
        expense.setExpenseType(expenseType);
        expense.setAmount(amount);
        expense.setReason(reason);
        expense.setReceiptCount(receiptCount != null ? receiptCount : 0);
        expense.setCreateTime(LocalDateTime.now());
        apprExpenseMapper.insert(expense);

        Map<String, Object> vars = new HashMap<>();
        vars.put("applicantId", applicantId.toString());
        vars.put("expenseType", expenseType);
        vars.put("amount", amount);
        vars.put("managerId", managerId != null ? managerId.toString() : "");
        vars.put("approverId", hrUserId != null ? hrUserId.toString() : "");
        vars.put("approvalResult", null);

        ProcessInstance pi = runtimeService.startProcessInstanceByKey(
                "expense-approval", String.valueOf(instance.getId()), vars);
        instance.setProcessDefId(pi.getProcessDefinitionId());
        instance.setProcessInstId(pi.getId());
        baseMapper.updateById(instance);
        assignManagerTask(pi, managerId, hrUserId, applicant, instance.getId());
        return instance;
    }

    @Override
    @Transactional
    public ApprInstance submitTravel(Long applicantId, String title,
                                     String destination, String startDate, String endDate, Integer days, String purpose) {
        SysUser applicant = sysUserMapper.selectById(applicantId);
        if (applicant == null) throw new BusinessException(404, "用户不存在");
        SysDept dept = sysDeptMapper.selectById(applicant.getDeptId());
        Long managerId = dept != null ? dept.getLeaderId() : null;
        Long hrUserId = findHrUser();

        ApprInstance instance = new ApprInstance();
        instance.setFormId(3L);
        instance.setApplicantId(applicantId);
        instance.setTitle(title != null ? title : applicant.getRealName() + "的出差申请");
        instance.setStatus("PENDING");
        instance.setCreateTime(LocalDateTime.now());
        baseMapper.insert(instance);

        ApprTravel travel = new ApprTravel();
        travel.setInstanceId(instance.getId());
        travel.setDestination(destination);
        travel.setStartDate(LocalDate.parse(startDate));
        travel.setEndDate(LocalDate.parse(endDate));
        travel.setDays(days);
        travel.setPurpose(purpose);
        travel.setCreateTime(LocalDateTime.now());
        apprTravelMapper.insert(travel);

        Map<String, Object> vars = new HashMap<>();
        vars.put("applicantId", applicantId.toString());
        vars.put("destination", destination);
        vars.put("days", days);
        vars.put("managerId", managerId != null ? managerId.toString() : "");
        vars.put("approverId", hrUserId != null ? hrUserId.toString() : "");
        vars.put("approvalResult", null);

        ProcessInstance pi = runtimeService.startProcessInstanceByKey(
                "travel-approval", String.valueOf(instance.getId()), vars);
        instance.setProcessDefId(pi.getProcessDefinitionId());
        instance.setProcessInstId(pi.getId());
        baseMapper.updateById(instance);
        assignManagerTask(pi, managerId, hrUserId, applicant, instance.getId());
        return instance;
    }

    @Override
    @Transactional
    public ApprInstance submitSeal(Long applicantId, String title,
                                   String sealType, String docName, Integer copies, String reason) {
        SysUser applicant = sysUserMapper.selectById(applicantId);
        if (applicant == null) throw new BusinessException(404, "用户不存在");
        SysDept dept = sysDeptMapper.selectById(applicant.getDeptId());
        Long managerId = dept != null ? dept.getLeaderId() : null;
        Long hrUserId = findHrUser();

        ApprInstance instance = new ApprInstance();
        instance.setFormId(4L);
        instance.setApplicantId(applicantId);
        instance.setTitle(title != null ? title : applicant.getRealName() + "的用章申请");
        instance.setStatus("PENDING");
        instance.setCreateTime(LocalDateTime.now());
        baseMapper.insert(instance);

        ApprSeal seal = new ApprSeal();
        seal.setInstanceId(instance.getId());
        seal.setSealType(sealType);
        seal.setDocName(docName);
        seal.setCopies(copies != null ? copies : 1);
        seal.setReason(reason);
        seal.setCreateTime(LocalDateTime.now());
        apprSealMapper.insert(seal);

        Map<String, Object> vars = new HashMap<>();
        vars.put("applicantId", applicantId.toString());
        vars.put("sealType", sealType);
        vars.put("docName", docName);
        vars.put("managerId", managerId != null ? managerId.toString() : "");
        vars.put("approverId", hrUserId != null ? hrUserId.toString() : "");
        vars.put("approvalResult", null);

        ProcessInstance pi = runtimeService.startProcessInstanceByKey(
                "seal-approval", String.valueOf(instance.getId()), vars);
        instance.setProcessDefId(pi.getProcessDefinitionId());
        instance.setProcessInstId(pi.getId());
        baseMapper.updateById(instance);
        assignManagerTask(pi, managerId, hrUserId, applicant, instance.getId());
        return instance;
    }

    @Override
    @Transactional
    public ApprInstance submitOvertime(Long applicantId, String title,
                                       String startTime, String endTime, BigDecimal hours, String reason) {
        SysUser applicant = sysUserMapper.selectById(applicantId);
        if (applicant == null) throw new BusinessException(404, "用户不存在");
        SysDept dept = sysDeptMapper.selectById(applicant.getDeptId());
        Long managerId = dept != null ? dept.getLeaderId() : null;
        Long hrUserId = findHrUser();

        ApprInstance instance = new ApprInstance();
        instance.setFormId(5L);
        instance.setApplicantId(applicantId);
        instance.setTitle(title != null ? title : applicant.getRealName() + "的加班申请");
        instance.setStatus("PENDING");
        instance.setCreateTime(LocalDateTime.now());
        baseMapper.insert(instance);

        ApprOvertime overtime = new ApprOvertime();
        overtime.setInstanceId(instance.getId());
        overtime.setStartTime(LocalDateTime.parse(startTime));
        overtime.setEndTime(LocalDateTime.parse(endTime));
        overtime.setHours(hours);
        overtime.setReason(reason);
        overtime.setCreateTime(LocalDateTime.now());
        apprOvertimeMapper.insert(overtime);

        Map<String, Object> vars = new HashMap<>();
        vars.put("applicantId", applicantId.toString());
        vars.put("hours", hours);
        vars.put("managerId", managerId != null ? managerId.toString() : "");
        vars.put("approverId", hrUserId != null ? hrUserId.toString() : "");
        vars.put("approvalResult", null);

        ProcessInstance pi = runtimeService.startProcessInstanceByKey(
                "overtime-approval", String.valueOf(instance.getId()), vars);
        instance.setProcessDefId(pi.getProcessDefinitionId());
        instance.setProcessInstId(pi.getId());
        baseMapper.updateById(instance);
        assignManagerTask(pi, managerId, hrUserId, applicant, instance.getId());
        return instance;
    }

    @Override
    @Transactional
    public ApprInstance submitPurchase(Long applicantId, String title,
                                       String itemName, Integer quantity, BigDecimal estimatedAmount, String reason) {
        SysUser applicant = sysUserMapper.selectById(applicantId);
        if (applicant == null) throw new BusinessException(404, "用户不存在");
        SysDept dept = sysDeptMapper.selectById(applicant.getDeptId());
        Long managerId = dept != null ? dept.getLeaderId() : null;
        Long hrUserId = findHrUser();

        ApprInstance instance = new ApprInstance();
        instance.setFormId(6L);
        instance.setApplicantId(applicantId);
        instance.setTitle(title != null ? title : applicant.getRealName() + "的采购申请");
        instance.setStatus("PENDING");
        instance.setCreateTime(LocalDateTime.now());
        baseMapper.insert(instance);

        ApprPurchase purchase = new ApprPurchase();
        purchase.setInstanceId(instance.getId());
        purchase.setItemName(itemName);
        purchase.setQuantity(quantity != null ? quantity : 1);
        purchase.setEstimatedAmount(estimatedAmount);
        purchase.setReason(reason);
        purchase.setCreateTime(LocalDateTime.now());
        apprPurchaseMapper.insert(purchase);

        Map<String, Object> vars = new HashMap<>();
        vars.put("applicantId", applicantId.toString());
        vars.put("itemName", itemName);
        vars.put("amount", estimatedAmount);
        vars.put("managerId", managerId != null ? managerId.toString() : "");
        vars.put("approverId", hrUserId != null ? hrUserId.toString() : "");
        vars.put("approvalResult", null);

        ProcessInstance pi = runtimeService.startProcessInstanceByKey(
                "purchase-approval", String.valueOf(instance.getId()), vars);
        instance.setProcessDefId(pi.getProcessDefinitionId());
        instance.setProcessInstId(pi.getId());
        baseMapper.updateById(instance);
        assignManagerTask(pi, managerId, hrUserId, applicant, instance.getId());
        return instance;
    }

    private void assignManagerTask(ProcessInstance pi, Long managerId, Long hrUserId,
                                   SysUser applicant, Long instanceId) {
        Task task = taskService.createTaskQuery()
                .processInstanceId(pi.getId()).singleResult();
        if (task != null && managerId != null) {
            taskService.setAssignee(task.getId(), managerId.toString());

            ApprNodeRecord node = new ApprNodeRecord();
            node.setInstanceId(instanceId);
            node.setNodeName("部门经理审批");
            node.setTaskId(task.getId());
            node.setApproverId(managerId);
            SysUser mgr = sysUserMapper.selectById(managerId);
            node.setApproverName(mgr != null ? mgr.getRealName() : null);
            node.setCreateTime(LocalDateTime.now());
            apprNodeRecordMapper.insert(node);
        } else if (task != null && hrUserId != null) {
            taskService.setAssignee(task.getId(), hrUserId.toString());
            ApprNodeRecord node = new ApprNodeRecord();
            node.setInstanceId(instanceId);
            node.setNodeName("HR审批");
            node.setTaskId(task.getId());
            node.setApproverId(hrUserId);
            SysUser hr = sysUserMapper.selectById(hrUserId);
            node.setApproverName(hr != null ? hr.getRealName() : null);
            node.setCreateTime(LocalDateTime.now());
            apprNodeRecordMapper.insert(node);
        }
    }

    private Long findHrUser() {
        List<SysUserRole> urList = sysUserRoleMapper.selectList(
                new LambdaQueryWrapper<SysUserRole>().eq(SysUserRole::getRoleId, 3L));
        if (!urList.isEmpty()) {
            return urList.get(0).getUserId();
        }
        return null;
    }

    @Override
    public Page<Map<String, Object>> getTodoList(Long userId, int page, int size) {
        List<Task> tasks = taskService.createTaskQuery()
                .taskAssignee(String.valueOf(userId))
                .orderByTaskCreateTime().desc()
                .list();

        int total = tasks.size();
        int start = (page - 1) * size;
        int end = Math.min(start + size, total);

        List<Map<String, Object>> records = new ArrayList<>();
        for (int i = start; i < end; i++) {
            Task task = tasks.get(i);
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("taskId", task.getId());
            String instanceId = task.getProcessInstanceId();
            ProcessInstance pi = runtimeService.createProcessInstanceQuery()
                    .processInstanceId(instanceId).singleResult();
            String businessKey = pi != null ? pi.getBusinessKey() : null;
            item.put("instanceId", businessKey);

            if (businessKey != null) {
                ApprInstance inst = baseMapper.selectById(Long.valueOf(businessKey));
                if (inst != null) {
                    item.put("title", inst.getTitle());
                    item.put("applicantId", inst.getApplicantId());
                    SysUser applicant = sysUserMapper.selectById(inst.getApplicantId());
                    item.put("applicantName", applicant != null ? applicant.getRealName() : "");
                    item.put("status", inst.getStatus());
                    item.put("createTime", inst.getCreateTime());

                    LambdaQueryWrapper<ApprLeave> lqw = new LambdaQueryWrapper<>();
                    lqw.eq(ApprLeave::getInstanceId, inst.getId());
                    ApprLeave leave = apprLeaveMapper.selectOne(lqw);
                    if (leave != null) {
                        item.put("leaveType", leave.getLeaveType());
                        item.put("startDate", leave.getStartDate());
                        item.put("endDate", leave.getEndDate());
                        item.put("duration", leave.getDuration());
                        item.put("reason", leave.getReason());
                    }
                }
            }
            item.put("taskName", task.getName());
            item.put("taskCreateTime", task.getCreateTime());
            records.add(item);
        }

        Page<Map<String, Object>> result = new Page<>(page, size);
        result.setRecords(records);
        result.setTotal(total);
        return result;
    }

    @Override
    public Map<String, Object> getTaskDetail(Long instanceId, Long userId) {
        ApprInstance inst = baseMapper.selectById(instanceId);
        if (inst == null) throw new BusinessException(404, "审批实例不存在");

        // 权限校验：仅申请人、当前审批人、已处理过的审批人可查看详情
        boolean isApplicant = inst.getApplicantId().equals(userId);
        boolean isApprover = false;
        if (!isApplicant) {
            // 检查是否为当前待审批人（Flowable task assignee）
            if (inst.getProcessInstId() != null) {
                Task task = taskService.createTaskQuery()
                        .processInstanceId(inst.getProcessInstId()).singleResult();
                if (task != null && String.valueOf(userId).equals(task.getAssignee())) {
                    isApprover = true;
                }
            }
            // 检查是否为已处理过的审批人
            if (!isApprover) {
                Long recordCount = apprNodeRecordMapper.selectCount(
                        new LambdaQueryWrapper<ApprNodeRecord>()
                                .eq(ApprNodeRecord::getInstanceId, instanceId)
                                .eq(ApprNodeRecord::getApproverId, userId));
                isApprover = recordCount > 0;
            }
        }
        if (!isApplicant && !isApprover) {
            throw new BusinessException(403, "无权查看此审批详情");
        }

        Map<String, Object> detail = new LinkedHashMap<>();
        detail.put("instance", inst);

        LambdaQueryWrapper<ApprLeave> lqw = new LambdaQueryWrapper<>();
        lqw.eq(ApprLeave::getInstanceId, instanceId);
        detail.put("leave", apprLeaveMapper.selectOne(lqw));

        LambdaQueryWrapper<ApprNodeRecord> nrq = new LambdaQueryWrapper<>();
        nrq.eq(ApprNodeRecord::getInstanceId, instanceId).orderByAsc(ApprNodeRecord::getCreateTime);
        detail.put("nodeRecords", apprNodeRecordMapper.selectList(nrq));

        SysUser applicant = sysUserMapper.selectById(inst.getApplicantId());
        detail.put("applicantName", applicant != null ? applicant.getRealName() : "");

        return detail;
    }

    @Override
    @Transactional
    public void approve(Long userId, Long instanceId, String comment) {
        ApprInstance inst = baseMapper.selectById(instanceId);
        if (inst == null) throw new BusinessException(404, "审批实例不存在");
        if (!"PENDING".equals(inst.getStatus())) throw new BusinessException(400, "该审批已处理");

        RuntimeService rs = runtimeService;
        ProcessInstance pi = rs.createProcessInstanceQuery()
                .processInstanceId(inst.getProcessInstId()).singleResult();
        if (pi == null) throw new BusinessException(400, "流程实例不存在");

        Task task = taskService.createTaskQuery()
                .processInstanceId(pi.getId()).singleResult();
        if (task == null) throw new BusinessException(400, "没有待审批任务");
        if (!String.valueOf(userId).equals(task.getAssignee())) throw new BusinessException(400, "非当前审批人");

        SysUser approver = sysUserMapper.selectById(userId);

        ApprNodeRecord node = apprNodeRecordMapper.selectOne(
                new LambdaQueryWrapper<ApprNodeRecord>()
                        .eq(ApprNodeRecord::getTaskId, task.getId()));
        if (node != null) {
            node.setAction("APPROVE");
            node.setComment(comment);
            node.setActionTime(LocalDateTime.now());
            if (approver != null) node.setApproverName(approver.getRealName());
            apprNodeRecordMapper.updateById(node);
        }

        Map<String, Object> vars = new HashMap<>();
        vars.put("approvalResult", "APPROVE");
        taskService.complete(task.getId(), vars);

        Task nextTask = taskService.createTaskQuery()
                .processInstanceId(pi.getId()).singleResult();
        if (nextTask != null) {
            Map<String, Object> piVars = runtimeService.getVariables(pi.getId());
            String hrUserId = (String) piVars.get("hrUserId");
            if (hrUserId != null && !hrUserId.isEmpty()) {
                taskService.setAssignee(nextTask.getId(), hrUserId);
                ApprNodeRecord nextNode = new ApprNodeRecord();
                nextNode.setInstanceId(instanceId);
                nextNode.setNodeName("HR审批");
                nextNode.setTaskId(nextTask.getId());
                nextNode.setApproverId(Long.valueOf(hrUserId));
                SysUser hr = sysUserMapper.selectById(Long.valueOf(hrUserId));
                nextNode.setApproverName(hr != null ? hr.getRealName() : null);
                nextNode.setCreateTime(LocalDateTime.now());
                apprNodeRecordMapper.insert(nextNode);
            } else {
                taskService.complete(nextTask.getId());
                inst.setStatus("APPROVED");
                inst.setUpdateTime(LocalDateTime.now());
                baseMapper.updateById(inst);
                LambdaQueryWrapper<ApprLeave> lqw = new LambdaQueryWrapper<>();
                lqw.eq(ApprLeave::getInstanceId, instanceId);
                ApprLeave leave = apprLeaveMapper.selectOne(lqw);
                if (leave != null) {
                    deductQuota(inst.getApplicantId(), leave.getLeaveType(), leave.getDuration());
                }
            }
        } else {
            inst.setStatus("APPROVED");
            inst.setUpdateTime(LocalDateTime.now());
            baseMapper.updateById(inst);

            LambdaQueryWrapper<ApprLeave> lqw = new LambdaQueryWrapper<>();
            lqw.eq(ApprLeave::getInstanceId, instanceId);
            ApprLeave leave = apprLeaveMapper.selectOne(lqw);
            if (leave != null) {
                deductQuota(inst.getApplicantId(), leave.getLeaveType(), leave.getDuration());
            }
        }
    }

    @Override
    @Transactional
    public void reject(Long userId, Long instanceId, String comment) {
        ApprInstance inst = baseMapper.selectById(instanceId);
        if (inst == null) throw new BusinessException(404, "审批实例不存在");
        if (!"PENDING".equals(inst.getStatus())) throw new BusinessException(400, "该审批已处理");

        Task task = taskService.createTaskQuery()
                .processInstanceId(inst.getProcessInstId()).singleResult();
        if (task == null) throw new BusinessException(400, "没有待审批任务");
        if (!String.valueOf(userId).equals(task.getAssignee())) throw new BusinessException(400, "非当前审批人");

        SysUser approver = sysUserMapper.selectById(userId);

        ApprNodeRecord node = apprNodeRecordMapper.selectOne(
                new LambdaQueryWrapper<ApprNodeRecord>()
                        .eq(ApprNodeRecord::getTaskId, task.getId()));
        if (node != null) {
            node.setAction("REJECT");
            node.setComment(comment);
            node.setActionTime(LocalDateTime.now());
            if (approver != null) node.setApproverName(approver.getRealName());
            apprNodeRecordMapper.updateById(node);
        }

        Map<String, Object> vars = new HashMap<>();
        vars.put("approvalResult", "REJECT");
        taskService.complete(task.getId(), vars);

        inst.setStatus("REJECTED");
        inst.setUpdateTime(LocalDateTime.now());
        baseMapper.updateById(inst);
    }

    @Override
    public Page<Map<String, Object>> getDoneList(Long userId, int page, int size) {
        LambdaQueryWrapper<ApprNodeRecord> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ApprNodeRecord::getApproverId, userId)
               .isNotNull(ApprNodeRecord::getAction)
               .orderByDesc(ApprNodeRecord::getActionTime);
        Page<ApprNodeRecord> nodePage = apprNodeRecordMapper.selectPage(new Page<>(page, size), wrapper);

        List<Map<String, Object>> records = new ArrayList<>();
        for (ApprNodeRecord node : nodePage.getRecords()) {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("nodeId", node.getId());
            item.put("instanceId", node.getInstanceId());
            item.put("nodeName", node.getNodeName());
            item.put("action", node.getAction());
            item.put("comment", node.getComment());
            item.put("actionTime", node.getActionTime());

            ApprInstance inst = baseMapper.selectById(node.getInstanceId());
            if (inst != null) {
                item.put("title", inst.getTitle());
                item.put("applicantId", inst.getApplicantId());
                item.put("status", inst.getStatus());
                SysUser applicant = sysUserMapper.selectById(inst.getApplicantId());
                item.put("applicantName", applicant != null ? applicant.getRealName() : "");
            }
            records.add(item);
        }

        Page<Map<String, Object>> result = new Page<>(page, size);
        result.setRecords(records);
        result.setTotal(nodePage.getTotal());
        return result;
    }

    @Override
    @Transactional
    public void cancel(Long userId, Long instanceId) {
        ApprInstance inst = baseMapper.selectById(instanceId);
        if (inst == null) throw new BusinessException(404, "审批实例不存在");
        if (!inst.getApplicantId().equals(userId)) throw new BusinessException(400, "只能取消自己的申请");
        if (!"PENDING".equals(inst.getStatus())) throw new BusinessException(400, "只能取消待审批的申请");

        if (inst.getProcessInstId() != null) {
            runtimeService.deleteProcessInstance(inst.getProcessInstId(), "申请人取消");
        }

        inst.setStatus("CANCELLED");
        inst.setUpdateTime(LocalDateTime.now());
        baseMapper.updateById(inst);
    }

    private void deductQuota(Long userId, String leaveType, BigDecimal days) {
        int year = LocalDate.now().getYear();
        LambdaQueryWrapper<AttLeaveQuota> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(AttLeaveQuota::getUserId, userId).eq(AttLeaveQuota::getYear, year);
        AttLeaveQuota quota = attLeaveQuotaMapper.selectOne(wrapper);
        if (quota == null) return;

        switch (leaveType) {
            case "ANNUAL":
                quota.setUsedAnnual(quota.getUsedAnnual().add(days));
                break;
            case "SICK":
                quota.setUsedSick(quota.getUsedSick().add(days));
                break;
            case "PERSONAL":
                quota.setUsedPersonal(quota.getUsedPersonal().add(days));
                break;
            default:
                break;
        }
        attLeaveQuotaMapper.updateById(quota);
    }
}
