import { useState, useEffect } from 'react';
import { Card, Table, Button, Modal, Form, Input, InputNumber, Space, Tag, message } from 'antd';
import { PlusOutlined, EditOutlined, DeleteOutlined } from '@ant-design/icons';
import { meetingRoomApi } from '@/services/api';

export default function MeetingRoomManagement() {
  const [rooms, setRooms] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [modalVisible, setModalVisible] = useState(false);
  const [editing, setEditing] = useState<any>(null);
  const [form] = Form.useForm();

  useEffect(() => { loadRooms(); }, []);

  const loadRooms = async () => {
    setLoading(true);
    try {
      const res = await meetingRoomApi.list();
      setRooms(res.data || []);
    } catch (e) { /* ignore */ }
    setLoading(false);
  };

  const handleSubmit = async () => {
    try {
      const values = await form.validateFields();
      if (editing) {
        await meetingRoomApi.update(editing.id, values);
        message.success('已更新');
      } else {
        await meetingRoomApi.create(values);
        message.success('已创建');
      }
      setModalVisible(false);
      form.resetFields();
      setEditing(null);
      loadRooms();
    } catch (e) { /* ignore */ }
  };

  const handleEdit = (record: any) => {
    setEditing(record);
    form.setFieldsValue(record);
    setModalVisible(true);
  };

  const handleDelete = async (id: number) => {
    await meetingRoomApi.delete(id);
    message.success('已删除');
    loadRooms();
  };

  const columns = [
    { title: '名称', dataIndex: 'name', key: 'name' },
    { title: '位置', dataIndex: 'location', key: 'location' },
    { title: '容量', dataIndex: 'capacity', key: 'capacity', width: 80, render: (n: number) => `${n}人` },
    { title: '设备', dataIndex: 'equipment', key: 'equipment', ellipsis: true },
    { title: '状态', dataIndex: 'status', key: 'status', width: 80,
      render: (s: number) => <Tag color={s === 1 ? 'green' : 'red'}>{s === 1 ? '可用' : '禁用'}</Tag> },
    { title: '操作', key: 'action', width: 150,
      render: (_: any, record: any) => (
        <Space>
          <a onClick={() => handleEdit(record)}>编辑</a>
          <a onClick={() => handleDelete(record.id)} style={{ color: '#ff4d4f' }}>删除</a>
        </Space>
      ),
    },
  ];

  return (
    <Card title="会议室管理" extra={<Button type="primary" icon={<PlusOutlined />} onClick={() => { setEditing(null); form.resetFields(); setModalVisible(true); }}>新增会议室</Button>}>
      <Table columns={columns} dataSource={rooms} rowKey="id" loading={loading} />

      <Modal title={editing ? '编辑会议室' : '新增会议室'} open={modalVisible} onOk={handleSubmit}
        onCancel={() => setModalVisible(false)}>
        <Form form={form} layout="vertical">
          <Form.Item name="name" label="名称" rules={[{ required: true, message: '请输入' }]}>
            <Input placeholder="会议室名称" />
          </Form.Item>
          <Form.Item name="location" label="位置">
            <Input placeholder="如：3楼A区" />
          </Form.Item>
          <Form.Item name="capacity" label="容量" initialValue={10}>
            <InputNumber min={1} style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="equipment" label="设备">
            <Input.TextArea rows={2} placeholder="投影仪、白板等" />
          </Form.Item>
        </Form>
      </Modal>
    </Card>
  );
}
