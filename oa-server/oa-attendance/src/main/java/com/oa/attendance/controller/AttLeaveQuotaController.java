package com.oa.attendance.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.attendance.entity.AttLeaveQuota;
import com.oa.attendance.service.AttLeaveQuotaService;
import com.oa.common.result.Result;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/leave-quotas")
public class AttLeaveQuotaController {

    private final AttLeaveQuotaService leaveQuotaService;

    public AttLeaveQuotaController(AttLeaveQuotaService leaveQuotaService) {
        this.leaveQuotaService = leaveQuotaService;
    }

    @GetMapping
    public Result<Page<AttLeaveQuota>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) Integer year) {
        LambdaQueryWrapper<AttLeaveQuota> wrapper = new LambdaQueryWrapper<>();
        if (year != null) {
            wrapper.eq(AttLeaveQuota::getYear, year);
        }
        wrapper.orderByDesc(AttLeaveQuota::getYear).orderByAsc(AttLeaveQuota::getUserId);
        return Result.success(leaveQuotaService.page(new Page<>(page, size), wrapper));
    }

    @GetMapping("/{id}")
    public Result<AttLeaveQuota> getById(@PathVariable Long id) {
        return Result.success(leaveQuotaService.getById(id));
    }

    @PostMapping
    public Result<Void> create(@RequestBody AttLeaveQuota quota) {
        leaveQuotaService.save(quota);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody AttLeaveQuota quota) {
        quota.setId(id);
        leaveQuotaService.updateById(quota);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        leaveQuotaService.removeById(id);
        return Result.success();
    }
}
