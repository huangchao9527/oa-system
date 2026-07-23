package com.oa.attendance.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.oa.attendance.entity.AttClockIn;

public interface AttClockInService extends IService<AttClockIn> {
    AttClockIn clockIn(Long userId, Long deptId);
    AttClockIn clockOut(Long userId);
    AttClockIn getTodayRecord(Long userId);
}
