import { useEffect, useState } from 'react';
import { Table, Button, Modal, Form, Input, InputNumber, TreeSelect, Space, Popconfirm, message } from 'antd';
import { PlusOutlined, EditOutlined, DeleteOutlined } from '@ant-design/icons';
import { deptApi } from '@/services/api';

interface DeptItem {
  id: number;
  parentId: number;
  deptName: string;
  sort: number;
  leaderId: number;
  status: number;
  children?: DeptItem[];
}

export default function DeptManagement() {
  const [data, setData] = useState<DeptItem[]>([]);
  const [loading, setLoading] = useState(false);
  const [modalOpen, setModalOpen] = useState(false);
  const [editing, setEditing] = useState<DeptItem | null>(null);
  const [form] = Form.useForm();

  const loadData = async () => {
    setLoading(true);
    try {
      const res = await deptApi.tree();
      setData(res.data || []);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => { loadData(); }, []);

  const handleAdd = (parentId = 0) => {
    setEditing(null);
    form.resetFields();
    form.setFieldsValue({ parentId, status: 1, sort: 0 });
    setModalOpen(true);
  };

  const handleEdit = (record: DeptItem) => {
    setEditing(record);
    form.setFieldsValue(record);
    setModalOpen(true);
  };

  const handleDelete = async (id: number) => {
    try {
      await deptApi.delete(id);
      message.success('删除成功');
      loadData();
    } catch (e: any) {
      message.error(e.response?.data?.message || '删除失败');
    }
  };

  const handleSubmit = async () => {
    const values = await form.validateFields();
    try {
      if (editing) {
        await deptApi.update(editing.id, values);
        message.success('更新成功');
      } else {
        await deptApi.create(values);
        message.success('创建成功');
      }
      setModalOpen(false);
      loadData();
    } catch (e: any) {
      message.error(e.response?.data?.message || '操作失败');
    }
  };

  const columns = [
    { title: '部门名称', dataIndex: 'deptName', key: 'deptName' },
    { title: '排序', dataIndex: 'sort', key: 'sort', width: 80 },
    { title: '状态', dataIndex: 'status', key: 'status', width: 80, render: (v: number) => v === 1 ? '正常' : '停用' },
    {
      title: '操作', key: 'action', width: 200,
      render: (_: any, record: DeptItem) => (
        <Space>
          <Button type="link" icon={<PlusOutlined />} onClick={() => handleAdd(record.id)}>添加子部门</Button>
          <Button type="link" icon={<EditOutlined />} onClick={() => handleEdit(record)}>编辑</Button>
          <Popconfirm title="确定删除？子部门需先删除" onConfirm={() => handleDelete(record.id)}>
            <Button type="link" danger icon={<DeleteOutlined />}>删除</Button>
          </Popconfirm>
        </Space>
      ),
    },
  ];

  // Transform tree data for TreeSelect (add value field)
  const treeSelectData = (nodes: DeptItem[]): any[] =>
    nodes.map(n => ({ value: n.id, label: n.deptName, children: n.children ? treeSelectData(n.children) : undefined }));

  return (
    <div style={{ padding: 24, background: '#fff', borderRadius: 8 }}>
      <div style={{ marginBottom: 16, display: 'flex', justifyContent: 'space-between' }}>
        <h2 style={{ margin: 0 }}>部门管理</h2>
        <Button type="primary" icon={<PlusOutlined />} onClick={() => handleAdd(0)}>新增部门</Button>
      </div>
      <Table
        columns={columns}
        dataSource={data}
        loading={loading}
        rowKey="id"
        pagination={false}
        defaultExpandAllRows
      />
      <Modal
        title={editing ? '编辑部门' : '新增部门'}
        open={modalOpen}
        onOk={handleSubmit}
        onCancel={() => setModalOpen(false)}
        destroyOnClose
      >
        <Form form={form} layout="vertical">
          <Form.Item name="parentId" label="上级部门">
            <TreeSelect
              treeData={[{ value: 0, label: '根部门', children: treeSelectData(data) }]}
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
    </div>
  );
}
