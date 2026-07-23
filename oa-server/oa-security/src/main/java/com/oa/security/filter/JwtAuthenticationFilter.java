package com.oa.security.filter;

import com.oa.security.utils.JwtUtils;
import io.jsonwebtoken.Claims;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.filter.OncePerRequestFilter;

import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    private static final String ATTR_USER_ID = "X-Current-UserId";
    private static final String ATTR_EMPLOYEE_ID = "X-Current-EmployeeId";
    private static final String ATTR_DEPT_ID = "X-Current-DeptId";

    private final JwtUtils jwtUtils;

    public JwtAuthenticationFilter(JwtUtils jwtUtils) {
        this.jwtUtils = jwtUtils;
    }

    @Override
    protected void doFilterInternal(HttpServletRequest request,
                                    HttpServletResponse response,
                                    FilterChain chain) throws ServletException, IOException {
        String token = extractToken(request);
        if (StringUtils.hasText(token) && jwtUtils.validateToken(token)) {
            Claims claims = jwtUtils.parseToken(token);
            String username = claims.getSubject();

            // 将用户信息写入 Request Attribute，供 CurrentUserContext 使用
            Long userId = null;
            String employeeId = null;
            Long deptId = null;

            if (claims.get("userId") != null) {
                userId = ((Number) claims.get("userId")).longValue();
                request.setAttribute(ATTR_USER_ID, userId);
            }
            if (claims.get("employeeId") != null) {
                employeeId = claims.get("employeeId").toString();
                request.setAttribute(ATTR_EMPLOYEE_ID, employeeId);
            }
            if (claims.get("deptId") != null) {
                deptId = ((Number) claims.get("deptId")).longValue();
                request.setAttribute(ATTR_DEPT_ID, deptId);
            }

            // 从 token 读取 roles，构建 ROLE_xxx 权限（供 @PreAuthorize("hasRole('super_admin')") 使用）
            List<GrantedAuthority> authorities = new ArrayList<>();
            Object rolesObj = claims.get("roles");
            if (rolesObj instanceof List) {
                for (Object r : (List<?>) rolesObj) {
                    authorities.add(new SimpleGrantedAuthority("ROLE_" + r.toString()));
                }
            }
            // 从 token 读取 permissions，作为权限标识
            Object permsObj = claims.get("permissions");
            if (permsObj instanceof List) {
                for (Object p : (List<?>) permsObj) {
                    authorities.add(new SimpleGrantedAuthority(p.toString()));
                }
            }

            // 构建 LoginUser 对象放入 Principal，供 SecurityUtils.getLoginUser() 使用
            com.oa.security.service.LoginUser loginUser = new com.oa.security.service.LoginUser(
                    userId, username, null, deptId, null, employeeId, null, true,
                    rolesObj instanceof List ? (List<String>) rolesObj : Collections.emptyList(),
                    permsObj instanceof List ? (List<String>) permsObj : Collections.emptyList()
            );

            UsernamePasswordAuthenticationToken authentication =
                    new UsernamePasswordAuthenticationToken(loginUser, null, authorities);
            authentication.setDetails(new WebAuthenticationDetailsSource().buildDetails(request));
            SecurityContextHolder.getContext().setAuthentication(authentication);
        }
        chain.doFilter(request, response);
    }

    private String extractToken(HttpServletRequest request) {
        String header = request.getHeader("Authorization");
        if (StringUtils.hasText(header) && header.startsWith("Bearer ")) {
            return header.substring(7);
        }
        return null;
    }
}
