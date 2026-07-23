import { useEffect, useState, useCallback } from 'react';
import {
  Row, Col, Tree, Button, Modal, Form, Input, InputNumber, Select, TreeSelect,
  Space, Popconfirm, message, Tag, Table, Card, Typography, Spin,
} from 'antd';
import type { TreeProps } from 'antd';
import {
  PlusOutlined, EditOutlined, DeleteOutlined, SafetyCertificateOutlined,
  ApartmentOutlined,
} from '@ant-design/icons';
import { userApi, roleApi, deptApi } from '@/services/api';
import type { SysDept, SysUser } from '@/types/system';
import { toTreeSelectData, findDept } from '@/utils/deptTree';

const ALL_KEY = 'all';

export default function OrgUserManagement() {
  // ---- 部门树状态 ----
  const [depts, setDepts] = useState<SysDept[]>([]);
  const [deptLoading, setDeptLoading] = useState(false);
  const [selectedKey, setSelectedKey] = useState<string | number>(ALL_KEY);
  const [hoverKey, setHoverKey] = useState<string | number | null>(null);
  const [deptModalOpen, setDeptModalOpen] = useState(false);
  const [deptEditing, setDeptEditing] = useState<SysDept | null>(null);
  const [deptForm] = Form.useForm();

  // ---- 人员表状态 ----
  const [data, setData] = useState<SysUser[]>([]);
  const [total, setTotal] = useState(0);
  const [loading, setLoading] = useState(false);
  const [page, setPage] = useState(1);
  const [keyword, setKeyword] = useState('');
  const [userModalOpen, setUserModalOpen] = useState(false);
  const [roleModalOpen, setRoleModalOpen] = useState(false);
  const [editing, setEditing] = useState<SysUser | null>(null);
  const [roles, setRoles] = useState<any[]>([]);
  const [selectedRoleIds, setSelectedRoleIds] = useState<number[]>([]);
  const [currentUserId, setCurrentUserId] = useState<number>(0);
  const [userForm] = Form.useForm();

  // 当前选中的部门 id(数字或 undefined)
  const deptId = selectedKey === ALL_KEY ? undefined : Number(selectedKey);
  const selectedDeptName = selectedKey === ALL_KEY
    ? undefined
    : findDept(depts, Number(selectedKey))?.deptName;

  // ---- 部门数据加载 ----
  const loadDepts = async () => {
    setDeptLoading(true);
    try {
      const res = await deptApi.tree();
      setDepts(res.data || []);
    } finally {
      setDeptLoading(false);
    }
  };

  // ---- 人员数据加载 ----
  const loadData = useCallback(async () => {
    setLoading(true);
    try {
      const res = await userApi.list({
        page, size: 20,
        keyword: keyword || undefined,
        deptId,
        includeChildren: true,
      });
      setData(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } finally {
      setLoading(false);
    }
  }, [page, keyword, deptId]);

  const loadRoles = async () => {
    const res = await roleApi.all();
    setRoles(res.data || []);
  };

  useEffect(() => { loadDepts(); loadRoles(); }, []);
  useEffect(() => { loadData(); }, [loadData]);

  // ============ 部门 CRUD ============
  const handleDeptAdd = (parentId = 0) => {
    setDeptEditing(null);
    deptForm.resetFields();
    deptForm.setFieldsValue({ parentId, status: 1, sort: 0 });
    setDeptModalOpen(true);
  };

  const handleDeptEdit = (record: SysDept) => {
    setDeptEditing(record);
    deptForm.setFieldsValue(record);
    setDeptModalOpen(true);
  };

  const handleDeptDelete = async (id: number) => {
    try {
      await deptApi.delete(id);
      message.success('删除成功');
      // 删除的是当前选中部门,回退到"全部部门"
      if (selectedKey === id) setSelectedKey(ALL_KEY);
      loadDepts();
    } catch (e: any) {
      message.error(e.response?.data?.message || '删除失败,子部门需先删除');
    }
  };

  const handleDeptSubmit = async () => {
    const values = await deptForm.validateFields();
    try {
      if (deptEditing) {
        await deptApi.update(deptEditing.id, values);
        message.success('更新成功');
      } else {
        await deptApi.create(values);
        message.success('创建成功');
      }
      setDeptModalOpen(false);
      loadDepts();
    } catch (e: any) {
      message.error(e.response?.data?.message || '操作失败');
    }
  };

  // ============ 人员 CRUD ============
  const handleUserAdd = () => {
    setEditing(null);
    userForm.resetFields();
    // 默认填入当前选中的部门(若是真实部门)
    userForm.setFieldsValue({ status: 1, deptId, roleIds: [] });
    setUserModalOpen(true);
  };

  const handleUserEdit = async (record: SysUser) => {
    setEditing(record);
    userForm.setFieldsValue({ ...record, password: '' });
    setUserModalOpen(true);
    try {
      const res = await userApi.getRoles(record.id);
      userForm.setFieldsValue({ roleIds: res.data || [] });
    } catch { /* ignore */ }
  };

  const handleUserDelete = async (id: number) => {
    await userApi.delete(id);
    message.success('删除成功');
    loadData();
  };

  const handleUserSubmit = async () => {
    const values = await userForm.validateFields();
    const { roleIds, ...userData } = values;
    if (editing) {
      await userApi.update(editing.id, userData);
      if (roleIds) await userApi.setRoles(editing.id, roleIds);
      message.success('更新成功');
    } else {
      await userApi.create(userData);
      // create 接口不返回 ID,按工号反查后再分配角色(沿用原逻辑)
      if (roleIds && roleIds.length > 0) {
        const listRes = await userApi.list({ page: 1, size: 1, keyword: userData.employeeId });
        const newUser = listRes.data?.records?.[0];
        if (newUser) await userApi.setRoles(newUser.id, roleIds);
      }
      message.success('创建成功');
    }
    setUserModalOpen(false);
    loadData();
  };

  const handleRoleAssign = async (userId: number) => {
    setCurrentUserId(userId);
    const res = await userApi.getRoles(userId);
    setSelectedRoleIds(res.data || []);
    setRoleModalOpen(true);
  };

  const handleRoleSubmit = async () => {
    await userApi.setRoles(currentUserId, selectedRoleIds);
    message.success('角色分配成功');
    setRoleModalOpen(false);
  };

  // ============ 树节点 title 渲染(悬停显示操作) ============
  const renderDeptTitle = (node: SysDept) => (
    <div
      style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', paddingRight: 8 }}
      onMouseEnter={() => setHoverKey(node.id)}
      onMouseLeave={() => setHoverKey(null)}
    >
      <span>{node.deptName}</span>
      {hoverKey === node.id && (
        <Space size={2} onClick={(e) => e.stopPropagation()}>
          <Button size="small" type="text" icon={<PlusOutlined />} title="添加子部门"
            onClick={(e) => { e.stopPropagation(); handleDeptAdd(node.id); }} />
          <Button size="small" type="text" icon={<EditOutlined />} title="编辑"
            onClick={(e) => { e.stopPropagation(); handleDeptEdit(node); }} />
          <Popconfirm title="确定删除？子部门需先删除" onConfirm={() => handleDeptDelete(node.id)}>
            <Button size="small" type="text" danger icon={<DeleteOutlined />} title="删除"
              onClick={(e) => e.stopPropagation()} />
          </Popconfirm>
        </Space>
      )}
    </div>
  );

  // 构造树数据:虚拟"全部部门"根 + 真实部门树
  const treeData: any[] = [
    {
      key: ALL_KEY,
      title: <span><ApartmentOutlined style={{ marginRight: 6 }} />全部部门</span>,
      children: depts.map((n) => ({
        key: n.id,
        title: renderDeptTitle(n),
        children: mapDeptChildren(n),
      })),
    },
  ];

  function mapDeptChildren(node: SysDept): any[] | undefined {
    if (!node.children || node.children.length === 0) return undefined;
    return node.children.map((c) => ({
      key: c.id,
      title: renderDeptTitle(c),
      children: mapDeptChildren(c),
    }));
  }

  const onSelect: TreeProps['onSelect'] = (keys) => {
    const k = keys[0];
    if (k === undefined || k === null) return;
    setSelectedKey(k as string | number);
    setPage(1);
  };

  // ============ 人员表列 ============
  const columns = [
    { title: '工号', dataIndex: 'employeeId', key: 'employeeId', width: 90 },
    { title: '用户名', dataIndex: 'username', key: 'username', width: 120 },
    { title: '真实姓名', dataIndex: 'realName', key: 'realName', width: 120 },
    { title: '邮箱', dataIndex: 'email', key: 'email', width: 200, ellipsis: true },
    { title: '手机号', dataIndex: 'phone', key: 'phone', width: 140 },
    {
      title: '状态', dataIndex: 'status', key: 'status', width: 80,
      render: (v: number) => v === 1 ? <Tag color="green">正常</Tag> : <Tag color="red">禁用</Tag>,
    },
    { title: '创建时间', dataIndex: 'createTime', key: 'createTime', width: 180 },
    {
      title: '操作', key: 'action', width: 260, fixed: 'right' as const,
      render: (_: any, record: SysUser) => (
        <Space>
          <Button type="link" icon={<SafetyCertificateOutlined />} onClick={() => handleRoleAssign(record.id)}>角色</Button>
          <Button type="link" icon={<EditOutlined />} onClick={() => handleUserEdit(record)}>编辑</Button>
          <Popconfirm title="确定删除？" onConfirm={() => handleUserDelete(record.id)}>
            <Button type="link" danger icon={<DeleteOutlined />}>删除</Button>
          </Popconfirm>
        </Space>
      ),
    },
  ];

  return (
    <div style={{ padding: 16 }}>
      <Row gutter={16}>
        {/* 左侧:部门树 */}
        <Col xs={24} lg={7} xl={6}>
          <Card
            size="small"
            title="部门结构"
            extra={<Button size="small" type="primary" icon={<PlusOutlined />} onClick={() => handleDeptAdd(0)}>新增部门</Button>}
            styles={{ body: { padding: '8px 4px', maxHeight: 'calc(100vh - 220px)', overflow: 'auto' } }}
          >
            <Spin spinning={deptLoading}>
              <Tree
                treeData={treeData}
                selectedKeys={[selectedKey]}
                onSelect={onSelect}
                defaultExpandedKeys={[ALL_KEY]}
                blockNode
              />
            </Spin>
          </Card>
        </Col>

        {/* 右侧:人员表 */}
        <Col xs={24} lg={17} xl={18}>
          <Card size="small">
            <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
              <Typography.Title level={5} style={{ margin: 0 }}>
                {selectedDeptName ? `${selectedDeptName} 及下属 人员列表` : '全部人员列表'}
              </Typography.Title>
              <Button type="primary" icon={<PlusOutlined />} onClick={handleUserAdd}>新增用户</Button>
            </div>
            <div style={{ marginBottom: 16 }}>
              <Input.Search
                placeholder="搜索工号/用户名/姓名"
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
              scroll={{ x: 1200 }}
              size="middle"
              pagination={{
                current: page,
                total,
                pageSize: 20,
                showTotal: (t) => `共 ${t} 条`,
                onChange: (p) => setPage(p),
              }}
            />
          </Card>
        </Col>
      </Row>

      {/* 部门新增/编辑 Modal */}
      <Modal
        title={deptEditing ? '编辑部门' : '新增部门'}
        open={deptModalOpen}
        onOk={handleDeptSubmit}
        onCancel={() => setDeptModalOpen(false)}
        destroyOnClose
      >
        <Form form={deptForm} layout="vertical">
          <Form.Item name="parentId" label="上级部门">
            <TreeSelect
              treeData={[{ value: 0, label: '根部门', children: toTreeSelectData(depts) }]}
              allowClear
            />
          </Form.Item>
          <Form.Item name="deptName" label="部门名称" rules={[{ required: true, message: '请输入部门名称' }]}>
            <Input />
          </Form.Item>
          <Form.Item name="sort" label="排序">
            <InputNumber min={0} style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="status" label="状态" rules={[{ required: true }]}>
            <TreeSelect treeData={[{ value: 1, label: '正常' }, { value: 0, label: '停用' }]} />
          </Form.Item>
        </Form>
      </Modal>

      {/* 用户新增/编辑 Modal */}
      <Modal
        title={editing ? '编辑用户' : '新增用户'}
        open={userModalOpen}
        onOk={handleUserSubmit}
        onCancel={() => setUserModalOpen(false)}
        destroyOnClose
      >
        <Form form={userForm} layout="vertical">
          <Form.Item name="employeeId" label="工号" rules={[{ required: true, message: '请输入工号' }, { max: 8, message: '工号不超过8个字符' }]}>
            <Input placeholder="工号（不超过8个字符）" />
          </Form.Item>
          <Form.Item name="username" label="用户名" rules={[{ required: true }]}>
            <Input />
          </Form.Item>
          <Form.Item name="password" label={editing ? '密码（留空不修改）' : '密码'} rules={editing ? [] : [{ required: true, message: '请输入密码' }]}>
            <Input.Password />
          </Form.Item>
          <Form.Item name="realName" label="真实姓名">
            <Input />
          </Form.Item>
          <Form.Item name="email" label="邮箱">
            <Input />
          </Form.Item>
          <Form.Item name="phone" label="手机号">
            <Input />
          </Form.Item>
          <Form.Item name="deptId" label="所属部门">
            <TreeSelect
              treeData={toTreeSelectData(depts)}
              allowClear
              placeholder="选择部门"
            />
          </Form.Item>
          <Form.Item name="roleIds" label="角色">
            <Select
              mode="multiple"
              placeholder="选择角色（可多选）"
              options={roles.map((r: any) => ({ value: r.id, label: r.roleName }))}
            />
          </Form.Item>
          <Form.Item name="status" label="状态">
            <Select options={[{ value: 1, label: '正常' }, { value: 0, label: '禁用' }]} />
          </Form.Item>
          <Form.Item name="remark" label="备注">
            <Input.TextArea rows={2} />
          </Form.Item>
        </Form>
      </Modal>

      {/* 角色分配 Modal */}
      <Modal
        title="分配角色"
        open={roleModalOpen}
        onOk={handleRoleSubmit}
        onCancel={() => setRoleModalOpen(false)}
      >
        <Select
          mode="multiple"
          style={{ width: '100%' }}
          placeholder="选择角色"
          value={selectedRoleIds}
          onChange={setSelectedRoleIds}
          options={roles.map((r: any) => ({ value: r.id, label: r.roleName }))}
        />
      </Modal>
    </div>
  );
}
