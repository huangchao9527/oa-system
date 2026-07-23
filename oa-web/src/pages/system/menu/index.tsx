import { useEffect, useState } from 'react';
import { Table, Button, Modal, Form, Input, InputNumber, TreeSelect, Select, Space, Popconfirm, message, Tag } from 'antd';
import { PlusOutlined, EditOutlined, DeleteOutlined } from '@ant-design/icons';
import { menuApi } from '@/services/api';

const menuTypeOptions = [
  { value: 'M', label: '目录' },
  { value: 'C', label: '菜单' },
  { value: 'B', label: '按钮' },
];

export default function MenuManagement() {
  const [data, setData] = useState<any[]>([]);
  const [allMenus, setAllMenus] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState<any>(null);
  const [form] = Form.useForm();

  const loadData = async () => {
    setLoading(true);
    try {
      const res = await menuApi.tree();
      setData(res.data || []);
    } finally {
      setLoading(false);
    }
  };

  const loadAll = async () => {
    const res = await menuApi.list();
    setAllMenus(res.data || []);
  };

  useEffect(() => { loadData(); loadAll(); }, []);

  const handleAdd = (parentId = 0) => {
    setEditing(null);
    form.resetFields();
    form.setFieldsValue({ parentId, menuType: 'C', sort: 0, visible: 1, status: 1 });
    setModalOpen(true);
  };

  const handleEdit = (record: any) => {
    setEditing(record);
    form.setFieldsValue(record);
    setModalOpen(true);
  };

  const handleDelete = async (id: number) => {
    await menuApi.delete(id);
    message.success('删除成功');
    loadData();
    loadAll();
  };

  const handleSubmit = async () => {
    const values = await form.validateFields();
    if (editing) {
      await menuApi.update(editing.id, values);
      message.success('更新成功');
    } else {
      await menuApi.create(values);
      message.success('创建成功');
    }
    setModalOpen(false);
    loadData();
    loadAll();
  };

  const treeSelectData = (nodes: any[]): any[] =>
    nodes.map(n => ({ value: n.id, label: n.menuName, children: n.children ? treeSelectData(n.children) : undefined }));

  const columns = [
    { title: '菜单名称', dataIndex: 'menuName', key: 'menuName', width: 180 },
    {
      title: '类型', dataIndex: 'menuType', key: 'menuType', width: 70,
      render: (v: string) => {
        const m: Record<string, string> = { M: '目录', C: '菜单', B: '按钮' };
        const c: Record<string, string> = { M: 'blue', C: 'green', B: 'orange' };
        return <Tag color={c[v]}>{m[v] || v}</Tag>;
      },
    },
    { title: '路由路径', dataIndex: 'path', key: 'path', width: 150, ellipsis: true },
    { title: '权限标识', dataIndex: 'perms', key: 'perms', width: 160, ellipsis: true },
    { title: '图标', dataIndex: 'icon', key: 'icon', width: 150, ellipsis: true },
    { title: '排序', dataIndex: 'sort', key: 'sort', width: 60 },
    {
      title: '状态', dataIndex: 'status', key: 'status', width: 70,
      render: (v: number) => v === 1 ? <Tag color="green">正常</Tag> : <Tag color="red">停用</Tag>,
    },
    {
      title: '操作', key: 'action', width: 220, fixed: 'right' as const,
      render: (_: any, record: any) => (
        <Space>
          {record.menuType !== 'B' && (
            <Button type="link" icon={<PlusOutlined />} onClick={() => handleAdd(record.id)}>添加</Button>
          )}
          <Button type="link" icon={<EditOutlined />} onClick={() => handleEdit(record)}>编辑</Button>
          <Popconfirm title="确定删除？子菜单需先删除" onConfirm={() => handleDelete(record.id)}>
            <Button type="link" danger icon={<DeleteOutlined />}>删除</Button>
          </Popconfirm>
        </Space>
      ),
    },
  ];

  return (
    <div style={{ padding: 24, background: '#fff', borderRadius: 8 }}>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between' }}>
        <h2 style={{ margin: 0 }}>菜单管理</h2>
        <Button type="primary" icon={<PlusOutlined />} onClick={() => handleAdd(0)}>新增菜单</Button>
      </div>
      <Table
        columns={columns}
        dataSource={data}
        loading={loading}
        rowKey="id"
        pagination={false}
        defaultExpandAllRows
        scroll={{ x: 1100 }}
      />

      <Modal
        title={editing ? '编辑菜单' : '新增菜单'}
        open={modalOpen}
        onOk={handleSubmit}
        onCancel={() => setModalOpen(false)}
        destroyOnClose
        width={600}
      >
        <Form form={form} layout="vertical">
          <Form.Item name="parentId" label="上级菜单">
            <TreeSelect
              treeData={[{ value: 0, label: '根菜单', children: treeSelectData(allMenus) }]}
              allowClear
            />
          </Form.Item>
          <Form.Item name="menuType" label="菜单类型" rules={[{ required: true }]}>
            <Select options={menuTypeOptions} />
          </Form.Item>
          <Form.Item name="menuName" label="菜单名称" rules={[{ required: true }]}>
            <Input />
          </Form.Item>
          <Form.Item name="path" label="路由路径">
            <Input />
          </Form.Item>
          <Form.Item name="component" label="组件路径">
            <Input />
          </Form.Item>
          <Form.Item name="perms" label="权限标识">
            <Input />
          </Form.Item>
          <Form.Item name="icon" label="图标名称">
            <Input placeholder="如: UserOutlined" />
          </Form.Item>
          <div style={{ display: 'flex', gap: 12 }}>
            <Form.Item name="sort" label="排序" style={{ flex: 1 }}>
              <InputNumber min={0} style={{ width: '100%' }} />
            </Form.Item>
            <Form.Item name="visible" label="显示" style={{ flex: 1 }}>
              <Select options={[{ value: 1, label: '显示' }, { value: 0, label: '隐藏' }]} />
            </Form.Item>
            <Form.Item name="status" label="状态" style={{ flex: 1 }}>
              <Select options={[{ value: 1, label: '正常' }, { value: 0, label: '停用' }]} />
            </Form.Item>
          </div>
        </Form>
      </Modal>
    </div>
  );
}
