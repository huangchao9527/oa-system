import { useState, useEffect, useCallback } from 'react';
import { Table, Button, Tag, message, Card, Space } from 'antd';
import { LoginOutlined, LogoutOutlined } from '@ant-design/icons';
import { clockApi } from '@/services/api';

interface ClockRecord {
  id: number;
  userId: number;
  clockDate: string;
  clockIn: string;
  clockOut: string;
  status: string;
}

export default function ClockManagement() {
  const [data, setData] = useState<ClockRecord[]>([]);
  const [loading, setLoading] = useState(false);
  const [page, setPage] = useState(1);
  const [total, setTotal] = useState(0);
  const [canClockIn, setCanClockIn] = useState(true);
  const [canClockOut, setCanClockOut] = useState(false);
  const [todayRecord, setTodayRecord] = useState<ClockRecord | null>(null);
  const [submitting, setSubmitting] = useState(false);

  const loadData = useCallback(async () => {
    setLoading(true);
    try {
      const res = await clockApi.list({ page, size: 10 });
      setData(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } finally {
      setLoading(false);
    }
  }, [page]);

  const loadToday = async () => {
    try {
      const res = await clockApi.today();
      setTodayRecord(res.data?.record || null);
      setCanClockIn(res.data?.canClockIn !== false);
      setCanClockOut(res.data?.canClockOut === true);
    } catch { /* ignore */ }
  };

  useEffect(() => { loadData(); loadToday(); }, [loadData]);

  const handleClockIn = async () => {
    setSubmitting(true);
    try {
      await clockApi.clockIn();
      message.success('上班打卡成功');
      loadData();
      loadToday();
    } catch (e: any) {
      message.error(e.response?.data?.message || '打卡失败');
    } finally {
      setSubmitting(false);
    }
  };

  const handleClockOut = async () => {
    setSubmitting(true);
    try {
      await clockApi.clockOut();
      message.success('下班打卡成功');
      loadData();
      loadToday();
    } catch (e: any) {
      message.error(e.response?.data?.message || '打卡失败');
    } finally {
      setSubmitting(false);
    }
  };

  const columns = [
    { title: '打卡日期', dataIndex: 'clockDate', key: 'clockDate', width: 120 },
    { title: '上班打卡', dataIndex: 'clockIn', key: 'clockIn', width: 170 },
    { title: '下班打卡', dataIndex: 'clockOut', key: 'clockOut', width: 170 },
    {
      title: '状态', dataIndex: 'status', key: 'status', width: 100,
      render: (v: string) => {
        const colorMap: Record<string, string> = { NORMAL: 'green', LATE: 'orange', EARLY: 'blue', MISS: 'red' };
        const labelMap: Record<string, string> = { NORMAL: '正常', LATE: '迟到', EARLY: '早退', MISS: '缺卡' };
        return <Tag color={colorMap[v] || 'default'}>{labelMap[v] || v}</Tag>;
      },
    },
  ];

  const now = new Date();
  const dateStr = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')}`;

  return (
    <div style={{ padding: 24, background: '#fff', borderRadius: 8 }}>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between' }}>
        <h2 style={{ margin: 0 }}>打卡记录</h2>
      </div>

      <Card
        title={`今日打卡 · ${dateStr}`}
        style={{ marginBottom: 24 }}
        extra={
          todayRecord ? (
            <Space>
              {todayRecord.clockIn && <Tag color="green">上班: {todayRecord.clockIn}</Tag>}
              {todayRecord.clockOut && <Tag color="blue">下班: {todayRecord.clockOut}</Tag>}
            </Space>
          ) : null
        }
      >
        <Space size={16}>
          <Button
            type="primary"
            size="large"
            icon={<LoginOutlined />}
            onClick={handleClockIn}
            loading={submitting}
            disabled={!canClockIn}
          >
            上班打卡
          </Button>
          <Button
            size="large"
            icon={<LogoutOutlined />}
            onClick={handleClockOut}
            loading={submitting}
            disabled={!canClockOut}
          >
            下班打卡
          </Button>
        </Space>
      </Card>

      <Table
        columns={columns}
        dataSource={data}
        loading={loading}
        rowKey="id"
        scroll={{ x: 560 }}
        pagination={{
          current: page,
          total,
          pageSize: 10,
          showTotal: (t) => `共 ${t} 条`,
          onChange: (p) => setPage(p),
        }}
      />
    </div>
  );
}
