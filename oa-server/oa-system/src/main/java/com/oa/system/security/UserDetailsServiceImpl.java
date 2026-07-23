package com.oa.system.security;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.oa.security.service.LoginUser;
import com.oa.system.entity.SysRole;
import com.oa.system.entity.SysUser;
import com.oa.system.entity.SysUserRole;
import com.oa.system.mapper.SysRoleMapper;
import com.oa.system.mapper.SysUserMapper;
import com.oa.system.mapper.SysUserRoleMapper;
import com.oa.system.service.SysMenuService;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class UserDetailsServiceImpl implements UserDetailsService {

    private final SysUserMapper sysUserMapper;
    private final SysUserRoleMapper userRoleMapper;
    private final SysRoleMapper roleMapper;
    private final SysMenuService sysMenuService;

    public UserDetailsServiceImpl(SysUserMapper sysUserMapper,
                                  SysUserRoleMapper userRoleMapper,
                                  SysRoleMapper roleMapper,
                                  SysMenuService sysMenuService) {
        this.sysUserMapper = sysUserMapper;
        this.userRoleMapper = userRoleMapper;
        this.roleMapper = roleMapper;
        this.sysMenuService = sysMenuService;
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        SysUser user = sysUserMapper.selectByUsername(username);
        if (user == null) {
            throw new UsernameNotFoundException("用户不存在: " + username);
        }

        // 真实角色查询: user → userRole → role → roleKey
        List<SysUserRole> userRoles = userRoleMapper.selectList(
                new LambdaQueryWrapper<SysUserRole>().eq(SysUserRole::getUserId, user.getId()));
        List<String> roles;
        if (userRoles.isEmpty()) {
            roles = Collections.emptyList();
        } else {
            List<Long> roleIds = userRoles.stream()
                    .map(SysUserRole::getRoleId)
                    .collect(Collectors.toList());
            List<SysRole> roleList = roleMapper.selectBatchIds(roleIds);
            roles = roleList.stream()
                    .map(SysRole::getRoleKey)
                    .collect(Collectors.toList());
        }

        // 真实权限查询
        List<String> permissions = sysMenuService.getUserPermissions(user.getId());

        return new LoginUser(
                user.getId(),
                user.getUsername(),
                user.getPassword(),
                user.getDeptId(),
                null,
                user.getEmployeeId(),
                user.getRealName(),
                user.getStatus() == 1,
                roles,
                permissions
        );
    }
}
