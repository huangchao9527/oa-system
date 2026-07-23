package com.oa.task.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.common.exception.BusinessException;
import com.oa.common.result.Result;
import com.oa.common.context.CurrentUserContext;
import com.oa.system.entity.SysUser;
import com.oa.system.mapper.SysUserMapper;
import com.oa.task.entity.TaskInfo;
import com.oa.task.service.TaskInfoService;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDateTime;
import java.util.*;

@RestController
@RequestMapping("/api/v1/tasks")
public class TaskController {
    private final TaskInfoService taskService;
    private final SysUserMapper sysUserMapper;
    private final CurrentUserContext currentUserContext;

    public TaskController(TaskInfoService taskService, SysUserMapper sysUserMapper,
                          CurrentUserContext currentUserContext) {
        this.taskService = taskService;
        this.sysUserMapper = sysUserMapper;
        this.currentUserContext = currentUserContext;
    }

    @GetMapping
    public Result<Page<Map<String, Object>>> list(
            @RequestParam(required = false) String type,
            @RequestParam(required = false) String status,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<TaskInfo> w = new LambdaQueryWrapper<>();
        if ("created".equals(type)) {
            w.eq(TaskInfo::getCreatorId, userId);
        } else if ("assigned".equals(type)) {
            w.eq(TaskInfo::getAssigneeId, userId);
        } else {
            w.and(q -> q.eq(TaskInfo::getCreatorId, userId).or().eq(TaskInfo::getAssigneeId, userId));
        }
        if (StringUtils.hasText(status)) w.eq(TaskInfo::getStatus, status);
        w.orderByDesc(TaskInfo::getCreateTime);
        Page<TaskInfo> taskPage = taskService.page(new Page<>(page, size), w);

        List<Map<String, Object>> records = new ArrayList<>();
        for (TaskInfo t : taskPage.getRecords()) {
            Map<String, Object> item = new LinkedHashMap<>();
            item.put("id", t.getId());
            item.put("title", t.getTitle());
            item.put("content", t.getContent());
            item.put("priority", t.getPriority());
            item.put("status", t.getStatus());
            item.put("deadline", t.getDeadline());
            item.put("createTime", t.getCreateTime());
            item.put("completedTime", t.getCompletedTime());
            SysUser creator = sysUserMapper.selectById(t.getCreatorId());
            item.put("creatorName", creator != null ? creator.getRealName() : "");
            SysUser assignee = t.getAssigneeId() != null ? sysUserMapper.selectById(t.getAssigneeId()) : null;
            item.put("assigneeName", assignee != null ? assignee.getRealName() : "");
            records.add(item);
        }
        Page<Map<String, Object>> result = new Page<>(page, size);
        result.setRecords(records);
        result.setTotal(taskPage.getTotal());
        return Result.success(result);
    }

    @PostMapping
    public Result<TaskInfo> create(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        TaskInfo task = new TaskInfo();
        task.setTitle((String) body.get("title"));
        task.setContent((String) body.get("content"));
        task.setCreatorId(userId);
        task.setAssigneeId(body.get("assigneeId") != null ? Long.valueOf(body.get("assigneeId").toString()) : null);
        task.setPriority((String) body.getOrDefault("priority", "MEDIUM"));
        task.setStatus("PENDING");
        if (body.get("deadline") != null) task.setDeadline(LocalDateTime.parse((String) body.get("deadline")));
        task.setCreateTime(LocalDateTime.now());
        task.setDeleted(0);
        taskService.save(task);
        return Result.success(task);
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody Map<String, Object> body) {
        TaskInfo task = taskService.getById(id);
        if (task == null) throw new BusinessException(404, "任务不存在");
        if (body.get("title") != null) task.setTitle((String) body.get("title"));
        if (body.get("content") != null) task.setContent((String) body.get("content"));
        if (body.get("assigneeId") != null) task.setAssigneeId(Long.valueOf(body.get("assigneeId").toString()));
        if (body.get("priority") != null) task.setPriority((String) body.get("priority"));
        if (body.get("deadline") != null) task.setDeadline(LocalDateTime.parse((String) body.get("deadline")));
        task.setUpdateTime(LocalDateTime.now());
        taskService.updateById(task);
        return Result.success();
    }

    @PutMapping("/{id}/status")
    public Result<Void> updateStatus(@PathVariable Long id, @RequestBody Map<String, String> body) {
        TaskInfo task = taskService.getById(id);
        if (task == null) throw new BusinessException(404, "任务不存在");
        String newStatus = body.get("status");
        task.setStatus(newStatus);
        if ("COMPLETED".equals(newStatus)) task.setCompletedTime(LocalDateTime.now());
        task.setUpdateTime(LocalDateTime.now());
        taskService.updateById(task);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        taskService.removeById(id);
        return Result.success();
    }
}
