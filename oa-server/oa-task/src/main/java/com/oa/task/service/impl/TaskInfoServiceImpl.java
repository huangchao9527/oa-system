package com.oa.task.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.task.entity.TaskInfo;
import com.oa.task.mapper.TaskInfoMapper;
import com.oa.task.service.TaskInfoService;
import org.springframework.stereotype.Service;

@Service
public class TaskInfoServiceImpl extends ServiceImpl<TaskInfoMapper, TaskInfo> implements TaskInfoService {
}
