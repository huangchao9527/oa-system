import { useEffect, useState, useCallback } from 'react';
import { Table, Button, Modal, Form, Input, Select, TreeSelect, Space, Popconfirm, message, Tag } from 'antd';
import { PlusOutlined, EditOutlined, DeleteOutlined, SafetyCertificateOutlined } from '@ant-design/icons';
import { userApi, roleApi, deptApi } from '@/services/api';

export default function UserManagement() {
  const [data, setData] = useState<any[]>([]);
  const [total, setTotal] = useState(0);
  const [loading, setLoading] = useState(false);
  const [page, setPage] = useState(1);
  const [keyword, setKeyword] = useState('');
  const [deptId, setDeptId] = useState<number | undefined>();
  const [modalOpen, setModalOpen] = useState(false);
  const [roleModalOpen, setRoleModalOpen] = useState(false);
  const [editing, setEditing] = useState<any>(null);
  const [depts, setDepts] = useState<any[]>([]);
  const [roles, setRoles] = useState<any[]>([]);
  const [selectedRoleIds, setSelectedRoleIds] = useState<number[]>([]);
  const [currentUserId, setCurrentUserId] = useState<number>(0);
  const [form] = Form.useForm();

  const loadData = useCallback(async () => {
    setLoading(true);
    try {
      const res = await userApi.list({ page, size: 20, keyword: keyword || undefined, deptId });
      setData(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } finally {
      setLoading(false);
    }
  }, [page, keyword, deptId]);

  const loadDepts = async () => {
    const res = await deptApi.tree();
    setDepts(res.data || []);
  };

  const loadRoles = async () => {
    const res = await roleApi.all();
    setRoles(res.data || []);
  };

  useEffect(() => { loadData(); }, [loadData]);
  useEffect(() => { loadDepts(); loadRoles(); }, []);

  const deptTreeData = (nodes: any[]): any[] =>
    nodes.map(n => ({ value: n.id, label: n.deptName, children: n.children ? deptTreeData(n.children) : undefined }));

  const handleAdd = () => {
    setEditing(null);
    form.resetFields();
    form.setFieldsValue({ status: 1, deptId: undefined, roleIds: [] });
    setModalOpen(true);
  };

  const handleEdit = async (record: any) => {
    setEditing(record);
    form.setFieldsValue({ ...record, password: '' });
    setModalOpen(true);
    // 加载当前用户的角色
    try {
      const res = await userApi.getRoles(record.id);
      form.setFieldsValue({ roleIds: res.data || [] });
    } catch { /* ignore */ }
  };

  const handleDelete = async (id: number) => {
    await userApi.delete(id);
    message.success('删除成功');
    loadData();
  };

  const handleSubmit = async () => {
    const values = await form.validateFields();
    const { roleIds, ...userData } = values;
    if (editing) {
      await userApi.update(editing.id, userData);
      if (roleIds) {
        await userApi.setRoles(editing.id, roleIds);
      }
      message.success('更新成功');
    } else {
      await userApi.create(userData);
      // 创建后需要获取新用户ID来设置角色
      // 由于create接口不返回ID，重新查询列表获取最新用户
      if (roleIds && roleIds.length > 0) {
        const listRes = await userApi.list({ page: 1, size: 1, keyword: userData.employeeId });
        const newUser = listRes.data?.records?.[0];
        if (newUser) {
          await userApi.setRoles(newUser.id, roleIds);
        }
      }
      message.success('创建成功');
    }
    setModalOpen(false);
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
    {
      title: '创建时间', dataIndex: 'createTime', key: 'createTime', width: 180,
    },
    {
      title: '操作', key: 'action', width: 260, fixed: 'right' as const,
      render: (_: any, record: any) => (
        <Space>
          <Button type="link" icon={<SafetyCertificateOutlined />} onClick={() => handleRoleAssign(record.id)}>角色</Button>
          <Button type="link" icon={<EditOutlined />} onClick={() => handleEdit(record)}>编辑</Button>
          <Popconfirm title="确定删除？" onConfirm={() => handleDelete(record.id)}>
            <Button type="link" danger icon={<DeleteOutlined />}>删除</Button>
          </Popconfirm>
        </Space>
      ),
    },
  ];

  return (
    <div style={{ padding: 24, background: '#fff', borderRadius: 8 }}>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between' }}>
        <h2 style={{ margin: 0 }}>用户管理</h2>
        <Button type="primary" icon={<PlusOutlined />} onClick={handleAdd}>新增用户</Button>
      </div>
      <div style={{ marginBottom: 16, display: 'flex', gap: 12 }}>
        <Input.Search
          placeholder="搜索工号/用户名/姓名"
          allowClear
          style={{ width: 300 }}
          onSearch={(v) => { setKeyword(v); setPage(1); }}
        />
        <TreeSelect
          placeholder="按部门筛选"
          allowClear
          treeData={deptTreeData(depts)}
          style={{ width: 250 }}
          onChange={(v) => { setDeptId(v); setPage(1); }}
        />
      </div>
      <Table
        columns={columns}
        dataSource={data}
        loading={loading}
        rowKey="id"
        scroll={{ x: 1200 }}
        pagination={{
          current: page,
          total,
          pageSize: 20,
          showTotal: (t) => `共 ${t} 条`,
          onChange: (p) => setPage(p),
        }}
      />

      <Modal
        title={editing ? '编辑用户' : '新增用户'}
        open={modalOpen}
        onOk={handleSubmit}
        onCancel={() => setModalOpen(false)}
        destroyOnClose
      >
        <Form form={form} layout="vertical">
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
              treeData={deptTreeData(depts)}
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
