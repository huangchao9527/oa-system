package com.oa.approval.entity.json;

import java.io.Serializable;
import java.util.List;

/**
 * 表单字段定义 (对应 appr_form.form_schema JSON 中的单个字段)
 */
public class ApprFormField implements Serializable {
    private static final long serialVersionUID = 1L;

    /** 字段标识 (英文key，如 leaveType) */
    private String key;
    /** 字段中文名 (如 "请假类型") */
    private String label;
    /** 字段类型: TEXT / NUMBER / DATE / DATE_RANGE / SELECT / TEXTAREA / FILE */
    private String type;
    /** 是否必填 */
    private boolean required;
    /** 下拉选项 (仅 SELECT 类型) */
    private List<Option> options;
    /** 最小值 (仅 NUMBER 类型) */
    private Double min;
    /** 步长 (仅 NUMBER 类型) */
    private Double step;
    /** 最大长度 (仅 TEXT/TEXTAREA 类型) */
    private Integer maxLength;

    public String getKey() { return key; }
    public void setKey(String key) { this.key = key; }
    public String getLabel() { return label; }
    public void setLabel(String label) { this.label = label; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public boolean isRequired() { return required; }
    public void setRequired(boolean required) { this.required = required; }
    public List<Option> getOptions() { return options; }
    public void setOptions(List<Option> options) { this.options = options; }
    public Double getMin() { return min; }
    public void setMin(Double min) { this.min = min; }
    public Double getStep() { return step; }
    public void setStep(Double step) { this.step = step; }
    public Integer getMaxLength() { return maxLength; }
    public void setMaxLength(Integer maxLength) { this.maxLength = maxLength; }

    /**
     * SELECT 字段的选项
     */
    public static class Option implements Serializable {
        private static final long serialVersionUID = 1L;
        private String value;
        private String label;

        public Option() {}
        public Option(String value, String label) {
            this.value = value;
            this.label = label;
        }

        public String getValue() { return value; }
        public void setValue(String value) { this.value = value; }
        public String getLabel() { return label; }
        public void setLabel(String label) { this.label = label; }
    }
}
