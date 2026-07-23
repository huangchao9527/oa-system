package com.oa.attendance.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.attendance.entity.AttClockIn;
import com.oa.attendance.service.AttClockInService;
import com.oa.common.result.Result;
import com.oa.common.context.CurrentUserContext;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/clock-records")
public class AttClockInController {

    private final AttClockInService clockInService;
    private final CurrentUserContext currentUserContext;

    public AttClockInController(AttClockInService clockInService,
                                CurrentUserContext currentUserContext) {
        this.clockInService = clockInService;
        this.currentUserContext = currentUserContext;
    }

    @GetMapping
    public Result<Page<AttClockIn>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) Long userId) {
        Long uid = userId != null ? userId : currentUserContext.getUserId();
        LambdaQueryWrapper<AttClockIn> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(AttClockIn::getUserId, uid)
               .orderByDesc(AttClockIn::getClockDate);
        return Result.success(clockInService.page(new Page<>(page, size), wrapper));
    }

    @PostMapping("/clock-in")
    public Result<AttClockIn> clockIn() {
        AttClockIn record = clockInService.clockIn(currentUserContext.getUserId(), currentUserContext.getDeptId());
        return Result.success("打卡成功", record);
    }

    @PostMapping("/clock-out")
    public Result<AttClockIn> clockOut() {
        AttClockIn record = clockInService.clockOut(currentUserContext.getUserId());
        return Result.success("打卡成功", record);
    }

    @GetMapping("/today")
    public Result<Map<String, Object>> today() {
        AttClockIn record = clockInService.getTodayRecord(currentUserContext.getUserId());
        Map<String, Object> result = new HashMap<>();
        result.put("record", record);
        result.put("canClockIn", record == null || record.getClockIn() == null);
        result.put("canClockOut", record != null && record.getClockIn() != null && record.getClockOut() == null);
        return Result.success(result);
    }
}
