package com.oa.common.context;

import com.oa.common.exception.BusinessException;
import com.oa.common.result.ResultCode;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import javax.servlet.http.HttpServletRequest;

/**
 * 统一当前用户上下文。
 * 由 JwtAuthenticationFilter 解析 Token 后将用户信息写入 Request Attribute，
 * 业务代码通过此类获取当前用户信息，不再重复解析 JWT。
 */
@Component
public class CurrentUserContext {

    private static final String ATTR_USER_ID = "X-Current-UserId";
    private static final String ATTR_EMPLOYEE_ID = "X-Current-EmployeeId";
    private static final String ATTR_DEPT_ID = "X-Current-DeptId";

    public Long getUserId() {
        HttpServletRequest request = getRequest();
        Object userId = request.getAttribute(ATTR_USER_ID);
        if (userId == null) {
            throw new BusinessException(ResultCode.UNAUTHORIZED);
        }
        return Long.valueOf(userId.toString());
    }

    public String getEmployeeId() {
        HttpServletRequest request = getRequest();
        Object employeeId = request.getAttribute(ATTR_EMPLOYEE_ID);
        return employeeId != null ? employeeId.toString() : null;
    }

    public Long getDeptId() {
        HttpServletRequest request = getRequest();
        Object deptId = request.getAttribute(ATTR_DEPT_ID);
        if (deptId == null) {
            return null;
        }
        return Long.valueOf(deptId.toString());
    }

    private HttpServletRequest getRequest() {
        RequestAttributes attrs = RequestContextHolder.getRequestAttributes();
        if (!(attrs instanceof ServletRequestAttributes)) {
            throw new BusinessException(ResultCode.UNAUTHORIZED);
        }
        return ((ServletRequestAttributes) attrs).getRequest();
    }
}
