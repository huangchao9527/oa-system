package com.oa.approval.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.approval.entity.*;
import com.oa.approval.mapper.*;
import com.oa.approval.service.ApprInstanceService;
import com.oa.common.context.CurrentUserContext;
import com.oa.common.result.Result;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/approvals")
public class ApprLeaveController {

    private final ApprInstanceService apprInstanceService;
    private final ApprLeaveMapper apprLeaveMapper;
    private final ApprExpenseMapper apprExpenseMapper;
    private final ApprTravelMapper apprTravelMapper;
    private final ApprSealMapper apprSealMapper;
    private final ApprOvertimeMapper apprOvertimeMapper;
    private final ApprPurchaseMapper apprPurchaseMapper;
    private final CurrentUserContext currentUserContext;

    public ApprLeaveController(ApprInstanceService apprInstanceService,
                               ApprLeaveMapper apprLeaveMapper,
                               ApprExpenseMapper apprExpenseMapper,
                               ApprTravelMapper apprTravelMapper,
                               ApprSealMapper apprSealMapper,
                               ApprOvertimeMapper apprOvertimeMapper,
                               ApprPurchaseMapper apprPurchaseMapper,
                               CurrentUserContext currentUserContext) {
        this.apprInstanceService = apprInstanceService;
        this.apprLeaveMapper = apprLeaveMapper;
        this.apprExpenseMapper = apprExpenseMapper;
        this.apprTravelMapper = apprTravelMapper;
        this.apprSealMapper = apprSealMapper;
        this.apprOvertimeMapper = apprOvertimeMapper;
        this.apprPurchaseMapper = apprPurchaseMapper;
        this.currentUserContext = currentUserContext;
    }

    // ==================== 通用审批接口 ====================

