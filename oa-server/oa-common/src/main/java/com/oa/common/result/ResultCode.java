package com.oa.common.result;

public enum ResultCode {

    SUCCESS(200, "操作成功"),
    BAD_REQUEST(400, "请求参数错误"),
    UNAUTHORIZED(401, "未登录或 Token 已过期"),
    FORBIDDEN(403, "无此操作权限"),
    NOT_FOUND(404, "资源不存在"),
    INTERNAL_ERROR(500, "服务器内部错误"),

    // 业务错误码
    USER_NOT_FOUND(1001, "用户不存在"),
    USER_DISABLED(1002, "用户已被禁用"),
    PASSWORD_ERROR(1003, "密码错误"),
    ROLE_NOT_FOUND(1004, "角色不存在"),
    MENU_NOT_FOUND(1005, "菜单不存在"),
    DEPT_NOT_FOUND(1006, "部门不存在"),
    DEPT_HAS_CHILDREN(1007, "部门存在子部门，无法删除"),
    DEPT_HAS_USERS(1008, "部门存在用户，无法删除");

    private final int code;
    private final String message;

    ResultCode(int code, String message) {
        this.code = code;
        this.message = message;
    }

    public int getCode() { return code; }
    public String getMessage() { return message; }
}
