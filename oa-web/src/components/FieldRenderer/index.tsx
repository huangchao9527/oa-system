import React from 'react';
import { Form, Input, InputNumber, DatePicker, Select } from 'antd';
import type { ApprFormField } from '@/types/approval';

const { TextArea } = Input;
const { RangePicker } = DatePicker;

interface FieldRendererProps {
  field: ApprFormField;
  disabled?: boolean;
}

/**
 * 根据表单字段定义动态渲染 Ant Design 表单项
 */
const FieldRenderer: React.FC<FieldRendererProps> = ({ field, disabled = false }) => {
  const { key, label, type, required, options, min, step, maxLength } = field;

  const rules = required ? [{ required: true, message: `请输入${label}` }] : [];

  const renderControl = () => {
    switch (type) {
      case 'TEXT':
        return <Input placeholder={`请输入${label}`} maxLength={maxLength} disabled={disabled} />;
      case 'TEXTAREA':
        return <TextArea placeholder={`请输入${label}`} rows={3} maxLength={maxLength} disabled={disabled} />;
      case 'NUMBER':
        return (
          <InputNumber
            placeholder={`请输入${label}`}
            min={min}
            step={step || 1}
            style={{ width: '100%' }}
            disabled={disabled}
          />
        );
      case 'DATE':
        return <DatePicker placeholder={`请选择${label}`} style={{ width: '100%' }} disabled={disabled} />;
      case 'DATE_RANGE':
        return <RangePicker placeholder={['开始日期', '结束日期']} style={{ width: '100%' }} disabled={disabled} />;
      case 'SELECT':
        return (
          <Select placeholder={`请选择${label}`} disabled={disabled}>
            {options?.map((opt) => (
              <Select.Option key={opt.value} value={opt.value}>
                {opt.label}
              </Select.Option>
            ))}
          </Select>
        );
      default:
        return <Input placeholder={`请输入${label}`} disabled={disabled} />;
    }
  };

  return (
    <Form.Item
      name={key}
      label={label}
      rules={rules}
    >
      {renderControl()}
    </Form.Item>
  );
};

export default FieldRenderer;
