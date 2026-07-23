package com.oa.attendance.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.attendance.entity.AttSchedule;
import com.oa.attendance.service.AttScheduleService;
import com.oa.common.result.Result;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/schedules")
public class AttScheduleController {

    private final AttScheduleService scheduleService;

    public AttScheduleController(AttScheduleService scheduleService) {
        this.scheduleService = scheduleService;
    }

    @GetMapping
    public Result<Page<AttSchedule>> list(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size,
            @RequestParam(required = false) String keyword) {
        LambdaQueryWrapper<AttSchedule> wrapper = new LambdaQueryWrapper<>();
        if (StringUtils.hasText(keyword)) {
            wrapper.like(AttSchedule::getName, keyword);
        }
        wrapper.orderByDesc(AttSchedule::getCreateTime);
        return Result.success(scheduleService.page(new Page<>(page, size), wrapper));
    }

    @GetMapping("/list/all")
    public Result<List<AttSchedule>> listAll() {
        LambdaQueryWrapper<AttSchedule> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(AttSchedule::getStatus, 1).orderByAsc(AttSchedule::getStartTime);
        return Result.success(scheduleService.list(wrapper));
    }

    @GetMapping("/{id}")
    public Result<AttSchedule> getById(@PathVariable Long id) {
        return Result.success(scheduleService.getById(id));
    }

    @PostMapping
    public Result<Void> create(@RequestBody AttSchedule schedule) {
        scheduleService.save(schedule);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody AttSchedule schedule) {
        schedule.setId(id);
        scheduleService.updateById(schedule);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        scheduleService.removeById(id);
        return Result.success();
    }
}
