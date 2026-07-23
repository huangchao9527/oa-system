package com.oa.approval.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.approval.entity.ApprForm;
import com.oa.approval.mapper.ApprFormMapper;
import com.oa.approval.service.ApprFormService;
import org.springframework.stereotype.Service;

@Service
public class ApprFormServiceImpl extends ServiceImpl<ApprFormMapper, ApprForm> implements ApprFormService {
}
