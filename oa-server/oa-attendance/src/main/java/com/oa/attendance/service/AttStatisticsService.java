package com.oa.attendance.service;

import java.util.List;
import java.util.Map;

public interface AttStatisticsService {
    List<Map<String, Object>> dailyStats(String startDate, String endDate, Long deptId);
    List<Map<String, Object>> monthlyStats(int year, int month, Long deptId);
    Map<String, Object> summary(String startDate, String endDate, Long deptId);
}
