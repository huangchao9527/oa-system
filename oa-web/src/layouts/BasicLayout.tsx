import { useState, useMemo } from 'react';
import { Routes, Route, useNavigate, useLocation } from 'react-router-dom';
import { Layout, Menu, Dropdown, Avatar, theme, Button, Badge } from 'antd';
import * as Icons from '@ant-design/icons';
import { useUserStore, SysMenuData } from '@/stores/user';
import Dashboard from '@/pages/dashboard';
import UserManagement from '@/pages/system/user';
import RoleManagement from '@/pages/system/role';
import MenuManagement from '@/pages/system/menu';
import DeptManagement from '@/pages/system/dept';
import OrgUserManagement from '@/pages/system/org-user';
import ScheduleManagement from '@/pages/attendance/schedule';
import ClockManagement from '@/pages/attendance/clock';
import LeaveQuotaManagement from '@/pages/attendance/leave';
import AttendanceReport from '@/pages/attendance/report';
import ApprovalApply from '@/pages/approval/apply';
import ApprovalTodo from '@/pages/approval/todo';
import ApprovalDesigner from '@/pages/approval/designer';
import DocumentManagement from '@/pages/document';
import MeetingRoomManagement from '@/pages/meeting/room';
import MeetingBooking from '@/pages/meeting/booking';
import TaskManagement from '@/pages/task';
import AnnouncementManagement from '@/pages/notice/announcement';
import NotificationList from '@/pages/notice/list';
import NotFound from '@/pages/404';

const { Header, Sider, Content } = Layout;

function toMenuItems(menus: SysMenuData[], parentPath = ''): any[] {
  return menus.map((menu) => {
    const fullPath = menu.path.startsWith('/') ? menu.path : `${parentPath}/${menu.path}`;
    const IconComp = menu.icon ? (Icons as any)[menu.icon] : null;
    return {
      key: fullPath,
      icon: IconComp ? <IconComp /> : null,
      label: menu.menuName,
      children: menu.children?.length ? toMenuItems(menu.children, fullPath) : undefined,
    };
  });
}

export default function BasicLayout() {
  const [collapsed, setCollapsed] = useState(false);
  const navigate = useNavigate();
  const location = useLocation();
  const { realName, menus, permissions, logout } = useUserStore();
  const { token: { colorBgContainer } } = theme.useToken();

  const menuItems = useMemo(() => toMenuItems(menus), [menus]);

  const defaultOpenKeys = useMemo(
    () => menus.filter((m) => m.menuType === 'M').map((m) => m.path),
    [menus],
  );

  const handleMenuClick = ({ key }: { key: string }) => {
    navigate(key);
  };

  const handleLogout = () => {
    logout();
    navigate('/login', { replace: true });
  };

  const userMenu = {
    items: [
      { key: 'profile', icon: <Icons.UserOutlined />, label: '个人信息' },
      { type: 'divider' as const },
      { key: 'logout', icon: <Icons.LogoutOutlined />, label: '退出登录', danger: true },
    ],
    onClick: ({ key }: { key: string }) => {
      if (key === 'logout') handleLogout();
    },
  };

  const selectedKey = '/' + location.pathname.split('/').filter(Boolean).join('/');

  return (
    <Layout style={{ minHeight: '100vh' }}>
      <Sider
        collapsible
        collapsed={collapsed}
        onCollapse={setCollapsed}
        style={{ background: colorBgContainer }}
      >
        <div style={{
          height: 64, display: 'flex', alignItems: 'center', justifyContent: 'center',
          borderBottom: '1px solid #f0f0f0',
        }}>
          <span style={{ fontSize: 18, fontWeight: 'bold', whiteSpace: 'nowrap' }}>
            {collapsed ? 'OA' : 'OA 办公系统'}
          </span>
        </div>
        <Menu
          mode="inline"
          selectedKeys={[selectedKey]}
          defaultOpenKeys={defaultOpenKeys}
          items={menuItems}
          onClick={handleMenuClick}
        />
      </Sider>
      <Layout>
        <Header style={{
          padding: '0 24px', background: colorBgContainer,
          display: 'flex', justifyContent: 'flex-end', alignItems: 'center',
          borderBottom: '1px solid #f0f0f0', gap: 16,
        }}>
          <Button type="text" icon={<Icons.BellOutlined />}
            onClick={() => navigate('/notice/list')} />
          <Dropdown menu={userMenu} placement="bottomRight">
            <Button type="text" style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
              <Avatar size="small" icon={<Icons.UserOutlined />} />
              <span>{realName || '管理员'}</span>
            </Button>
          </Dropdown>
        </Header>
        <Content style={{ margin: 24 }}>
          <Routes>
            <Route path="/dashboard" element={<Dashboard />} />
            <Route path="/system/user" element={<UserManagement />} />
            <Route path="/system/role" element={<RoleManagement />} />
            <Route path="/system/menu" element={<MenuManagement />} />
            <Route path="/system/dept" element={<DeptManagement />} />
            <Route path="/system/org-user" element={<OrgUserManagement />} />
            <Route path="/attendance/schedule" element={<ScheduleManagement />} />
            <Route path="/attendance/clock" element={<ClockManagement />} />
            <Route path="/attendance/leave" element={<LeaveQuotaManagement />} />
            <Route path="/attendance/report" element={<AttendanceReport />} />
            <Route path="/approval/apply" element={<ApprovalApply />} />
            <Route path="/approval/todo" element={<ApprovalTodo />} />
            <Route path="/approval/designer" element={<ApprovalDesigner />} />
            <Route path="/document/index" element={<DocumentManagement />} />
            <Route path="/document/my" element={<DocumentManagement />} />
            <Route path="/meeting/room" element={<MeetingRoomManagement />} />
            <Route path="/meeting/booking" element={<MeetingBooking />} />
            <Route path="/task/index" element={<TaskManagement />} />
            <Route path="/notice/announcement" element={<AnnouncementManagement />} />
            <Route path="/notice/list" element={<NotificationList />} />
            <Route path="*" element={<NotFound />} />
          </Routes>
        </Content>
      </Layout>
    </Layout>
  );
}
