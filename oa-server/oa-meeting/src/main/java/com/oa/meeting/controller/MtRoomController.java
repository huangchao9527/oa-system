package com.oa.meeting.controller;

import com.oa.common.result.Result;
import com.oa.meeting.entity.MtRoom;
import com.oa.meeting.service.MtRoomService;
import org.springframework.web.bind.annotation.*;
import java.time.LocalDateTime;
import java.util.List;

@RestController
@RequestMapping("/api/v1/meeting-rooms")
public class MtRoomController {
    private final MtRoomService roomService;

    public MtRoomController(MtRoomService roomService) {
        this.roomService = roomService;
    }

    @GetMapping
    public Result<List<MtRoom>> list() {
        return Result.success(roomService.list());
    }

    @PostMapping
    public Result<MtRoom> create(@RequestBody MtRoom room) {
        room.setCreateTime(LocalDateTime.now());
        if (room.getStatus() == null) room.setStatus(1);
        roomService.save(room);
        return Result.success(room);
    }

    @PutMapping("/{id}")
    public Result<Void> update(@PathVariable Long id, @RequestBody MtRoom room) {
        room.setId(id);
        roomService.updateById(room);
        return Result.success();
    }

    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) {
        roomService.removeById(id);
        return Result.success();
    }
}
