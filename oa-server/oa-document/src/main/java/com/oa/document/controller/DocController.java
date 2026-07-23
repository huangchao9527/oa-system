package com.oa.document.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.common.exception.BusinessException;
import com.oa.common.result.Result;
import com.oa.document.entity.DocDirectory;
import com.oa.document.entity.DocFile;
import com.oa.document.service.DocDirectoryService;
import com.oa.document.service.DocFileService;
import com.oa.common.context.CurrentUserContext;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/v1")
public class DocController {

    private final DocDirectoryService dirService;
    private final DocFileService fileService;
    private final CurrentUserContext currentUserContext;

    public DocController(DocDirectoryService dirService, DocFileService fileService,
                         CurrentUserContext currentUserContext) {
        this.dirService = dirService;
        this.fileService = fileService;
        this.currentUserContext = currentUserContext;
    }

    // ===== 目录管理 =====
    @GetMapping("/doc-directories")
    public Result<List<DocDirectory>> listDirs(@RequestParam(required = false) Long parentId) {
        LambdaQueryWrapper<DocDirectory> w = new LambdaQueryWrapper<>();
        if (parentId != null) w.eq(DocDirectory::getParentId, parentId);
        w.orderByAsc(DocDirectory::getName);
        return Result.success(dirService.list(w));
    }

    @PostMapping("/doc-directories")
    public Result<DocDirectory> createDir(@RequestBody Map<String, Object> body) {
        DocDirectory dir = new DocDirectory();
        dir.setName((String) body.get("name"));
        dir.setParentId(body.get("parentId") != null ? Long.valueOf(body.get("parentId").toString()) : 0L);
        dir.setType((String) body.getOrDefault("type", "SHARED"));
        dir.setDeptId(body.get("deptId") != null ? Long.valueOf(body.get("deptId").toString()) : null);
        dir.setCreateBy(currentUserContext.getUserId());
        dir.setCreateTime(LocalDateTime.now());
        dir.setDeleted(0);
        dirService.save(dir);
        return Result.success(dir);
    }

    @PutMapping("/doc-directories/{id}")
    public Result<Void> updateDir(@PathVariable Long id, @RequestBody Map<String, Object> body) {
        DocDirectory dir = dirService.getById(id);
        if (dir == null) throw new BusinessException(404, "目录不存在");
        if (body.get("name") != null) dir.setName((String) body.get("name"));
        if (body.get("type") != null) dir.setType((String) body.get("type"));
        dirService.updateById(dir);
        return Result.success();
    }

    @DeleteMapping("/doc-directories/{id}")
    public Result<Void> deleteDir(@PathVariable Long id) {
        dirService.removeById(id);
        return Result.success();
    }

    // ===== 文件管理 =====
    @GetMapping("/doc-files")
    public Result<Page<DocFile>> listFiles(
            @RequestParam(required = false) Long dirId,
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        LambdaQueryWrapper<DocFile> w = new LambdaQueryWrapper<>();
        if (dirId != null) w.eq(DocFile::getDirId, dirId);
        if (StringUtils.hasText(keyword)) w.like(DocFile::getFileName, keyword);
        w.orderByDesc(DocFile::getCreateTime);
        return Result.success(fileService.page(new Page<>(page, size), w));
    }

    @DeleteMapping("/doc-files/{id}")
    public Result<Void> deleteFile(@PathVariable Long id) {
        fileService.removeById(id);
        return Result.success();
    }
}
