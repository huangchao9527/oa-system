package com.oa.system.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.oa.system.entity.SysMenu;

import java.util.List;

public interface SysMenuService extends IService<SysMenu> {

    List<SysMenu> getMenuTree();

    List<SysMenu> getUserMenus(Long userId);

    List<String> getUserPermissions(Long userId);
}
