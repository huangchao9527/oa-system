package com.oa.approval.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.approval.entity.ApprNodeRecord;
import com.oa.approval.mapper.ApprNodeRecordMapper;
import com.oa.approval.service.ApprNodeRecordService;
import org.springframework.stereotype.Service;

@Service
public class ApprNodeRecordServiceImpl extends ServiceImpl<ApprNodeRecordMapper, ApprNodeRecord> implements ApprNodeRecordService {
}