    @GetMapping("/todo")
    public Result<Page<Map<String, Object>>> todoList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        return Result.success(apprInstanceService.getTodoList(userId, page, size));
    }

    @GetMapping("/todo/{id}")
    public Result<Map<String, Object>> todoDetail(@PathVariable Long id) {
        return Result.success(apprInstanceService.getTaskDetail(id, currentUserContext.getUserId()));
    }

    @PostMapping("/todo/{id}/approve")
    public Result<Void> approve(@PathVariable Long id, @RequestBody Map<String, String> body) {
        Long userId = currentUserContext.getUserId();
        String comment = body.getOrDefault("comment", "");
        apprInstanceService.approve(userId, id, comment);
        return Result.success();
    }

    @PostMapping("/todo/{id}/reject")
    public Result<Void> reject(@PathVariable Long id, @RequestBody Map<String, String> body) {
        Long userId = currentUserContext.getUserId();
        String comment = body.getOrDefault("comment", "");
        apprInstanceService.reject(userId, id, comment);
        return Result.success();
    }

    @GetMapping("/done")
    public Result<Page<Map<String, Object>>> doneList(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        return Result.success(apprInstanceService.getDoneList(userId, page, size));
    }

    // ==================== 请假审批 ====================

    @GetMapping("/leaves")
    public Result<Page<ApprInstance>> listLeaves(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<ApprInstance> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ApprInstance::getApplicantId, userId)
               .eq(ApprInstance::getFormId, 1L)
               .orderByDesc(ApprInstance::getCreateTime);
        Page<ApprInstance> result = apprInstanceService.page(new Page<>(page, size), wrapper);
        return Result.success(result);
    }

    @GetMapping("/leaves/{id}")
    public Result<Map<String, Object>> getLeaveDetail(@PathVariable Long id) {
        return Result.success(apprInstanceService.getTaskDetail(id, currentUserContext.getUserId()));
    }

    @PostMapping("/leaves")
    public Result<ApprInstance> submitLeave(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        BigDecimal duration = body.get("duration") != null
                ? new BigDecimal(body.get("duration").toString()) : BigDecimal.ZERO;
        ApprInstance instance = apprInstanceService.submitLeave(
                userId, (String) body.get("title"),
                (String) body.get("leaveType"),
                (String) body.get("startDate"),
                (String) body.get("endDate"),
                duration, (String) body.get("reason"));
        return Result.success(instance);
    }

    @DeleteMapping("/leaves/{id}")
    public Result<Void> cancelLeave(@PathVariable Long id) {
        Long userId = currentUserContext.getUserId();
        apprInstanceService.cancel(userId, id);
        return Result.success();
    }

    // ==================== 报销审批 ====================

    @GetMapping("/expenses")
    public Result<Page<ApprInstance>> listExpenses(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<ApprInstance> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ApprInstance::getApplicantId, userId)
               .eq(ApprInstance::getFormId, 2L)
               .orderByDesc(ApprInstance::getCreateTime);
        return Result.success(apprInstanceService.page(new Page<>(page, size), wrapper));
    }

    @GetMapping("/expenses/{id}")
    public Result<Map<String, Object>> getExpenseDetail(@PathVariable Long id) {
        return Result.success(apprInstanceService.getTaskDetail(id, currentUserContext.getUserId()));
    }

    @PostMapping("/expenses")
    public Result<ApprInstance> submitExpense(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        BigDecimal amount = body.get("amount") != null
                ? new BigDecimal(body.get("amount").toString()) : BigDecimal.ZERO;
        Integer receiptCount = body.get("receiptCount") != null
                ? Integer.valueOf(body.get("receiptCount").toString()) : 0;
        ApprInstance instance = apprInstanceService.submitExpense(
                userId, (String) body.get("title"),
                (String) body.get("expenseType"),
                amount, (String) body.get("reason"), receiptCount);
        return Result.success(instance);
    }

    @DeleteMapping("/expenses/{id}")
    public Result<Void> cancelExpense(@PathVariable Long id) {
        apprInstanceService.cancel(currentUserContext.getUserId(), id);
        return Result.success();
    }

    // ==================== 出差审批 ====================

    @GetMapping("/travels")
    public Result<Page<ApprInstance>> listTravels(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<ApprInstance> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ApprInstance::getApplicantId, userId)
               .eq(ApprInstance::getFormId, 3L)
               .orderByDesc(ApprInstance::getCreateTime);
        return Result.success(apprInstanceService.page(new Page<>(page, size), wrapper));
    }

    @GetMapping("/travels/{id}")
    public Result<Map<String, Object>> getTravelDetail(@PathVariable Long id) {
        return Result.success(apprInstanceService.getTaskDetail(id, currentUserContext.getUserId()));
    }

    @PostMapping("/travels")
    public Result<ApprInstance> submitTravel(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        Integer days = body.get("days") != null ? Integer.valueOf(body.get("days").toString()) : 1;
        ApprInstance instance = apprInstanceService.submitTravel(
                userId, (String) body.get("title"),
                (String) body.get("destination"),
                (String) body.get("startDate"),
                (String) body.get("endDate"),
                days, (String) body.get("purpose"));
        return Result.success(instance);
    }

    @DeleteMapping("/travels/{id}")
    public Result<Void> cancelTravel(@PathVariable Long id) {
        apprInstanceService.cancel(currentUserContext.getUserId(), id);
        return Result.success();
    }

    // ==================== 用章审批 ====================

    @GetMapping("/seals")
    public Result<Page<ApprInstance>> listSeals(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<ApprInstance> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ApprInstance::getApplicantId, userId)
               .eq(ApprInstance::getFormId, 4L)
               .orderByDesc(ApprInstance::getCreateTime);
        return Result.success(apprInstanceService.page(new Page<>(page, size), wrapper));
    }

    @GetMapping("/seals/{id}")
    public Result<Map<String, Object>> getSealDetail(@PathVariable Long id) {
        return Result.success(apprInstanceService.getTaskDetail(id, currentUserContext.getUserId()));
    }

    @PostMapping("/seals")
    public Result<ApprInstance> submitSeal(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        Integer copies = body.get("copies") != null ? Integer.valueOf(body.get("copies").toString()) : 1;
        ApprInstance instance = apprInstanceService.submitSeal(
                userId, (String) body.get("title"),
                (String) body.get("sealType"),
                (String) body.get("docName"),
                copies, (String) body.get("reason"));
        return Result.success(instance);
    }

    @DeleteMapping("/seals/{id}")
    public Result<Void> cancelSeal(@PathVariable Long id) {
        apprInstanceService.cancel(currentUserContext.getUserId(), id);
        return Result.success();
    }

    // ==================== 加班审批 ====================

    @GetMapping("/overtimes")
    public Result<Page<ApprInstance>> listOvertimes(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<ApprInstance> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ApprInstance::getApplicantId, userId)
               .eq(ApprInstance::getFormId, 5L)
               .orderByDesc(ApprInstance::getCreateTime);
        return Result.success(apprInstanceService.page(new Page<>(page, size), wrapper));
    }

    @GetMapping("/overtimes/{id}")
    public Result<Map<String, Object>> getOvertimeDetail(@PathVariable Long id) {
        return Result.success(apprInstanceService.getTaskDetail(id, currentUserContext.getUserId()));
    }

    @PostMapping("/overtimes")
    public Result<ApprInstance> submitOvertime(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        BigDecimal hours = body.get("hours") != null
                ? new BigDecimal(body.get("hours").toString()) : BigDecimal.ZERO;
        ApprInstance instance = apprInstanceService.submitOvertime(
                userId, (String) body.get("title"),
                (String) body.get("startTime"),
                (String) body.get("endTime"),
                hours, (String) body.get("reason"));
        return Result.success(instance);
    }

    @DeleteMapping("/overtimes/{id}")
    public Result<Void> cancelOvertime(@PathVariable Long id) {
        apprInstanceService.cancel(currentUserContext.getUserId(), id);
        return Result.success();
    }

    // ==================== 采购审批 ====================

    @GetMapping("/purchases")
    public Result<Page<ApprInstance>> listPurchases(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<ApprInstance> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ApprInstance::getApplicantId, userId)
               .eq(ApprInstance::getFormId, 6L)
               .orderByDesc(ApprInstance::getCreateTime);
        return Result.success(apprInstanceService.page(new Page<>(page, size), wrapper));
    }

    @GetMapping("/purchases/{id}")
    public Result<Map<String, Object>> getPurchaseDetail(@PathVariable Long id) {
        return Result.success(apprInstanceService.getTaskDetail(id, currentUserContext.getUserId()));
    }

    @PostMapping("/purchases")
    public Result<ApprInstance> submitPurchase(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        Integer quantity = body.get("quantity") != null ? Integer.valueOf(body.get("quantity").toString()) : 1;
        BigDecimal estimatedAmount = body.get("estimatedAmount") != null
                ? new BigDecimal(body.get("estimatedAmount").toString()) : BigDecimal.ZERO;
        ApprInstance instance = apprInstanceService.submitPurchase(
                userId, (String) body.get("title"),
                (String) body.get("itemName"),
                quantity, estimatedAmount, (String) body.get("reason"));
        return Result.success(instance);
    }

    @DeleteMapping("/purchases/{id}")
    public Result<Void> cancelPurchase(@PathVariable Long id) {
        apprInstanceService.cancel(currentUserContext.getUserId(), id);
        return Result.success();
    }
}
