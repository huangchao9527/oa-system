package com.oa.system.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.oa.system.dto.AuthDTO;
import com.oa.system.entity.SysUser;

import java.util.Map;

public interface SysUserService extends IService<SysUser> {

    Map<String, Object> login(AuthDTO authDTO);

    SysUser getByUsername(String username);
}
