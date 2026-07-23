package com.oa.task.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.oa.task.entity.TaskInfo;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface TaskInfoMapper extends BaseMapper<TaskInfo> {
}
