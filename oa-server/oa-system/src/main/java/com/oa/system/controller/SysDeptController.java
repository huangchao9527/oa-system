package com.oa.system.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.oa.common.result.Result;
import com.oa.common.result.ResultCode;
import com.oa.system.entity.SysDept;
import com.oa.system.service.SysDeptService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/depts")
public class SysDeptController {

    private final SysDeptService sysDeptService;

    public SysDeptController(SysDeptService sysDeptService) {
        this.sysDeptService = sysDeptService;
    }

    @GetMapping("/tree")
    public Result<List<SysDept>> tree() {
        return Result.success(sysDeptService.getDeptTree());
    }

    @GetMapping
    public Result<List<SysDept>> list() {
        return Result.success(sysDeptService.list());
    }

    @GetMapping("/{id}")
    public Result<SysDept> getById(@PathVariable Long id) {
        return Result.success(sysDeptService.getById(id));
    }

    @PostMapping
    public Result<Void> create(@RequestBody SysDept dept) {
        sysDeptService.save(dept);
        return Result.success();
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody SysDept dept) {
        dept.setId(id);
        sysDeptService.updateById(dept);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        long childCount = sysDeptService.count(
                new LambdaQueryWrapper<SysDept>().eq(SysDept::getParentId, id));
        if (childCount > 0) {
            return Result.error(ResultCode.DEPT_HAS_CHILDREN.getCode(), ResultCode.DEPT_HAS_CHILDREN.getMessage());
        }
        sysDeptService.removeById(id);
        return Result.success();
    }
}
