import { useState, useEffect } from 'react';
import { Card, Table, Button, Modal, Form, Input, Select, DatePicker, Space, Tag, message } from 'antd';
import { PlusOutlined } from '@ant-design/icons';
import { meetingRoomApi, meetingBookingApi } from '@/services/api';

export default function MeetingBooking() {
  const [bookings, setBookings] = useState<any[]>([]);
  const [rooms, setRooms] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [modalVisible, setModalVisible] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [form] = Form.useForm();

  useEffect(() => { loadData(); }, []);

  const loadData = async () => {
    setLoading(true);
    try {
      const [bRes, rRes] = await Promise.all([
        meetingBookingApi.list({ size: 100 }),
        meetingRoomApi.list(),
      ]);
      setBookings(bRes.data?.records || []);
      setRooms(rRes.data || []);
    } catch (e) { /* ignore */ }
    setLoading(false);
  };

  const handleSubmit = async () => {
    try {
      const values = await form.validateFields();
      setSubmitting(true);
      await meetingBookingApi.create({
        roomId: values.roomId,
        title: values.title,
        startTime: values.timeRange[0].format('YYYY-MM-DDTHH:mm:ss'),
        endTime: values.timeRange[1].format('YYYY-MM-DDTHH:mm:ss'),
      });
      message.success('预约成功');
      setModalVisible(false);
      form.resetFields();
      loadData();
    } catch (e: any) {
      if (e.message) message.error(e.message);
    }
    setSubmitting(false);
  };

  const handleCancel = async (id: number) => {
    await meetingBookingApi.cancel(id);
    message.success('已取消');
    loadData();
  };

  const columns = [
    { title: '会议标题', dataIndex: 'title', key: 'title' },
    { title: '会议室', dataIndex: 'roomId', key: 'roomId', width: 120,
      render: (id: number) => rooms.find(r => r.id === id)?.name || id },
    { title: '开始时间', dataIndex: 'startTime', key: 'startTime', width: 180 },
    { title: '结束时间', dataIndex: 'endTime', key: 'endTime', width: 180 },
    { title: '状态', dataIndex: 'status', key: 'status', width: 100,
      render: (s: string) => <Tag color={s === 'BOOKED' ? 'blue' : s === 'CHECKED_IN' ? 'green' : 'default'}>
        {s === 'BOOKED' ? '已预约' : s === 'CHECKED_IN' ? '已签到' : '已取消'}</Tag> },
    { title: '操作', key: 'action', width: 100,
      render: (_: any, record: any) => (
        record.status === 'BOOKED' ? <a onClick={() => handleCancel(record.id)} style={{ color: '#ff4d4f' }}>取消</a> : '-'
      ),
    },
  ];

  return (
    <Card title="会议预约" extra={<Button type="primary" icon={<PlusOutlined />} onClick={() => { form.resetFields(); setModalVisible(true); }}>预约会议</Button>}>
      <Table columns={columns} dataSource={bookings} rowKey="id" loading={loading} />

      <Modal title="预约会议" open={modalVisible} onOk={handleSubmit}
        onCancel={() => setModalVisible(false)} confirmLoading={submitting}>
        <Form form={form} layout="vertical">
          <Form.Item name="title" label="会议标题" rules={[{ required: true, message: '请输入' }]}>
            <Input placeholder="请输入会议标题" />
          </Form.Item>
          <Form.Item name="roomId" label="会议室" rules={[{ required: true, message: '请选择' }]}>
            <Select placeholder="请选择会议室">
              {rooms.filter(r => r.status === 1).map(r => (
                <Select.Option key={r.id} value={r.id}>{r.name} ({r.location}, {r.capacity}人)</Select.Option>
              ))}
            </Select>
          </Form.Item>
          <Form.Item name="timeRange" label="会议时间" rules={[{ required: true, message: '请选择' }]}>
            <DatePicker.RangePicker showTime style={{ width: '100%' }} />
          </Form.Item>
        </Form>
      </Modal>
    </Card>
  );
}
