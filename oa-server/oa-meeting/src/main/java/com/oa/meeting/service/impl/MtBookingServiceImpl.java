package com.oa.meeting.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.meeting.entity.MtBooking;
import com.oa.meeting.mapper.MtBookingMapper;
import com.oa.meeting.service.MtBookingService;
import org.springframework.stereotype.Service;

@Service
public class MtBookingServiceImpl extends ServiceImpl<MtBookingMapper, MtBooking> implements MtBookingService {
}
