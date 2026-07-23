package com.oa.attendance.controller;

import com.oa.attendance.service.AttStatisticsService;
import com.oa.common.result.Result;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/attendance-stats")
public class AttStatisticsController {

    private final AttStatisticsService statisticsService;

    public AttStatisticsController(AttStatisticsService statisticsService) {
        this.statisticsService = statisticsService;
    }

    @GetMapping("/daily")
    public Result<List<Map<String, Object>>> daily(
            @RequestParam String startDate,
            @RequestParam String endDate,
            @RequestParam(required = false) Long deptId) {
        return Result.success(statisticsService.dailyStats(startDate, endDate, deptId));
    }

    @GetMapping("/monthly")
    public Result<List<Map<String, Object>>> monthly(
            @RequestParam int year,
            @RequestParam int month,
            @RequestParam(required = false) Long deptId) {
        return Result.success(statisticsService.monthlyStats(year, month, deptId));
    }

    @GetMapping("/summary")
    public Result<Map<String, Object>> summary(
            @RequestParam String startDate,
            @RequestParam String endDate,
            @RequestParam(required = false) Long deptId) {
        return Result.success(statisticsService.summary(startDate, endDate, deptId));
    }
}
