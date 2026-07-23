import { useState, useEffect, useCallback } from 'react';
import { DatePicker, Card, Row, Col, Statistic, Table, message } from 'antd';
import {
  CheckCircleOutlined, ClockCircleOutlined, WarningOutlined, CloseCircleOutlined,
} from '@ant-design/icons';
import ReactECharts from 'echarts-for-react';
import { attendanceStatsApi } from '@/services/api';

const { RangePicker } = DatePicker;

interface DailyItem {
  date: string;
  normal: number;
  late: number;
  early: number;
  miss: number;
  total: number;
}

interface MonthlyItem {
  userId: number;
  normal: number;
  late: number;
  early: number;
  miss: number;
  total: number;
}

function getDateRange(days: number): [string, string] {
  const end = new Date();
  const start = new Date();
  start.setDate(start.getDate() - days);
  const fmt = (d: Date) => {
    const y = d.getFullYear();
    const m = String(d.getMonth() + 1).padStart(2, '0');
    const day = String(d.getDate()).padStart(2, '0');
    return `${y}-${m}-${day}`;
  };
  return [fmt(start), fmt(end)];
}

export default function AttendanceReport() {
  const [dateRange, setDateRange] = useState<[string, string]>(getDateRange(7));
  const [dailyData, setDailyData] = useState<DailyItem[]>([]);
  const [monthlyData, setMonthlyData] = useState<MonthlyItem[]>([]);
  const [summary, setSummary] = useState({ normal: 0, late: 0, early: 0, miss: 0, total: 0 });
  const [loading, setLoading] = useState(false);

  const loadData = useCallback(async () => {
    setLoading(true);
    try {
      const [startDate, endDate] = dateRange;
      const [dailyRes, summaryRes, monthlyRes] = await Promise.all([
        attendanceStatsApi.daily({ startDate, endDate }),
        attendanceStatsApi.summary({ startDate, endDate }),
        attendanceStatsApi.monthly({
          year: new Date().getFullYear(),
          month: new Date().getMonth() + 1,
        }),
      ]);
      setDailyData(dailyRes.data || []);
      setSummary(summaryRes.data || { normal: 0, late: 0, early: 0, miss: 0, total: 0 });
      setMonthlyData(monthlyRes.data || []);
    } catch {
      message.error('加载统计数据失败');
    } finally {
      setLoading(false);
    }
  }, [dateRange]);

  useEffect(() => { loadData(); }, [loadData]);

  const dailyBarOption = {
    tooltip: { trigger: 'axis' as const },
    legend: { data: ['正常', '迟到', '早退', '缺卡'] },
    xAxis: { type: 'category' as const, data: dailyData.map((d) => d.date) },
    yAxis: { type: 'value' as const, minInterval: 1 },
    series: [
      { name: '正常', type: 'bar', data: dailyData.map((d) => d.normal), itemStyle: { color: '#52c41a' } },
      { name: '迟到', type: 'bar', data: dailyData.map((d) => d.late), itemStyle: { color: '#faad14' } },
      { name: '早退', type: 'bar', data: dailyData.map((d) => d.early), itemStyle: { color: '#1890ff' } },
      { name: '缺卡', type: 'bar', data: dailyData.map((d) => d.miss), itemStyle: { color: '#ff4d4f' } },
    ],
  };

  const summaryTotal = summary.normal + summary.late + summary.early + summary.miss;
  const pieOption = summaryTotal > 0 ? {
    tooltip: { trigger: 'item' as const },
    legend: { bottom: 0 },
    series: [{
      name: '考勤分布',
      type: 'pie',
      radius: ['40%', '70%'],
      data: [
        { value: summary.normal, name: '正常', itemStyle: { color: '#52c41a' } },
        { value: summary.late, name: '迟到', itemStyle: { color: '#faad14' } },
        { value: summary.early, name: '早退', itemStyle: { color: '#1890ff' } },
        { value: summary.miss, name: '缺卡', itemStyle: { color: '#ff4d4f' } },
      ],
    }],
  } : null;

  const monthlyColumns = [
    { title: '用户ID', dataIndex: 'userId', key: 'userId', width: 80 },
    { title: '正常', dataIndex: 'normal', key: 'normal', width: 80 },
    { title: '迟到', dataIndex: 'late', key: 'late', width: 80 },
    { title: '早退', dataIndex: 'early', key: 'early', width: 80 },
    { title: '缺卡', dataIndex: 'miss', key: 'miss', width: 80 },
    { title: '合计', dataIndex: 'total', key: 'total', width: 80 },
  ];

  return (
    <div style={{ padding: 24, background: '#fff', borderRadius: 8 }}>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
        <h2 style={{ margin: 0 }}>考勤统计</h2>
        <RangePicker
          onChange={(_, s) => s && setDateRange([s[0] as string, s[1] as string])}
          allowClear={false}
        />
      </div>

      <Row gutter={16} style={{ marginBottom: 24 }}>
        <Col span={6}>
          <Card>
            <Statistic
              title="正常出勤"
              value={summary.normal}
              prefix={<CheckCircleOutlined style={{ color: '#52c41a' }} />}
              loading={loading}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="迟到"
              value={summary.late}
              prefix={<ClockCircleOutlined style={{ color: '#faad14' }} />}
              loading={loading}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="早退"
              value={summary.early}
              prefix={<WarningOutlined style={{ color: '#1890ff' }} />}
              loading={loading}
            />
          </Card>
        </Col>
        <Col span={6}>
          <Card>
            <Statistic
              title="缺卡"
              value={summary.miss}
              prefix={<CloseCircleOutlined style={{ color: '#ff4d4f' }} />}
              loading={loading}
            />
          </Card>
        </Col>
      </Row>

      <Row gutter={16} style={{ marginBottom: 24 }}>
        <Col span={14}>
          <Card title="每日考勤趋势">
            <ReactECharts option={dailyBarOption} style={{ height: 350 }} />
          </Card>
        </Col>
        <Col span={10}>
          <Card title="状态分布">
            {pieOption ? (
              <ReactECharts option={pieOption} style={{ height: 350 }} />
            ) : (
              <div style={{ height: 350, display: 'flex', alignItems: 'center', justifyContent: 'center', color: '#999' }}>
                暂无数据
              </div>
            )}
          </Card>
        </Col>
      </Row>

      <Card title={`${new Date().getFullYear()}年${new Date().getMonth() + 1}月 月度汇总`}>
        <Table
          columns={monthlyColumns}
          dataSource={monthlyData}
          loading={loading}
          rowKey="userId"
          size="small"
          scroll={{ x: 480 }}
        />
      </Card>
    </div>
  );
}
