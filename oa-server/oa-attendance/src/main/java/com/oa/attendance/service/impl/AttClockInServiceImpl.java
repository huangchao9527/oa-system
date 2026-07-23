package com.oa.attendance.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.attendance.entity.AttClockIn;
import com.oa.attendance.mapper.AttClockInMapper;
import com.oa.attendance.service.AttClockInService;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Service
public class AttClockInServiceImpl extends ServiceImpl<AttClockInMapper, AttClockIn> implements AttClockInService {

    @Override
    public AttClockIn clockIn(Long userId, Long deptId) {
        LocalDate today = LocalDate.now();
        AttClockIn record = getTodayRecord(userId);
        if (record != null && record.getClockIn() != null) {
            throw new RuntimeException("今日已打卡，请勿重复操作");
        }
        if (record == null) {
            record = new AttClockIn();
            record.setUserId(userId);
            record.setDeptId(deptId);
            record.setClockDate(today);
        }
        record.setClockIn(LocalDateTime.now());
        record.setStatus("NORMAL");
        saveOrUpdate(record);
        return record;
    }

    @Override
    public AttClockIn clockOut(Long userId) {
        AttClockIn record = getTodayRecord(userId);
        if (record == null || record.getClockIn() == null) {
            throw new RuntimeException("请先完成上班打卡");
        }
        if (record.getClockOut() != null) {
            throw new RuntimeException("今日已下班打卡，请勿重复操作");
        }
        record.setClockOut(LocalDateTime.now());
        updateById(record);
        return record;
    }

    @Override
    public AttClockIn getTodayRecord(Long userId) {
        LambdaQueryWrapper<AttClockIn> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(AttClockIn::getUserId, userId)
               .eq(AttClockIn::getClockDate, LocalDate.now());
        return getOne(wrapper, false);
    }
}
