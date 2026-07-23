import React, { useState, useEffect } from 'react';
import {
  Card, Table, Button, Modal, Form, Input, Select, Space, Tag, message,
  Tabs, InputNumber, Switch, Popconfirm, Tooltip, Divider, List
} from 'antd';
import {
  PlusOutlined, EditOutlined, DeleteOutlined, CopyOutlined,
  ArrowUpOutlined, ArrowDownOutlined, MinusCircleOutlined
} from '@ant-design/icons';
import { approvalFormApi, roleApi } from '@/services/api';
import type { ApprForm, ApprFormField, ApprFlowNode, ApprInitiator } from '@/types/approval';

const { TextArea } = Input;

const ApprovalDesigner: React.FC = () => {
  const [forms, setForms] = useState<ApprForm[]>([]);
  const [loading, setLoading] = useState(false);
  const [modalVisible, setModalVisible] = useState(false);
  const [editingForm, setEditingForm] = useState<ApprForm | null>(null);
  const [activeTab, setActiveTab] = useState('fields');
  const [form] = Form.useForm();
  const [roles, setRoles] = useState<any[]>([]);

  // 当前编辑中的表单 schema / 节点 / 发起人
  const [fields, setFields] = useState<ApprFormField[]>([]);
  const [nodes, setNodes] = useState<ApprFlowNode[]>([]);
  const [initiators, setInitiators] = useState<ApprInitiator>({});

  useEffect(() => {
    loadForms();
    loadRoles();
  }, []);

  const loadForms = async () => {
    setLoading(true);
    try {
      const res = await approvalFormApi.listAll();
      setForms(res.data || []);
    } catch (e) {
      console.error(e);
    }
    setLoading(false);
  };

  const loadRoles = async () => {
    try {
      const res = await roleApi.list({ page: 1, size: 100 });
      setRoles(res.data?.records || []);
    } catch (e) {
      console.error(e);
    }
  };

  const handleAdd = () => {
    setEditingForm(null);
    form.resetFields();
    setFields([]);
    setNodes([]);
    setInitiators({});
    setActiveTab('fields');
    setModalVisible(true);
  };

  const handleEdit = (record: ApprForm) => {
    setEditingForm(record);
    form.setFieldsValue({
      formName: record.formName,
      formKey: record.formKey,
      formType: record.formType,
    });
    setFields(record.formSchema?.fields || []);
    setNodes(record.flowNodes?.nodes || []);
    setInitiators(record.initiators || {});
    setActiveTab('fields');
    setModalVisible(true);
  };

  const handleDelete = async (id: number) => {
    try {
      await approvalFormApi.delete(id);
      message.success('已删除');
      loadForms();
    } catch (e) {
      message.error('删除失败');
    }
  };

  const handleSubmit = async () => {
    try {
      const values = await form.validateFields();
      const payload = {
        ...values,
        formSchema: { fields },
        flowNodes: { nodes },
        initiators,
      };
      if (editingForm) {
        await approvalFormApi.update(editingForm.id, payload);
        message.success('已更新');
      } else {
        await approvalFormApi.create(payload);
        message.success('已创建');
      }
      setModalVisible(false);
      loadForms();
    } catch (e) {
      console.error(e);
    }
  };

  // === 字段设计器 ===

  const addField = () => {
    setFields([...fields, {
      key: '',
      label: '',
      type: 'TEXT',
      required: false,
    }]);
  };

  const updateField = (index: number, key: string, value: any) => {
    const newFields = [...fields];
    (newFields[index] as any)[key] = value;
    setFields(newFields);
  };

  const removeField = (index: number) => {
    setFields(fields.filter((_, i) => i !== index));
  };

  const moveField = (index: number, direction: number) => {
    const newIndex = index + direction;
    if (newIndex < 0 || newIndex >= fields.length) return;
    const newFields = [...fields];
    [newFields[index], newFields[newIndex]] = [newFields[newIndex], newFields[index]];
    setFields(newFields);
  };

  // === 节点设计器 ===

  const addNode = () => {
    setNodes([...nodes, {
      nodeIndex: nodes.length,
      nodeName: '',
      approverType: 'DEPT_LEADER',
      multiMode: 'SINGLE',
    }]);
  };

  const updateNode = (index: number, key: string, value: any) => {
    const newNodes = [...nodes];
    (newNodes[index] as any)[key] = value;
    // 重新编号
    newNodes.forEach((n, i) => n.nodeIndex = i);
    setNodes(newNodes);
  };

  const removeNode = (index: number) => {
    const newNodes = nodes.filter((_, i) => i !== index);
    newNodes.forEach((n, i) => n.nodeIndex = i);
    setNodes(newNodes);
  };

  const moveNode = (index: number, direction: number) => {
    const newIndex = index + direction;
    if (newIndex < 0 || newIndex >= nodes.length) return;
    const newNodes = [...nodes];
    [newNodes[index], newNodes[newIndex]] = [newNodes[newIndex], newNodes[index]];
    newNodes.forEach((n, i) => n.nodeIndex = i);
    setNodes(newNodes);
  };

  // === 表格列 ===

  const formColumns = [
    { title: 'ID', dataIndex: 'id', width: 60 },
    { title: '表单名称', dataIndex: 'formName', width: 150 },
    { title: '表单标识', dataIndex: 'formKey', width: 120 },
    { title: '类型', dataIndex: 'formType', width: 100 },
    {
      title: '字段数', width: 80,
      render: (_: any, r: ApprForm) => r.formSchema?.fields?.length || 0,
    },
    {
      title: '审批节点', width: 100,
      render: (_: any, r: ApprForm) => r.flowNodes?.nodes?.length || 0,
    },
    {
      title: '发起人范围', width: 150,
      render: (_: any, r: ApprForm) => {
        const init = r.initiators;
        if (!init || ((!init.roleIds || init.roleIds.length === 0) && (!init.userIds || init.userIds.length === 0))) {
          return <Tag color="green">所有人</Tag>;
        }
        return <Tag color="blue">已限制</Tag>;
      },
    },
    {
      title: '状态', dataIndex: 'status', width: 80,
      render: (v: number) => v === 1 ? <Tag color="green">启用</Tag> : <Tag color="red">禁用</Tag>,
    },
    {
      title: '操作', width: 120,
      render: (_: any, r: ApprForm) => (
        <Space>
          <Tooltip title="编辑"><Button type="link" icon={<EditOutlined />} onClick={() => handleEdit(r)} /></Tooltip>
          <Popconfirm title="确定删除?" onConfirm={() => handleDelete(r.id)}>
            <Tooltip title="删除"><Button type="link" danger icon={<DeleteOutlined />} /></Tooltip>
          </Popconfirm>
        </Space>
      ),
    },
  ];

  // === 字段列表渲染 ===

  const renderFieldItem = (field: ApprFormField, index: number) => (
    <Card key={index} size="small" style={{ marginBottom: 8 }}
      title={<span>字段 {index + 1}: {field.label || '(未命名)'}</span>}
      extra={
        <Space>
          <Button size="small" icon={<ArrowUpOutlined />} disabled={index === 0} onClick={() => moveField(index, -1)} />
          <Button size="small" icon={<ArrowDownOutlined />} disabled={index === fields.length - 1} onClick={() => moveField(index, 1)} />
          <Button size="small" danger icon={<MinusCircleOutlined />} onClick={() => removeField(index)} />
        </Space>
      }
    >
      <Space wrap>
        <Input placeholder="字段Key(英文)" value={field.key} onChange={e => updateField(index, 'key', e.target.value)} style={{ width: 140 }} />
        <Input placeholder="字段名称" value={field.label} onChange={e => updateField(index, 'label', e.target.value)} style={{ width: 140 }} />
        <Select value={field.type} onChange={v => updateField(index, 'type', v)} style={{ width: 120 }}>
          <Select.Option value="TEXT">文本</Select.Option>
          <Select.Option value="TEXTAREA">多行文本</Select.Option>
          <Select.Option value="NUMBER">数字</Select.Option>
          <Select.Option value="DATE">日期</Select.Option>
          <Select.Option value="DATE_RANGE">日期范围</Select.Option>
          <Select.Option value="SELECT">下拉选择</Select.Option>
          <Select.Option value="FILE">文件</Select.Option>
        </Select>
        <span>必填: <Switch size="small" checked={field.required} onChange={v => updateField(index, 'required', v)} /></span>
        {field.type === 'NUMBER' && (
          <>
            <InputNumber placeholder="最小值" value={field.min} onChange={v => updateField(index, 'min', v)} style={{ width: 100 }} />
            <InputNumber placeholder="步长" value={field.step} onChange={v => updateField(index, 'step', v)} style={{ width: 100 }} />
          </>
        )}
        {(field.type === 'TEXT' || field.type === 'TEXTAREA') && (
          <InputNumber placeholder="最大长度" value={field.maxLength} onChange={v => updateField(index, 'maxLength', v)} style={{ width: 100 }} />
        )}
      </Space>
      {field.type === 'SELECT' && (
        <div style={{ marginTop: 8 }}>
          <div style={{ marginBottom: 4, fontWeight: 500 }}>选项:</div>
          {(field.options || []).map((opt, optIdx) => (
            <Space key={optIdx} style={{ marginBottom: 4 }}>
              <Input placeholder="value" value={opt.value} size="small" style={{ width: 100 }}
                onChange={e => {
                  const newOpts = [...(field.options || [])];
                  newOpts[optIdx] = { ...newOpts[optIdx], value: e.target.value };
                  updateField(index, 'options', newOpts);
                }}
              />
              <Input placeholder="label" value={opt.label} size="small" style={{ width: 100 }}
                onChange={e => {
                  const newOpts = [...(field.options || [])];
                  newOpts[optIdx] = { ...newOpts[optIdx], label: e.target.value };
                  updateField(index, 'options', newOpts);
                }}
              />
              <Button size="small" danger icon={<MinusCircleOutlined />}
                onClick={() => updateField(index, 'options', (field.options || []).filter((_, i) => i !== optIdx))}
              />
            </Space>
          ))}
          <Button size="small" type="dashed" icon={<PlusOutlined />}
            onClick={() => updateField(index, 'options', [...(field.options || []), { value: '', label: '' }])}
          >
            添加选项
          </Button>
        </div>
      )}
    </Card>
  );

  // === 节点列表渲染 ===

  const renderNodeItem = (node: ApprFlowNode, index: number) => (
    <Card key={index} size="small" style={{ marginBottom: 8 }}
      title={<span>节点 {index + 1}: {node.nodeName || '(未命名)'}</span>}
      extra={
        <Space>
          <Button size="small" icon={<ArrowUpOutlined />} disabled={index === 0} onClick={() => moveNode(index, -1)} />
          <Button size="small" icon={<ArrowDownOutlined />} disabled={index === nodes.length - 1} onClick={() => moveNode(index, 1)} />
          <Button size="small" danger icon={<MinusCircleOutlined />} onClick={() => removeNode(index)} />
        </Space>
      }
    >
      <Space wrap>
        <Input placeholder="节点名称" value={node.nodeName} onChange={e => updateNode(index, 'nodeName', e.target.value)} style={{ width: 160 }} />
        <Select value={node.approverType} onChange={v => updateNode(index, 'approverType', v)} style={{ width: 130 }}>
          <Select.Option value="DEPT_LEADER">部门负责人</Select.Option>
          <Select.Option value="ROLE">角色</Select.Option>
          <Select.Option value="USER">指定员工</Select.Option>
        </Select>
        {node.approverType === 'ROLE' && (
          <Select
            placeholder="选择角色"
            value={node.approverRef}
            onChange={v => updateNode(index, 'approverRef', v)}
            style={{ width: 160 }}
          >
            {roles.map((r: any) => (
              <Select.Option key={r.roleKey} value={r.roleKey}>{r.roleName}</Select.Option>
            ))}
          </Select>
        )}
        {node.approverType === 'USER' && (
          <Input placeholder="用户ID(多个逗号分隔)" value={node.approverRef}
            onChange={e => updateNode(index, 'approverRef', e.target.value)} style={{ width: 200 }} />
        )}
        <Select value={node.multiMode} onChange={v => updateNode(index, 'multiMode', v)} style={{ width: 120 }}>
          <Select.Option value="SINGLE">单人审批</Select.Option>
          <Select.Option value="ALL">会签(全部通过)</Select.Option>
          <Select.Option value="ANY">或签(一人通过)</Select.Option>
        </Select>
      </Space>
    </Card>
  );

  return (
    <div style={{ padding: 24 }}>
      <Card
        title="审批表单设计"
        extra={<Button type="primary" icon={<PlusOutlined />} onClick={handleAdd}>新增表单</Button>}
      >
        <Table
          dataSource={forms}
          columns={formColumns}
          rowKey="id"
          loading={loading}
          pagination={false}
          size="middle"
        />
      </Card>

      <Modal
        title={editingForm ? '编辑表单' : '新增表单'}
        open={modalVisible}
        onCancel={() => setModalVisible(false)}
        onOk={handleSubmit}
        width={900}
        destroyOnClose
      >
        <Form form={form} layout="vertical">
          <Space style={{ width: '100%' }} wrap>
            <Form.Item name="formName" label="表单名称" rules={[{ required: true }]}>
              <Input placeholder="如: 请假申请" style={{ width: 200 }} />
            </Form.Item>
            <Form.Item name="formKey" label="表单标识" rules={[{ required: true }]}>
              <Input placeholder="如: leave" style={{ width: 160 }} />
            </Form.Item>
            <Form.Item name="formType" label="类型" rules={[{ required: true }]}>
              <Select style={{ width: 140 }}>
                <Select.Option value="LEAVE">请假</Select.Option>
                <Select.Option value="EXPENSE">报销</Select.Option>
                <Select.Option value="TRAVEL">出差</Select.Option>
                <Select.Option value="SEAL">用章</Select.Option>
                <Select.Option value="OVERTIME">加班</Select.Option>
                <Select.Option value="PURCHASE">采购</Select.Option>
                <Select.Option value="CUSTOM">自定义</Select.Option>
              </Select>
            </Form.Item>
          </Space>
        </Form>

        <Divider />

        <Tabs activeKey={activeTab} onChange={setActiveTab} items={[
          {
            key: 'fields',
            label: `字段设计 (${fields.length})`,
            children: (
              <>
                {fields.map((f, i) => renderFieldItem(f, i))}
                <Button type="dashed" block icon={<PlusOutlined />} onClick={addField}>添加字段</Button>
              </>
            ),
          },
          {
            key: 'nodes',
            label: `审批节点 (${nodes.length})`,
            children: (
              <>
                {nodes.map((n, i) => renderNodeItem(n, i))}
                <Button type="dashed" block icon={<PlusOutlined />} onClick={addNode}>添加节点</Button>
              </>
            ),
          },
          {
            key: 'initiators',
            label: '发起人范围',
            children: (
              <div>
                <p style={{ color: '#888', marginBottom: 16 }}>不设置表示所有人可发起。设置后仅指定角色/员工可见并可发起此审批。</p>
                <Form layout="vertical">
                  <Form.Item label="允许发起的角色">
                    <Select
                      mode="multiple"
                      placeholder="选择角色(留空=不限角色)"
                      value={initiators.roleIds || []}
                      onChange={v => setInitiators({ ...initiators, roleIds: v })}
                      style={{ width: '100%' }}
                    >
                      {roles.map((r: any) => (
                        <Select.Option key={r.id} value={r.id}>{r.roleName}</Select.Option>
                      ))}
                    </Select>
                  </Form.Item>
                  <Form.Item label="允许发起的员工ID">
                    <Select
                      mode="multiple"
                      placeholder="输入员工ID(留空=不限员工)"
                      value={initiators.userIds || []}
                      onChange={v => setInitiators({ ...initiators, userIds: v })}
                      style={{ width: '100%' }}
                    />
                  </Form.Item>
                </Form>
              </div>
            ),
          },
        ]} />
      </Modal>
    </div>
  );
};

export default ApprovalDesigner;
