import { useState, useEffect } from 'react';
import { Card, Table, Button, Modal, Form, Input, Select, Switch, Space, Tag, message } from 'antd';
import { PlusOutlined, EditOutlined, DeleteOutlined } from '@ant-design/icons';
import { announcementApi } from '@/services/api';

const { TextArea } = Input;

export default function AnnouncementManagement() {
  const [list, setList] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [total, setTotal] = useState(0);
  const [page, setPage] = useState(1);
  const [modalVisible, setModalVisible] = useState(false);
  const [editing, setEditing] = useState<any>(null);
  const [submitting, setSubmitting] = useState(false);
  const [form] = Form.useForm();

  useEffect(() => { loadData(); }, [page]);

  const loadData = async () => {
    setLoading(true);
    try {
      const res = await announcementApi.list({ page, size: 10 });
      setList(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } catch (e) { /* ignore */ }
    setLoading(false);
  };

  const handleSubmit = async () => {
    try {
      const values = await form.validateFields();
      setSubmitting(true);
      const payload = {
        ...values,
        isTop: values.isTop ? 1 : 0,
      };
      if (editing) {
        await announcementApi.update(editing.id, payload);
        message.success('已更新');
      } else {
        await announcementApi.create(payload);
        message.success('已发布');
      }
      setModalVisible(false);
      form.resetFields();
      setEditing(null);
      loadData();
    } catch (e) { /* ignore */ }
    setSubmitting(false);
  };

  const handleDelete = async (id: number) => {
    await announcementApi.delete(id);
    message.success('已删除');
    loadData();
  };

  const columns = [
    { title: '标题', dataIndex: 'title', key: 'title', ellipsis: true },
    { title: '置顶', dataIndex: 'isTop', key: 'isTop', width: 80,
      render: (v: number) => v === 1 ? <Tag color="red">置顶</Tag> : '-' },
    { title: '发布范围', dataIndex: 'scopeType', key: 'scopeType', width: 100,
      render: (s: string) => s === 'ALL' ? '全员' : s === 'DEPT' ? '部门' : '指定' },
    { title: '发布时间', dataIndex: 'publishTime', key: 'publishTime', width: 180 },
    { title: '操作', key: 'action', width: 150,
      render: (_: any, record: any) => (
        <Space>
          <a onClick={() => { setEditing(record); form.setFieldsValue({ ...record, isTop: record.isTop === 1 }); setModalVisible(true); }}>编辑</a>
          <a onClick={() => handleDelete(record.id)} style={{ color: '#ff4d4f' }}>删除</a>
        </Space>
      ),
    },
  ];

  return (
    <Card title="公告管理" extra={<Button type="primary" icon={<PlusOutlined />} onClick={() => { setEditing(null); form.resetFields(); setModalVisible(true); }}>发布公告</Button>}>
      <Table columns={columns} dataSource={list} rowKey="id" loading={loading}
        pagination={{ current: page, total, pageSize: 10, onChange: setPage }} />

      <Modal title={editing ? '编辑公告' : '发布公告'} open={modalVisible} onOk={handleSubmit}
        onCancel={() => setModalVisible(false)} confirmLoading={submitting} width={600}>
        <Form form={form} layout="vertical">
          <Form.Item name="title" label="标题" rules={[{ required: true, message: '请输入' }]}>
            <Input placeholder="公告标题" />
          </Form.Item>
          <Form.Item name="content" label="内容" rules={[{ required: true, message: '请输入' }]}>
            <TextArea rows={6} placeholder="公告内容" />
          </Form.Item>
          <Form.Item name="scopeType" label="发布范围" initialValue="ALL">
            <Select>
              <Select.Option value="ALL">全员</Select.Option>
              <Select.Option value="DEPT">指定部门</Select.Option>
            </Select>
          </Form.Item>
          <Form.Item name="isTop" label="置顶" valuePropName="checked">
            <Switch />
          </Form.Item>
        </Form>
      </Modal>
    </Card>
  );
}
