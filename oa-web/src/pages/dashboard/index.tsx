import { Card, Row, Col, Statistic, Typography } from 'antd';
import {
  UserOutlined, ClockCircleOutlined, AuditOutlined, FileOutlined,
} from '@ant-design/icons';
import { useUserStore } from '@/stores/user';

const { Title } = Typography;

export default function Dashboard() {
  const realName = useUserStore((s) => s.realName);

  return (
    <>
      <Title level={4} style={{ marginBottom: 24 }}>
        欢迎回来，{realName || '用户'}
      </Title>
      <Row gutter={[16, 16]}>
        <Col xs={24} sm={12} lg={6}>
          <Card hoverable>
            <Statistic title="系统用户" value={156} prefix={<UserOutlined />} />
          </Card>
        </Col>
        <Col xs={24} sm={12} lg={6}>
          <Card hoverable>
            <Statistic title="今日出勤" value="128/156" prefix={<ClockCircleOutlined />} />
          </Card>
        </Col>
        <Col xs={24} sm={12} lg={6}>
          <Card hoverable>
            <Statistic title="待审批" value={12} prefix={<AuditOutlined />} />
          </Card>
        </Col>
        <Col xs={24} sm={12} lg={6}>
          <Card hoverable>
            <Statistic title="文档总数" value={2340} prefix={<FileOutlined />} />
          </Card>
        </Col>
      </Row>
      <Row gutter={[16, 16]} style={{ marginTop: 16 }}>
        <Col xs={24} lg={16}>
          <Card title="待办事项">
            <p style={{ color: '#999' }}>暂无待办事项</p>
          </Card>
        </Col>
        <Col xs={24} lg={8}>
          <Card title="快捷入口">
            <p style={{ color: '#999' }}>功能开发中...</p>
          </Card>
        </Col>
      </Row>
    </>
  );
}
