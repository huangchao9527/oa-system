import { useState, useEffect, useCallback } from 'react';
import { Table, Button, Modal, Form, InputNumber, Select, Space, Popconfirm, message } from 'antd';
import { PlusOutlined, EditOutlined, DeleteOutlined } from '@ant-design/icons';
import { leaveQuotaApi } from '@/services/api';

interface QuotaItem {
  id: number;
  userId: number;
  year: number;
  annual: number;
  sick: number;
  personal: number;
  usedAnnual: number;
  usedSick: number;
  usedPersonal: number;
}

export default function LeaveQuotaManagement() {
  const [data, setData] = useState<QuotaItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState<QuotaItem | null>(null);
  const [page, setPage] = useState(1);
  const [total, setTotal] = useState(0);
  const [year, setYear] = useState<number | undefined>(new Date().getFullYear());
  const [form] = Form.useForm();

  const loadData = useCallback(async () => {
    setLoading(true);
    try {
      const res = await leaveQuotaApi.list({ page, size: 20, year });
      setData(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } finally {
      setLoading(false);
    }
  }, [page, year]);

  useEffect(() => { loadData(); }, [loadData]);

  const handleAdd = () => {
    setEditing(null);
    form.resetFields();
    form.setFieldsValue({ year: new Date().getFullYear() });
    setModalOpen(true);
  };

  const handleEdit = (record: QuotaItem) => {
    setEditing(record);
    form.setFieldsValue(record);
    setModalOpen(true);
  };

  const handleDelete = async (id: number) => {
    await leaveQuotaApi.delete(id);
    message.success('删除成功');
    loadData();
  };

  const handleSubmit = async () => {
    const values = await form.validateFields();
    try {
      if (editing) {
        await leaveQuotaApi.update(editing.id, values);
        message.success('更新成功');
      } else {
        await leaveQuotaApi.create(values);
        message.success('创建成功');
      }
      setModalOpen(false);
      loadData();
    } catch (e: any) {
      message.error(e.response?.data?.message || '操作失败');
    }
  };

  const columns = [
    { title: '用户ID', dataIndex: 'userId', key: 'userId', width: 80 },
    { title: '年份', dataIndex: 'year', key: 'year', width: 80 },
    { title: '年假(总额)', dataIndex: 'annual', key: 'annual', width: 100 },
    { title: '年假(已用)', dataIndex: 'usedAnnual', key: 'usedAnnual', width: 100 },
    { title: '病假(总额)', dataIndex: 'sick', key: 'sick', width: 100 },
    { title: '病假(已用)', dataIndex: 'usedSick', key: 'usedSick', width: 100 },
    { title: '事假(总额)', dataIndex: 'personal', key: 'personal', width: 100 },
    { title: '事假(已用)', dataIndex: 'usedPersonal', key: 'usedPersonal', width: 100 },
    {
      title: '操作', key: 'action', width: 160, fixed: 'right' as const,
      render: (_: any, record: QuotaItem) => (
        <Space>
          <Button type="link" icon={<EditOutlined />} onClick={() => handleEdit(record)}>编辑</Button>
          <Popconfirm title="确定删除？" onConfirm={() => handleDelete(record.id)}>
            <Button type="link" danger icon={<DeleteOutlined />}>删除</Button>
          </Popconfirm>
        </Space>
      ),
    },
  ];

  const currentYear = new Date().getFullYear();
  const yearOptions = Array.from({ length: 5 }, (_, i) => ({
    value: currentYear - 2 + i,
    label: `${currentYear - 2 + i}年`,
  }));

  return (
    <div style={{ padding: 24, background: '#fff', borderRadius: 8 }}>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between' }}>
        <h2 style={{ margin: 0 }}>请假额度管理</h2>
        <Button type="primary" icon={<PlusOutlined />} onClick={handleAdd}>新增额度</Button>
      </div>
      <div style={{ marginBottom: 16, display: 'flex', gap: 12 }}>
        <Select
          placeholder="按年份筛选"
          allowClear
          style={{ width: 150 }}
          value={year}
          onChange={(v) => { setYear(v); setPage(1); }}
          options={yearOptions}
        />
      </div>
      <Table
        columns={columns}
        dataSource={data}
        loading={loading}
        rowKey="id"
        scroll={{ x: 1000 }}
        pagination={{
          current: page,
          total,
          pageSize: 20,
          showTotal: (t) => `共 ${t} 条`,
          onChange: (p) => setPage(p),
        }}
      />
      <Modal
        title={editing ? '编辑额度' : '新增额度'}
        open={modalOpen}
        onOk={handleSubmit}
        onCancel={() => setModalOpen(false)}
        destroyOnClose
      >
        <Form form={form} layout="vertical">
          <Form.Item name="userId" label="用户ID" rules={[{ required: true, message: '请输入用户ID' }]}>
            <InputNumber style={{ width: '100%' }} min={1} />
          </Form.Item>
          <Form.Item name="year" label="年份" rules={[{ required: true }]}>
            <InputNumber style={{ width: '100%' }} min={2020} max={2100} />
          </Form.Item>
          <Form.Item name="annual" label="年假天数(总额)">
            <InputNumber style={{ width: '100%' }} min={0} />
          </Form.Item>
          <Form.Item name="sick" label="病假天数(总额)">
            <InputNumber style={{ width: '100%' }} min={0} />
          </Form.Item>
          <Form.Item name="personal" label="事假天数(总额)">
            <InputNumber style={{ width: '100%' }} min={0} />
          </Form.Item>
          <Form.Item name="usedAnnual" label="年假(已用)">
            <InputNumber style={{ width: '100%' }} min={0} />
          </Form.Item>
          <Form.Item name="usedSick" label="病假(已用)">
            <InputNumber style={{ width: '100%' }} min={0} />
          </Form.Item>
          <Form.Item name="usedPersonal" label="事假(已用)">
            <InputNumber style={{ width: '100%' }} min={0} />
          </Form.Item>
        </Form>
      </Modal>
    </div>
  );
}
