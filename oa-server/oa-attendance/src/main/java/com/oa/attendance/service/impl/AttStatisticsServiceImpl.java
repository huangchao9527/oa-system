package com.oa.attendance.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.oa.attendance.entity.AttClockIn;
import com.oa.attendance.mapper.AttClockInMapper;
import com.oa.attendance.service.AttStatisticsService;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.*;

@Service
public class AttStatisticsServiceImpl implements AttStatisticsService {

    private final AttClockInMapper clockInMapper;

    public AttStatisticsServiceImpl(AttClockInMapper clockInMapper) {
        this.clockInMapper = clockInMapper;
    }

    @Override
    public List<Map<String, Object>> dailyStats(String startDate, String endDate, Long deptId) {
        LocalDate start = LocalDate.parse(startDate);
        LocalDate end = LocalDate.parse(endDate);
        List<AttClockIn> records = queryRecords(start, end, deptId);

        Map<LocalDate, Map<String, Long>> grouped = new TreeMap<>();
        for (AttClockIn r : records) {
            LocalDate d = r.getClockDate();
            String status = r.getStatus() != null ? r.getStatus() : "MISS";
            grouped.computeIfAbsent(d, k -> new LinkedHashMap<>())
                   .merge(status, 1L, Long::sum);
        }

        List<Map<String, Object>> result = new ArrayList<>();
        for (Map.Entry<LocalDate, Map<String, Long>> entry : grouped.entrySet()) {
            Map<String, Object> row = new LinkedHashMap<>();
            row.put("date", entry.getKey().toString());
            row.put("normal", entry.getValue().getOrDefault("NORMAL", 0L));
            row.put("late", entry.getValue().getOrDefault("LATE", 0L));
            row.put("early", entry.getValue().getOrDefault("EARLY", 0L));
            row.put("miss", entry.getValue().getOrDefault("MISS", 0L));
            row.put("total", entry.getValue().values().stream().mapToLong(Long::longValue).sum());
            result.add(row);
        }
        return result;
    }

    @Override
    public List<Map<String, Object>> monthlyStats(int year, int month, Long deptId) {
        LocalDate start = LocalDate.of(year, month, 1);
        LocalDate end = start.plusMonths(1).minusDays(1);
        List<AttClockIn> records = queryRecords(start, end, deptId);

        Map<Long, Map<String, Long>> grouped = new LinkedHashMap<>();
        for (AttClockIn r : records) {
            String status = r.getStatus() != null ? r.getStatus() : "MISS";
            grouped.computeIfAbsent(r.getUserId(), k -> new LinkedHashMap<>())
                   .merge(status, 1L, Long::sum);
        }

        List<Map<String, Object>> result = new ArrayList<>();
        for (Map.Entry<Long, Map<String, Long>> entry : grouped.entrySet()) {
            Map<String, Object> row = new LinkedHashMap<>();
            row.put("userId", entry.getKey());
            row.put("normal", entry.getValue().getOrDefault("NORMAL", 0L));
            row.put("late", entry.getValue().getOrDefault("LATE", 0L));
            row.put("early", entry.getValue().getOrDefault("EARLY", 0L));
            row.put("miss", entry.getValue().getOrDefault("MISS", 0L));
            row.put("total", entry.getValue().values().stream().mapToLong(Long::longValue).sum());
            result.add(row);
        }
        return result;
    }

    @Override
    public Map<String, Object> summary(String startDate, String endDate, Long deptId) {
        LocalDate start = LocalDate.parse(startDate);
        LocalDate end = LocalDate.parse(endDate);
        List<AttClockIn> records = queryRecords(start, end, deptId);

        long normal = 0, late = 0, early = 0, miss = 0;
        for (AttClockIn r : records) {
            String s = r.getStatus() != null ? r.getStatus() : "MISS";
            switch (s) {
                case "NORMAL": normal++; break;
                case "LATE":   late++;   break;
                case "EARLY":  early++;  break;
                case "MISS":   miss++;   break;
            }
        }

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("normal", normal);
        result.put("late", late);
        result.put("early", early);
        result.put("miss", miss);
        result.put("total", records.size());
        result.put("startDate", startDate);
        result.put("endDate", endDate);
        return result;
    }

    private List<AttClockIn> queryRecords(LocalDate start, LocalDate end, Long deptId) {
        LambdaQueryWrapper<AttClockIn> wrapper = new LambdaQueryWrapper<>();
        wrapper.ge(AttClockIn::getClockDate, start)
               .le(AttClockIn::getClockDate, end);
        if (deptId != null) {
            wrapper.eq(AttClockIn::getDeptId, deptId);
        }
        wrapper.orderByAsc(AttClockIn::getClockDate);
        return clockInMapper.selectList(wrapper);
    }
}
