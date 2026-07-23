package com.oa.approval.entity.json;

import java.io.Serializable;
import java.util.List;

/**
 * 审批节点定义 (对应 appr_form.flow_nodes JSON 中的单个节点)
 */
public class ApprFlowNode implements Serializable {
    private static final long serialVersionUID = 1L;

    /** 节点索引 (0-based，标识审批顺序) */
    private Integer nodeIndex;
    /** 节点名称 (如 "部门经理审批") */
    private String nodeName;
    /** 审批人类型: ROLE / USER / DEPT_LEADER */
    private String approverType;
    /** 审批人引用 (角色key 或 用户ID，DEPT_LEADER时为空) */
    private String approverRef;
    /** 多人审批时的用户ID列表 (approverType=USER时可指定多人) */
    private List<Long> approverRefList;
    /** 多人审批模式: SINGLE(单人) / ALL(会签-所有人通过) / ANY(或签-一人通过即可) */
    private String multiMode;

    public Integer getNodeIndex() { return nodeIndex; }
    public void setNodeIndex(Integer nodeIndex) { this.nodeIndex = nodeIndex; }
    public String getNodeName() { return nodeName; }
    public void setNodeName(String nodeName) { this.nodeName = nodeName; }
    public String getApproverType() { return approverType; }
    public void setApproverType(String approverType) { this.approverType = approverType; }
    public String getApproverRef() { return approverRef; }
    public void setApproverRef(String approverRef) { this.approverRef = approverRef; }
    public List<Long> getApproverRefList() { return approverRefList; }
    public void setApproverRefList(List<Long> approverRefList) { this.approverRefList = approverRefList; }
    public String getMultiMode() { return multiMode; }
    public void setMultiMode(String multiMode) { this.multiMode = multiMode; }
}
