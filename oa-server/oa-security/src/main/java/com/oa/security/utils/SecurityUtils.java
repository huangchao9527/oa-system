package com.oa.security.utils;

import com.oa.security.service.LoginUser;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;

import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

/**
 * SecurityContext 工具类 — 统一获取当前登录用户信息
 */
public class SecurityUtils {

    /**
     * 获取当前登录用户 (LoginUser)；未登录返回 null
     */
    public static LoginUser getLoginUser() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth != null && auth.getPrincipal() instanceof LoginUser) {
            return (LoginUser) auth.getPrincipal();
        }
        return null;
    }

    /**
     * 获取当前用户 ID；未登录返回 null
     */
    public static Long getUserId() {
        LoginUser user = getLoginUser();
        return user != null ? user.getUserId() : null;
    }

    /**
     * 获取当前用户工号；未登录返回 null
     */
    public static String getEmployeeId() {
        LoginUser user = getLoginUser();
        return user != null ? user.getEmployeeId() : null;
    }

    /**
     * 获取当前用户部门 ID；未登录返回 null
     */
    public static Long getDeptId() {
        LoginUser user = getLoginUser();
        return user != null ? user.getDeptId() : null;
    }

    /**
     * 获取当前用户角色列表；未登录返回空列表
     */
    public static List<String> getRoles() {
        LoginUser user = getLoginUser();
        return user != null ? user.getRoles() : Collections.emptyList();
    }

    /**
     * 获取当前用户权限列表；未登录返回空列表
     */
    public static List<String> getPermissions() {
        LoginUser user = getLoginUser();
        return user != null ? user.getPermissions() : Collections.emptyList();
    }

    /**
     * 判断当前用户是否拥有指定角色
     */
    public static boolean hasRole(String roleKey) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null) return false;
        return auth.getAuthorities().stream()
                .map(GrantedAuthority::getAuthority)
                .anyMatch(a -> a.equals("ROLE_" + roleKey));
    }

    /**
     * 判断当前用户是否拥有指定权限
     */
    public static boolean hasPermission(String permission) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null) return false;
        return auth.getAuthorities().stream()
                .map(GrantedAuthority::getAuthority)
                .anyMatch(a -> a.equals(permission));
    }

    /**
     * 判断当前用户是否为超级管理员 (role_key = super_admin)
     */
    public static boolean isSuperAdmin() {
        return hasRole("super_admin");
    }
}
