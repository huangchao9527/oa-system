package com.oa.system.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.system.entity.SysMenu;
import com.oa.system.entity.SysRoleMenu;
import com.oa.system.entity.SysUserRole;
import com.oa.system.mapper.SysMenuMapper;
import com.oa.system.mapper.SysRoleMenuMapper;
import com.oa.system.mapper.SysUserRoleMapper;
import com.oa.system.service.SysMenuService;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class SysMenuServiceImpl extends ServiceImpl<SysMenuMapper, SysMenu> implements SysMenuService {

    private final SysUserRoleMapper userRoleMapper;
    private final SysRoleMenuMapper roleMenuMapper;

    public SysMenuServiceImpl(SysUserRoleMapper userRoleMapper, SysRoleMenuMapper roleMenuMapper) {
        this.userRoleMapper = userRoleMapper;
        this.roleMenuMapper = roleMenuMapper;
    }

    @Override
    public List<SysMenu> getMenuTree() {
        List<SysMenu> all = list(new LambdaQueryWrapper<SysMenu>()
                .eq(SysMenu::getStatus, 1)
                .orderByAsc(SysMenu::getSort));
        return buildTree(all, 0L);
    }

    @Override
    public List<SysMenu> getUserMenus(Long userId) {
        Set<Long> menuIds = getUserMenuIds(userId);
        if (menuIds.isEmpty()) return Collections.emptyList();

        List<SysMenu> allMenus = list(new LambdaQueryWrapper<SysMenu>()
                .eq(SysMenu::getStatus, 1)
                .orderByAsc(SysMenu::getSort));

        Map<Long, SysMenu> menuMap = allMenus.stream()
                .collect(Collectors.toMap(SysMenu::getId, m -> m));

        // 包含祖先菜单，确保目录节点也出现在树中
        Set<Long> finalIds = new HashSet<>();
        for (Long menuId : menuIds) {
            Long current = menuId;
            while (current != null && current != 0 && finalIds.add(current)) {
                SysMenu m = menuMap.get(current);
                current = m != null ? m.getParentId() : null;
            }
        }

        List<SysMenu> userMenus = allMenus.stream()
                .filter(m -> finalIds.contains(m.getId()))
                .filter(m -> "M".equals(m.getMenuType()) || "C".equals(m.getMenuType()))
                .filter(m -> m.getVisible() == 1)
                .collect(Collectors.toList());

        return buildTree(userMenus, 0L);
    }

    @Override
    public List<String> getUserPermissions(Long userId) {
        Set<Long> menuIds = getUserMenuIds(userId);
        if (menuIds.isEmpty()) return Collections.emptyList();

        List<SysMenu> menus = list(new LambdaQueryWrapper<SysMenu>()
                .in(SysMenu::getId, menuIds)
                .eq(SysMenu::getStatus, 1)
                .isNotNull(SysMenu::getPerms)
                .ne(SysMenu::getPerms, ""));

        return menus.stream()
                .map(SysMenu::getPerms)
                .distinct()
                .collect(Collectors.toList());
    }

    private Set<Long> getUserMenuIds(Long userId) {
        List<SysUserRole> userRoles = userRoleMapper.selectList(
                new LambdaQueryWrapper<SysUserRole>().eq(SysUserRole::getUserId, userId));
        if (userRoles.isEmpty()) return Collections.emptySet();

        List<Long> roleIds = userRoles.stream()
                .map(SysUserRole::getRoleId)
                .collect(Collectors.toList());

        List<SysRoleMenu> roleMenus = roleMenuMapper.selectList(
                new LambdaQueryWrapper<SysRoleMenu>().in(SysRoleMenu::getRoleId, roleIds));
        if (roleMenus.isEmpty()) return Collections.emptySet();

        return roleMenus.stream()
                .map(SysRoleMenu::getMenuId)
                .collect(Collectors.toSet());
    }

    private List<SysMenu> buildTree(List<SysMenu> all, Long parentId) {
        List<SysMenu> tree = new ArrayList<>();
        for (SysMenu menu : all) {
            if (menu.getParentId().equals(parentId)) {
                menu.setChildren(buildTree(all, menu.getId()));
                tree.add(menu);
            }
        }
        return tree.stream()
                .sorted(Comparator.comparing(SysMenu::getSort))
                .collect(Collectors.toList());
    }
}
