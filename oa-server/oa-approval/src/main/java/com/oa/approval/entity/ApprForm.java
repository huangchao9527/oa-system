package com.oa.approval.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.extension.handlers.JacksonTypeHandler;
import com.oa.approval.entity.json.ApprFlowNode;
import com.oa.approval.entity.json.ApprFlowNodes;
import com.oa.approval.entity.json.ApprFormField;
import com.oa.approval.entity.json.ApprFormSchema;
import com.oa.approval.entity.json.ApprInitiator;

import java.io.Serializable;
import java.time.LocalDateTime;
import java.util.List;

@TableName(value = "appr_form", autoResultMap = true)
public class ApprForm implements Serializable {
    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Long id;
    private String formName;
    private String formKey;
    private String formType;

    @TableField(typeHandler = JacksonTypeHandler.class)
    private ApprFormSchema formSchema;

    @TableField(typeHandler = JacksonTypeHandler.class)
    private ApprFlowNodes flowNodes;

    @TableField(typeHandler = JacksonTypeHandler.class)
    private ApprInitiator initiators;

    private Integer status;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;

    // --- getters/setters ---

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    public String getFormName() { return formName; }
    public void setFormName(String formName) { this.formName = formName; }
    public String getFormKey() { return formKey; }
    public void setFormKey(String formKey) { this.formKey = formKey; }
    public String getFormType() { return formType; }
    public void setFormType(String formType) { this.formType = formType; }

    /** 获取表单字段列表 (便捷方法) */
    public List<ApprFormField> getFormSchemaFields() {
        return formSchema != null ? formSchema.getFields() : null;
    }

    public ApprFormSchema getFormSchema() { return formSchema; }
    public void setFormSchema(ApprFormSchema formSchema) { this.formSchema = formSchema; }

    /** 获取审批节点列表 (便捷方法) */
    public List<ApprFlowNode> getFlowNodeList() {
        return flowNodes != null ? flowNodes.getNodes() : null;
    }

    public ApprFlowNodes getFlowNodes() { return flowNodes; }
    public void setFlowNodes(ApprFlowNodes flowNodes) { this.flowNodes = flowNodes; }

    public ApprInitiator getInitiators() { return initiators; }
    public void setInitiators(ApprInitiator initiators) { this.initiators = initiators; }
    public Integer getStatus() { return status; }
    public void setStatus(Integer status) { this.status = status; }
    public LocalDateTime getCreateTime() { return createTime; }
    public void setCreateTime(LocalDateTime createTime) { this.createTime = createTime; }
    public LocalDateTime getUpdateTime() { return updateTime; }
    public void setUpdateTime(LocalDateTime updateTime) { this.updateTime = updateTime; }
}
