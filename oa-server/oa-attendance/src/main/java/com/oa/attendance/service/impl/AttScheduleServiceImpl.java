package com.oa.attendance.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.attendance.entity.AttSchedule;
import com.oa.attendance.mapper.AttScheduleMapper;
import com.oa.attendance.service.AttScheduleService;
import org.springframework.stereotype.Service;

@Service
public class AttScheduleServiceImpl extends ServiceImpl<AttScheduleMapper, AttSchedule> implements AttScheduleService {
}
