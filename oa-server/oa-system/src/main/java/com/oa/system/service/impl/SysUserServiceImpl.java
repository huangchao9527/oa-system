package com.oa.system.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.oa.common.exception.BusinessException;
import com.oa.common.result.ResultCode;
import com.oa.security.utils.JwtUtils;
import com.oa.system.dto.AuthDTO;
import com.oa.system.entity.SysRole;
import com.oa.system.entity.SysUser;
import com.oa.system.entity.SysUserRole;
import com.oa.system.mapper.SysRoleMapper;
import com.oa.system.mapper.SysUserMapper;
import com.oa.system.mapper.SysUserRoleMapper;
import com.oa.system.service.SysMenuService;
import com.oa.system.service.SysUserService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class SysUserServiceImpl extends ServiceImpl<SysUserMapper, SysUser> implements SysUserService {

    private final PasswordEncoder passwordEncoder;
    private final JwtUtils jwtUtils;
    private final SysMenuService sysMenuService;
    private final SysUserRoleMapper userRoleMapper;
    private final SysRoleMapper roleMapper;

    public SysUserServiceImpl(PasswordEncoder passwordEncoder, JwtUtils jwtUtils,
                              SysMenuService sysMenuService,
                              SysUserRoleMapper userRoleMapper,
                              SysRoleMapper roleMapper) {
        this.passwordEncoder = passwordEncoder;
        this.jwtUtils = jwtUtils;
        this.sysMenuService = sysMenuService;
        this.userRoleMapper = userRoleMapper;
        this.roleMapper = roleMapper;
    }

    @Override
    public Map<String, Object> login(AuthDTO authDTO) {
        SysUser user = baseMapper.selectByEmployeeId(authDTO.getUsername());
        if (user == null) {
            throw new BusinessException(ResultCode.USER_NOT_FOUND);
        }
        if (user.getStatus() == 0) {
            throw new BusinessException(ResultCode.USER_DISABLED);
        }
        if (!passwordEncoder.matches(authDTO.getPassword(), user.getPassword())) {
            throw new BusinessException(ResultCode.PASSWORD_ERROR);
        }

        // 查询角色 key 列表，写入 JWT claims
        List<SysUserRole> userRoles = userRoleMapper.selectList(
                new LambdaQueryWrapper<SysUserRole>().eq(SysUserRole::getUserId, user.getId()));
        List<String> roleKeys;
        if (userRoles.isEmpty()) {
            roleKeys = java.util.Collections.emptyList();
        } else {
            List<Long> roleIds = userRoles.stream()
                    .map(SysUserRole::getRoleId)
                    .collect(Collectors.toList());
            List<SysRole> roleList = roleMapper.selectBatchIds(roleIds);
            roleKeys = roleList.stream()
                    .map(SysRole::getRoleKey)
                    .collect(Collectors.toList());
        }
        List<String> permissions = sysMenuService.getUserPermissions(user.getId());

        Map<String, Object> claims = new HashMap<>();
        claims.put("userId", user.getId());
        claims.put("deptId", user.getDeptId());
        claims.put("employeeId", user.getEmployeeId());
        claims.put("roles", roleKeys);
        claims.put("permissions", permissions);

        String token = jwtUtils.generateToken(user.getUsername(), claims);

        Map<String, Object> result = new HashMap<>();
        result.put("accessToken", token);
        result.put("userId", user.getId());
        result.put("employeeId", user.getEmployeeId());
        result.put("username", user.getUsername());
        result.put("realName", user.getRealName());
        result.put("roles", roleKeys);
        result.put("permissions", permissions);
        result.put("menus", sysMenuService.getUserMenus(user.getId()));
        return result;
    }

    @Override
    public SysUser getByUsername(String username) {
        return baseMapper.selectByUsername(username);
    }
}
