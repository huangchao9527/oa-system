import { useEffect, useState } from 'react';
import { Table, Button, Modal, Form, Input, InputNumber, Select, Tree, Space, Popconfirm, message, Tag } from 'antd';
import { PlusOutlined, EditOutlined, DeleteOutlined, MenuOutlined } from '@ant-design/icons';
import { roleApi, menuApi } from '@/services/api';

export default function RoleManagement() {
  const [data, setData] = useState<any[]>([]);
  const [total, setTotal] = useState(0);
  const [loading, setLoading] = useState(false);
  const [page, setPage] = useState(1);
  const [modalOpen, setModalOpen] = useState(false);
  const [menuModalOpen, setMenuModalOpen] = useState(false);
  const [editing, setEditing] = useState<any>(null);
  const [menuTree, setMenuTree] = useState<any[]>([]);
  const [checkedMenuIds, setCheckedMenuIds] = useState<number[]>([]);
  const [currentRoleId, setCurrentRoleId] = useState<number>(0);
  const [form] = Form.useForm();

  const loadData = async () => {
    setLoading(true);
    try {
      const res = await roleApi.list({ page, size: 20 });
      setData(res.data?.records || []);
      setTotal(res.data?.total || 0);
    } finally {
      setLoading(false);
    }
  };

  const loadMenuTree = async () => {
    const res = await menuApi.allTree();
    setMenuTree(res.data || []);
  };

  useEffect(() => { loadData(); }, [page]);
  useEffect(() => { loadMenuTree(); }, []);

  const handleAdd = () => {
    setEditing(null);
    form.resetFields();
    form.setFieldsValue({ roleSort: 0, dataScope: 'SCOPE_SELF', status: 1 });
    setModalOpen(true);
  };

  const handleEdit = (record: any) => {
    setEditing(record);
    form.setFieldsValue(record);
    setModalOpen(true);
  };

  const handleDelete = async (id: number) => {
    await roleApi.delete(id);
    message.success('删除成功');
    loadData();
  };

  const handleSubmit = async () => {
    const values = await form.validateFields();
    if (editing) {
      await roleApi.update(editing.id, values);
      message.success('更新成功');
    } else {
      await roleApi.create(values);
      message.success('创建成功');
    }
    setModalOpen(false);
    loadData();
  };

  const handleMenuConfig = async (roleId: number) => {
    setCurrentRoleId(roleId);
    const res = await roleApi.getMenus(roleId);
    setCheckedMenuIds(res.data || []);
    setMenuModalOpen(true);
  };

  const handleMenuSubmit = async () => {
    // Collect all checked and half-checked keys (half = parent that has some children checked)
    const allChecked = [...checkedMenuIds];
    await roleApi.setMenus(currentRoleId, allChecked);
    message.success('权限配置成功');
    setMenuModalOpen(false);
  };

  const onCheck = (checked: any) => {
    setCheckedMenuIds(checked as number[]);
  };

  const dataScopeOptions = [
    { value: 'SCOPE_ALL', label: '全部数据' },
    { value: 'SCOPE_COMPANY', label: '本公司数据' },
    { value: 'SCOPE_DEPT_AND_CHILD', label: '本部门及子部门' },
    { value: 'SCOPE_DEPT', label: '仅本部门' },
    { value: 'SCOPE_SELF', label: '仅本人' },
  ];

  const columns = [
    { title: '角色名称', dataIndex: 'roleName', key: 'roleName', width: 130 },
    { title: '角色标识', dataIndex: 'roleKey', key: 'roleKey', width: 150 },
    { title: '排序', dataIndex: 'roleSort', key: 'roleSort', width: 80 },
    {
      title: '数据范围', dataIndex: 'dataScope', key: 'dataScope', width: 180,
      render: (v: string) => {
        const m: Record<string, string> = { SCOPE_ALL: '全部数据', SCOPE_COMPANY: '本公司', SCOPE_DEPT_AND_CHILD: '部门及子部门', SCOPE_DEPT: '仅本部门', SCOPE_SELF: '仅本人' };
        return <Tag>{m[v] || v}</Tag>;
      },
    },
    {
      title: '状态', dataIndex: 'status', key: 'status', width: 70,
      render: (v: number) => v === 1 ? <Tag color="green">正常</Tag> : <Tag color="red">停用</Tag>,
    },
    {
      title: '操作', key: 'action', width: 240, fixed: 'right' as const,
      render: (_: any, record: any) => (
        <Space>
          <Button type="link" icon={<MenuOutlined />} onClick={() => handleMenuConfig(record.id)}>权限</Button>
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
        <h2 style={{ margin: 0 }}>角色管理</h2>
        <Button type="primary" icon={<PlusOutlined />} onClick={handleAdd}>新增角色</Button>
      </div>
      <Table
        columns={columns}
        dataSource={data}
        loading={loading}
        rowKey="id"
        scroll={{ x: 1000 }}
        pagination={{
          current: page,
          total,
          pageSize: 20,
          showTotal: (t) => `共 ${t} 条`,
          onChange: (p) => setPage(p),
        }}
      />

      <Modal
        title={editing ? '编辑角色' : '新增角色'}
        open={modalOpen}
        onOk={handleSubmit}
        onCancel={() => setModalOpen(false)}
        destroyOnClose
      >
        <Form form={form} layout="vertical">
          <Form.Item name="roleName" label="角色名称" rules={[{ required: true }]}>
            <Input />
          </Form.Item>
          <Form.Item name="roleKey" label="角色标识" rules={[{ required: true }]}>
            <Input />
          </Form.Item>
          <Form.Item name="roleSort" label="排序">
            <InputNumber min={0} style={{ width: '100%' }} />
          </Form.Item>
          <Form.Item name="dataScope" label="数据范围">
            <Select options={dataScopeOptions} />
          </Form.Item>
          <Form.Item name="status" label="状态">
            <Select options={[{ value: 1, label: '正常' }, { value: 0, label: '停用' }]} />
          </Form.Item>
          <Form.Item name="remark" label="备注">
            <Input.TextArea rows={2} />
          </Form.Item>
        </Form>
      </Modal>

      <Modal
        title="菜单权限配置"
        open={menuModalOpen}
        onOk={handleMenuSubmit}
        onCancel={() => setMenuModalOpen(false)}
        width={500}
      >
        <Tree
          checkable
          defaultExpandAll
          checkedKeys={checkedMenuIds}
          onCheck={onCheck}
          fieldNames={{ title: 'menuName', key: 'id', children: 'children' }}
          treeData={menuTree}
        />
      </Modal>
    </div>
  );
}
