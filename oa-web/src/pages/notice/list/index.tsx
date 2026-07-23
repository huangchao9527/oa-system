import { useState, useEffect } from 'react';
import { Card, Table, Button, Space, Tag, message, Badge, Empty } from 'antd';
import { CheckOutlined, MailOutlined } from '@ant-design/icons';
import { notificationApi } from '@/services/api';

const typeLabels: Record<string, string> = {
  APPROVAL: '审批', ANNOUNCEMENT: '公告', AT: '提到我', SYSTEM: '系统',
};
const typeColors: Record<string, string> = {
  APPROVAL: 'blue', ANNOUNCEMENT: 'green', AT: 'orange', SYSTEM: 'default',
};

export default function NotificationList() {
  const [list, setList] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [total, setTotal] = useState(0);
  const [page, setPage] = useState(1);
  const [unreadCount, setUnreadCount] = useState(0);

  useEffect(() => { loadData(); loadUnread(); }, [page]);

  const loadData = async () => {
    setLoading(true);
    try {
      const res = await notificationApi.list({ page, size: 10 });
      setList(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } catch (e) { /* ignore */ }
    setLoading(false);
  };

  const loadUnread = async () => {
    try {
      const res = await notificationApi.unreadCount();
      setUnreadCount(res.data || 0);
    } catch (e) { /* ignore */ }
  };

  const handleMarkRead = async (id: number) => {
    await notificationApi.markRead(id);
    loadData();
    loadUnread();
  };

  const handleMarkAllRead = async () => {
    await notificationApi.markAllRead();
    message.success('全部已标为已读');
    loadData();
    loadUnread();
  };

  const columns = [
    { title: '', key: 'read', width: 40,
      render: (_: any, record: any) => record.isRead === 0 ? <Badge status="processing" /> : <Badge status="default" /> },
    { title: '类型', dataIndex: 'type', key: 'type', width: 80,
      render: (t: string) => <Tag color={typeColors[t]}>{typeLabels[t] || t}</Tag> },
    { title: '标题', dataIndex: 'title', key: 'title', ellipsis: true,
      render: (t: string, record: any) => <span style={{ fontWeight: record.isRead === 0 ? 'bold' : 'normal' }}>{t}</span> },
    { title: '内容', dataIndex: 'content', key: 'content', ellipsis: true },
    { title: '时间', dataIndex: 'createTime', key: 'createTime', width: 180 },
    { title: '操作', key: 'action', width: 100,
      render: (_: any, record: any) => (
        record.isRead === 0 ? <a onClick={() => handleMarkRead(record.id)}>标为已读</a> : <span style={{ color: '#999' }}>已读</span>
      ),
    },
  ];

  return (
    <Card title={<Space>消息中心 {unreadCount > 0 && <Badge count={unreadCount} />}</Space>}
      extra={unreadCount > 0 ? <Button icon={<CheckOutlined />} onClick={handleMarkAllRead}>全部已读</Button> : null}>
      <Table columns={columns} dataSource={list} rowKey="id" loading={loading}
        pagination={{ current: page, total, pageSize: 10, onChange: setPage }}
        locale={{ emptyText: <Empty description="暂无消息" /> }} />
    </Card>
  );
}
