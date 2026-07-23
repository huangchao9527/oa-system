package com.oa.attendance.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.attendance.entity.AttLeaveQuota;
import com.oa.attendance.mapper.AttLeaveQuotaMapper;
import com.oa.attendance.service.AttLeaveQuotaService;
import org.springframework.stereotype.Service;

@Service
public class AttLeaveQuotaServiceImpl extends ServiceImpl<AttLeaveQuotaMapper, AttLeaveQuota> implements AttLeaveQuotaService {
}
