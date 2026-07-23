package com.oa.approval.service;

import com.oa.approval.entity.ApprForm;
import com.oa.approval.entity.ApprInstance;
import com.oa.approval.entity.ApprNodeRecord;

import java.util.List;
import java.util.Map;

/**
 * 审批引擎服务接口 — 管理表单实例的提交、审批、驳回、取消
 */
public interface ApprovalEngineService {

    /**
     * 提交审批
     * @param formId     表单ID
     * @param applicantId 申请人ID
     * @param title      审批标题
     * @param formData   表单数据 (key-value)
     * @return 新建的审批实例
     */
    ApprInstance submit(Long formId, Long applicantId, String title, Map<String, Object> formData);

    /**
     * 审批通过 (当前节点的指定审批人)
     * @param instanceId 审批实例ID
     * @param approverId 审批人ID
     * @param comment    审批意见 (可选)
     */
    void approve(Long instanceId, Long approverId, String comment);

    /**
     * 驳回 (当前节点的指定审批人驳回，整个实例终止)
     * @param instanceId 审批实例ID
     * @param approverId 审批人ID
     * @param comment    驳回理由
     */
    void reject(Long instanceId, Long approverId, String comment);

    /**
     * 撤回 (仅申请人且 PENDING 状态可撤回)
     * @param instanceId  审批实例ID
     * @param applicantId 申请人ID
     */
    void cancel(Long instanceId, Long applicantId);

    /**
     * 获取当前节点所有待审记录
     */
    List<ApprNodeRecord> getCurrentNodePendingRecords(Long instanceId);

    /**
     * 判断用户是否为当前节点待审人
     */
    boolean isCurrentApprover(Long instanceId, Long userId);

    /**
     * 获取用户可见的审批实例 (申请人 或 审批人)
     * @param userId 用户ID
     * @param roleKeys 用户角色key列表
     * @return 实例ID列表
     */
    List<Long> getVisibleInstanceIds(Long userId, List<String> roleKeys);
}
