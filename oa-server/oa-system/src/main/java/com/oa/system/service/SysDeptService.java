package com.oa.system.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.oa.system.entity.SysDept;

import java.util.List;

public interface SysDeptService extends IService<SysDept> {

    List<SysDept> getDeptTree();
}
