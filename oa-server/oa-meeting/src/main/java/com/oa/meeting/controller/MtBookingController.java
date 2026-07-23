package com.oa.meeting.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.oa.common.exception.BusinessException;
import com.oa.common.result.Result;
import com.oa.meeting.entity.MtBooking;
import com.oa.meeting.service.MtBookingService;
import com.oa.meeting.service.MtRoomService;
import com.oa.common.context.CurrentUserContext;
import com.oa.system.mapper.SysUserMapper;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDateTime;
import java.util.*;

@RestController
@RequestMapping("/api/v1/meeting-bookings")
public class MtBookingController {
    private final MtBookingService bookingService;
    private final MtRoomService roomService;
    private final SysUserMapper sysUserMapper;
    private final CurrentUserContext currentUserContext;

    public MtBookingController(MtBookingService bookingService, MtRoomService roomService,
                               SysUserMapper sysUserMapper, CurrentUserContext currentUserContext) {
        this.bookingService = bookingService;
        this.roomService = roomService;
        this.sysUserMapper = sysUserMapper;
        this.currentUserContext = currentUserContext;
    }

    @GetMapping
    public Result<Page<MtBooking>> list(
            @RequestParam(required = false) Long roomId,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "10") int size) {
        LambdaQueryWrapper<MtBooking> w = new LambdaQueryWrapper<>();
        if (roomId != null) w.eq(MtBooking::getRoomId, roomId);
        w.orderByDesc(MtBooking::getStartTime);
        return Result.success(bookingService.page(new Page<>(page, size), w));
    }

    @PostMapping
    public Result<MtBooking> create(@RequestBody Map<String, Object> body) {
        Long userId = currentUserContext.getUserId();
        Long roomId = Long.valueOf(body.get("roomId").toString());
        LocalDateTime startTime = LocalDateTime.parse((String) body.get("startTime"));
        LocalDateTime endTime = LocalDateTime.parse((String) body.get("endTime"));

        // Check for conflicts
        LambdaQueryWrapper<MtBooking> cw = new LambdaQueryWrapper<>();
        cw.eq(MtBooking::getRoomId, roomId)
          .eq(MtBooking::getStatus, "BOOKED")
          .lt(MtBooking::getStartTime, endTime)
          .gt(MtBooking::getEndTime, startTime);
        if (bookingService.count(cw) > 0) {
            throw new BusinessException(400, "该时段会议室已被预约");
        }

        MtBooking booking = new MtBooking();
        booking.setRoomId(roomId);
        booking.setTitle((String) body.get("title"));
        booking.setBookerId(userId);
        booking.setStartTime(startTime);
        booking.setEndTime(endTime);
        booking.setStatus("BOOKED");
        booking.setCreateTime(LocalDateTime.now());
        bookingService.save(booking);
        return Result.success(booking);
    }

    @DeleteMapping("/{id}")
    public Result<Void> cancel(@PathVariable Long id) {
        MtBooking booking = bookingService.getById(id);
        if (booking == null) throw new BusinessException(404, "预约不存在");
        booking.setStatus("CANCELLED");
        bookingService.updateById(booking);
        return Result.success();
    }
}
