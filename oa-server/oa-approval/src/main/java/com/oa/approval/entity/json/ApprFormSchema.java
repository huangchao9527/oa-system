package com.oa.approval.entity.json;

import java.io.Serializable;
import java.util.List;

/**
 * 表单 schema 包装类 (对应 JSON: {"fields": [...]} )
 */
public class ApprFormSchema implements Serializable {
    private static final long serialVersionUID = 1L;

    private List<ApprFormField> fields;

    public ApprFormSchema() {}

    public ApprFormSchema(List<ApprFormField> fields) {
        this.fields = fields;
    }

    public List<ApprFormField> getFields() { return fields; }
    public void setFields(List<ApprFormField> fields) { this.fields = fields; }
}
