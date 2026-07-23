package com.oa.approval.entity.json;

import java.io.Serializable;
import java.util.List;

/**
 * 发起人范围定义 (对应 appr_form.initiators JSON)
 * 空对象或null表示所有人可发起
 */
public class ApprInitiator implements Serializable {
    private static final long serialVersionUID = 1L;

    /** 允许发起的角色ID列表 (null 或空 = 不限角色) */
    private List<Long> roleIds;
    /** 允许发起的用户ID列表 (null 或空 = 不限用户) */
    private List<Long> userIds;

    public List<Long> getRoleIds() { return roleIds; }
    public void setRoleIds(List<Long> roleIds) { this.roleIds = roleIds; }
    public List<Long> getUserIds() { return userIds; }
    public void setUserIds(List<Long> userIds) { this.userIds = userIds; }
}
