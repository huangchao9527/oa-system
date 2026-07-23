package com.oa.meeting.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.meeting.entity.MtRoom;
import com.oa.meeting.mapper.MtRoomMapper;
import com.oa.meeting.service.MtRoomService;
import org.springframework.stereotype.Service;

@Service
public class MtRoomServiceImpl extends ServiceImpl<MtRoomMapper, MtRoom> implements MtRoomService {
}
