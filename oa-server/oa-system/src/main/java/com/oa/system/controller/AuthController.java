package com.oa.system.controller;

import com.oa.common.result.Result;
import com.oa.security.utils.JwtUtils;
import com.oa.system.dto.AuthDTO;
import com.oa.system.service.SysUserService;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;
import java.util.Map;

@RestController
@RequestMapping("/api/v1/auth")
public class AuthController {

    private final SysUserService sysUserService;
    private final JwtUtils jwtUtils;

    public AuthController(SysUserService sysUserService, JwtUtils jwtUtils) {
        this.sysUserService = sysUserService;
        this.jwtUtils = jwtUtils;
    }

    @PostMapping("/login")
    public Result<Map<String, Object>> login(@Valid @RequestBody AuthDTO authDTO) {
        return Result.success(sysUserService.login(authDTO));
    }

    @PostMapping("/refresh")
    public Result<Map<String, Object>> refresh(@RequestHeader("Authorization") String authHeader) {
        if (authHeader == null || !authHeader.startsWith("Bearer ")) {
            return Result.error(401, "无效的Token");
        }
        String token = authHeader.substring(7);
        if (!jwtUtils.validateToken(token)) {
            return Result.error(401, "Token已过期");
        }
        String newToken = jwtUtils.refreshToken(token);
        Map<String, Object> result = new java.util.HashMap<>();
        result.put("accessToken", newToken);
        return Result.success(result);
    }
}
