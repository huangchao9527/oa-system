import { useState, useEffect } from 'react';
import { Card, Table, Button, Modal, Form, Input, Select, DatePicker, Space, Tag, message, Tabs } from 'antd';
import { PlusOutlined } from '@ant-design/icons';
import { taskApi, userApi } from '@/services/api';

const { TextArea } = Input;

const priorityColors: Record<string, string> = { HIGH: 'red', MEDIUM: 'orange', LOW: 'green' };
const priorityLabels: Record<string, string> = { HIGH: '高', MEDIUM: '中', LOW: '低' };
const statusColors: Record<string, string> = { PENDING: 'default', IN_PROGRESS: 'processing', COMPLETED: 'success', CANCELLED: 'error' };
const statusLabels: Record<string, string> = { PENDING: '待处理', IN_PROGRESS: '进行中', COMPLETED: '已完成', CANCELLED: '已取消' };

export default function TaskManagement() {
  const [tasks, setTasks] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [total, setTotal] = useState(0);
  const [page, setPage] = useState(1);
  const [listType, setListType] = useState<string>('');
  const [modalVisible, setModalVisible] = useState(false);
  const [editing, setEditing] = useState<any>(null);
  const [submitting, setSubmitting] = useState(false);
  const [users, setUsers] = useState<any[]>([]);
  const [form] = Form.useForm();

  useEffect(() => { loadTasks(); }, [page, listType]);
  useEffect(() => { loadUsers(); }, []);

  const loadTasks = async () => {
    setLoading(true);
    try {
      const res = await taskApi.list({ type: listType || undefined, page, size: 10 });
      setTasks(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } catch (e) { /* ignore */ }
    setLoading(false);
  };

  const loadUsers = async () => {
    try {
      const res = await userApi.list({ size: 100 });
      setUsers(res.data?.records || []);
    } catch (e) { /* ignore */ }
  };

  const handleSubmit = async () => {
    try {
      const values = await form.validateFields();
      setSubmitting(true);
      const payload = {
        ...values,
        deadline: values.deadline ? values.deadline.format('YYYY-MM-DDTHH:mm:ss') : undefined,
      };
      if (editing) {
        await taskApi.update(editing.id, payload);
        message.success('已更新');
      } else {
        await taskApi.create(payload);
        message.success('已创建');
      }
      setModalVisible(false);
      form.resetFields();
      setEditing(null);
      loadTasks();
    } catch (e) { /* ignore */ }
    setSubmitting(false);
  };

  const handleStatusChange = async (id: number, status: string) => {
    await taskApi.updateStatus(id, status);
    message.success('状态已更新');
    loadTasks();
  };

  const handleDelete = async (id: number) => {
    await taskApi.delete(id);
    message.success('已删除');
    loadTasks();
  };

  const columns = [
    { title: '标题', dataIndex: 'title', key: 'title', ellipsis: true },
    { title: '优先级', dataIndex: 'priority', key: 'priority', width: 80,
      render: (p: string) => <Tag color={priorityColors[p]}>{priorityLabels[p]}</Tag> },
    { title: '状态', dataIndex: 'status', key: 'status', width: 100,
      render: (s: string) => <Tag color={statusColors[s]}>{statusLabels[s]}</Tag> },
    { title: '创建人', dataIndex: 'creatorName', key: 'creatorName', width: 100 },
    { title: '指派给', dataIndex: 'assigneeName', key: 'assigneeName', width: 100 },
    { title: '截止时间', dataIndex: 'deadline', key: 'deadline', width: 180,
      render: (d: string) => d || '-' },
    { title: '操作', key: 'action', width: 200,
      render: (_: any, record: any) => (
        <Space>
          {record.status === 'PENDING' && <a onClick={() => handleStatusChange(record.id, 'IN_PROGRESS')}>开始</a>}
          {record.status === 'IN_PROGRESS' && <a onClick={() => handleStatusChange(record.id, 'COMPLETED')} style={{ color: '#52c41a' }}>完成</a>}
          <a onClick={() => { setEditing(record); form.setFieldsValue(record); setModalVisible(true); }}>编辑</a>
          <a onClick={() => handleDelete(record.id)} style={{ color: '#ff4d4f' }}>删除</a>
        </Space>
      ),
    },
  ];

  return (
    <Card title="我的任务" extra={<Button type="primary" icon={<PlusOutlined />} onClick={() => { setEditing(null); form.resetFields(); setModalVisible(true); }}>新建任务</Button>}>
      <Space style={{ marginBottom: 16 }}>
        <Button type={listType === '' ? 'primary' : 'default'} onClick={() => { setListType(''); setPage(1); }}>全部</Button>
        <Button type={listType === 'created' ? 'primary' : 'default'} onClick={() => { setListType('created'); setPage(1); }}>我创建的</Button>
        <Button type={listType === 'assigned' ? 'primary' : 'default'} onClick={() => { setListType('assigned'); setPage(1); }}>指派给我的</Button>
      </Space>

      <Table columns={columns} dataSource={tasks} rowKey="id" loading={loading}
        pagination={{ current: page, total, pageSize: 10, onChange: setPage }} />

      <Modal title={editing ? '编辑任务' : '新建任务'} open={modalVisible} onOk={handleSubmit}
        onCancel={() => setModalVisible(false)} confirmLoading={submitting} width={600}>
        <Form form={form} layout="vertical">
          <Form.Item name="title" label="标题" rules={[{ required: true, message: '请输入' }]}>
            <Input placeholder="任务标题" />
          </Form.Item>
          <Form.Item name="content" label="内容">
            <TextArea rows={4} placeholder="任务详细描述" />
          </Form.Item>
          <Form.Item name="assigneeId" label="指派给">
            <Select placeholder="选择负责人" allowClear>
              {users.map(u => <Select.Option key={u.id} value={u.id}>{u.realName}</Select.Option>)}
            </Select>
          </Form.Item>
          <Form.Item name="priority" label="优先级" initialValue="MEDIUM">
            <Select>
              <Select.Option value="HIGH">高</Select.Option>
              <Select.Option value="MEDIUM">中</Select.Option>
              <Select.Option value="LOW">低</Select.Option>
            </Select>
          </Form.Item>
          <Form.Item name="deadline" label="截止时间">
            <DatePicker showTime style={{ width: '100%' }} />
          </Form.Item>
        </Form>
      </Modal>
    </Card>
  );
}
