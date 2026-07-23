import { useState, useEffect, useCallback } from 'react';
import { Table, Button, Modal, Form, Input, Select, Space, Popconfirm, message, Tag, TimePicker } from 'antd';
import { PlusOutlined, EditOutlined, DeleteOutlined } from '@ant-design/icons';
import { scheduleApi } from '@/services/api';
import dayjs from 'dayjs';

interface ScheduleItem {
  id: number;
  name: string;
  startTime: string;
  endTime: string;
  type: string;
  status: number;
  createTime: string;
}

export default function ScheduleManagement() {
  const [data, setData] = useState<ScheduleItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState<ScheduleItem | null>(null);
  const [page, setPage] = useState(1);
  const [total, setTotal] = useState(0);
  const [keyword, setKeyword] = useState('');
  const [form] = Form.useForm();

  const loadData = useCallback(async () => {
    setLoading(true);
    try {
      const res = await scheduleApi.list({ page, size: 20, keyword });
      setData(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } finally {
      setLoading(false);
    }
  }, [page, keyword]);

  useEffect(() => { loadData(); }, [loadData]);

  const handleAdd = () => {
    setEditing(null);
    form.resetFields();
    form.setFieldsValue({ type: 'FIXED', status: 1 });
    setModalOpen(true);
  };

  const handleEdit = (record: ScheduleItem) => {
    setEditing(record);
    form.setFieldsValue({
      ...record,
      startTime: record.startTime ? dayjs(record.startTime, 'HH:mm:ss') : undefined,
      endTime: record.endTime ? dayjs(record.endTime, 'HH:mm:ss') : undefined,
    });
    setModalOpen(true);
  };

  const handleDelete = async (id: number) => {
    await scheduleApi.delete(id);
    message.success('删除成功');
    loadData();
  };

  const handleSubmit = async () => {
    const values = await form.validateFields();
    const fmt = (v: any) => {
      if (!v) return undefined;
      return typeof v === 'string' ? v : v.format('HH:mm:ss');
    };
    const payload = {
      ...values,
      startTime: fmt(values.startTime),
      endTime: fmt(values.endTime),
    };
    try {
      if (editing) {
        await scheduleApi.update(editing.id, payload);
        message.success('更新成功');
      } else {
        await scheduleApi.create(payload);
        message.success('创建成功');
      }
      setModalOpen(false);
      loadData();
    } catch (e: any) {
      message.error(e.response?.data?.message || '操作失败');
    }
  };

  const columns = [
    { title: '班次名称', dataIndex: 'name', key: 'name', width: 150 },
    { title: '上班时间', dataIndex: 'startTime', key: 'startTime', width: 120 },
    { title: '下班时间', dataIndex: 'endTime', key: 'endTime', width: 120 },
    {
      title: '类型', dataIndex: 'type', key: 'type', width: 100,
      render: (v: string) => v === 'FIXED'
        ? <Tag color="blue">固定班次</Tag>
        : <Tag color="green">弹性班次</Tag>,
    },
    {
      title: '状态', dataIndex: 'status', key: 'status', width: 80,
      render: (v: number) => v === 1 ? <Tag color="green">启用</Tag> : <Tag color="red">禁用</Tag>,
    },
    {
      title: '创建时间', dataIndex: 'createTime', key: 'createTime', width: 170,
    },
    {
      title: '操作', key: 'action', width: 160, fixed: 'right' as const,
      render: (_: any, record: ScheduleItem) => (
        <Space>
          <Button type="link" icon={<EditOutlined />} onClick={() => handleEdit(record)}>编辑</Button>
          <Popconfirm title="确定删除？" onConfirm={() => handleDelete(record.id)}>
            <Button type="link" danger icon={<DeleteOutlined />}>删除</Button>
          </Popconfirm>
        </Space>
      ),
    },
  ];

  return (
    <div style={{ padding: 24, background: '#fff', borderRadius: 8 }}>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between' }}>
        <h2 style={{ margin: 0 }}>排班管理</h2>
        <Button type="primary" icon={<PlusOutlined />} onClick={handleAdd}>新增班次</Button>
      </div>
      <div style={{ marginBottom: 16 }}>
        <Input.Search
          placeholder="搜索班次名称"
          allowClear
          style={{ width: 300 }}
          onSearch={(v) => { setKeyword(v); setPage(1); }}
        />
      </div>
      <Table
        columns={columns}
        dataSource={data}
        loading={loading}
        rowKey="id"
        scroll={{ x: 900 }}
        pagination={{
          current: page,
          total,
          pageSize: 20,
          showTotal: (t) => `共 ${t} 条`,
          onChange: (p) => setPage(p),
        }}
      />
      <Modal
        title={editing ? '编辑班次' : '新增班次'}
        open={modalOpen}
        onOk={handleSubmit}
        onCancel={() => setModalOpen(false)}
        destroyOnClose
      >
        <Form form={form} layout="vertical">
          <Form.Item name="name" label="班次名称" rules={[{ required: true, message: '请输入班次名称' }]}>
            <Input placeholder="例如: 标准白班" />
          </Form.Item>
          <Form.Item name="startTime" label="上班时间" rules={[{ required: true, message: '请选择上班时间' }]}>
            <TimePicker format="HH:mm" style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="endTime" label="下班时间" rules={[{ required: true, message: '请选择下班时间' }]}>
            <TimePicker format="HH:mm" style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="type" label="班次类型" rules={[{ required: true }]}>
            <Select
              options={[
                { value: 'FIXED', label: '固定班次' },
                { value: 'FLEXIBLE', label: '弹性班次' },
              ]}
            />
          </Form.Item>
          <Form.Item name="status" label="状态" rules={[{ required: true }]}>
            <Select
              options={[
                { value: 1, label: '启用' },
                { value: 0, label: '禁用' },
              ]}
            />
          </Form.Item>
        </Form>
      </Modal>
    </div>
  );
}
