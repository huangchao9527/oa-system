package com.oa.notification.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.common.exception.BusinessException;
import com.oa.common.result.Result;
import com.oa.notification.entity.Announcement;
import com.oa.notification.entity.Notification;
import com.oa.notification.service.AnnouncementService;
import com.oa.notification.service.NotificationService;
import com.oa.common.context.CurrentUserContext;
import com.oa.system.mapper.SysUserMapper;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDateTime;
import java.util.*;

@RestController
@RequestMapping("/api/v1")
public class AnnouncementController {
    private final AnnouncementService announcementService;
    private final NotificationService notificationService;
    private final SysUserMapper sysUserMapper;
    private final CurrentUserContext currentUserContext;

    public AnnouncementController(AnnouncementService announcementService, NotificationService notificationService,
                                  SysUserMapper sysUserMapper, CurrentUserContext currentUserContext) {
        this.announcementService = announcementService;
        this.notificationService = notificationService;
        this.sysUserMapper = sysUserMapper;
        this.currentUserContext = currentUserContext;
    }

    // ===== 公告管理 =====
    @GetMapping("/announcements")
    public Result<Page<Announcement>> listAnnouncements(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        LambdaQueryWrapper<Announcement> w = new LambdaQueryWrapper<>();
        w.orderByDesc(Announcement::getIsTop).orderByDesc(Announcement::getCreateTime);
        return Result.success(announcementService.page(new Page<>(page, size), w));
    }

    @GetMapping("/announcements/{id}")
    public Result<Announcement> getAnnouncement(@PathVariable Long id) {
        Announcement a = announcementService.getById(id);
        if (a == null) throw new BusinessException(404, "公告不存在");
        return Result.success(a);
    }

    @PostMapping("/announcements")
    public Result<Announcement> createAnnouncement(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        Announcement a = new Announcement();
        a.setTitle((String) body.get("title"));
        a.setContent((String) body.get("content"));
        a.setPublisher(userId);
        a.setScopeType((String) body.getOrDefault("scopeType", "ALL"));
        a.setScopeValue((String) body.get("scopeValue"));
        a.setIsTop(body.get("isTop") != null ? Integer.valueOf(body.get("isTop").toString()) : 0);
        a.setPublishTime(body.get("publishTime") != null ? LocalDateTime.parse((String) body.get("publishTime")) : LocalDateTime.now());
        a.setCreateTime(LocalDateTime.now());
        a.setDeleted(0);
        announcementService.save(a);
        return Result.success(a);
    }

    @PutMapping("/announcements/{id}")
    public Result<Void> updateAnnouncement(@PathVariable Long id, @RequestBody Map<String, Object> body) {
        Announcement a = announcementService.getById(id);
        if (a == null) throw new BusinessException(404, "公告不存在");
        if (body.get("title") != null) a.setTitle((String) body.get("title"));
        if (body.get("content") != null) a.setContent((String) body.get("content"));
        if (body.get("scopeType") != null) a.setScopeType((String) body.get("scopeType"));
        if (body.get("isTop") != null) a.setIsTop(Integer.valueOf(body.get("isTop").toString()));
        announcementService.updateById(a);
        return Result.success();
    }

    @DeleteMapping("/announcements/{id}")
    public Result<Void> deleteAnnouncement(@PathVariable Long id) {
        announcementService.removeById(id);
        return Result.success();
    }

    // ===== 通知消息 =====
    @GetMapping("/notifications")
    public Result<Page<Notification>> listNotifications(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<Notification> w = new LambdaQueryWrapper<>();
        w.eq(Notification::getUserId, userId).orderByDesc(Notification::getCreateTime);
        return Result.success(notificationService.page(new Page<>(page, size), w));
    }

    @GetMapping("/notifications/unread-count")
    public Result<Long> unreadCount() {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<Notification> w = new LambdaQueryWrapper<>();
        w.eq(Notification::getUserId, userId).eq(Notification::getIsRead, 0);
        return Result.success(notificationService.count(w));
    }

    @PutMapping("/notifications/{id}/read")
    public Result<Void> markRead(@PathVariable Long id) {
        Notification n = notificationService.getById(id);
        if (n != null) {
            n.setIsRead(1);
            notificationService.updateById(n);
        }
        return Result.success();
    }

    @PutMapping("/notifications/read-all")
    public Result<Void> markAllRead() {
        Long userId = currentUserContext.getUserId();
        LambdaQueryWrapper<Notification> w = new LambdaQueryWrapper<>();
        w.eq(Notification::getUserId, userId).eq(Notification::getIsRead, 0);
        List<Notification> unread = notificationService.list(w);
        for (Notification n : unread) {
            n.setIsRead(1);
        }
        notificationService.updateBatchById(unread);
        return Result.success();
    }
}
