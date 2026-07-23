package com.oa.approval.entity.json;

import java.io.Serializable;
import java.util.List;

/**
 * 审批节点链包装类 (对应 JSON: {"nodes": [...]} )
 */
public class ApprFlowNodes implements Serializable {
    private static final long serialVersionUID = 1L;

    private List<ApprFlowNode> nodes;

    public ApprFlowNodes() {}

    public ApprFlowNodes(List<ApprFlowNode> nodes) {
        this.nodes = nodes;
    }

    public List<ApprFlowNode> getNodes() { return nodes; }
    public void setNodes(List<ApprFlowNode> nodes) { this.nodes = nodes; }
}
