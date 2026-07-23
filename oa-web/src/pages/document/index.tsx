import { useState, useEffect } from 'react';
import { Card, Tree, Table, Button, Space, Modal, Form, Input, message, Breadcrumb, Upload } from 'antd';
import { FolderOutlined, FileOutlined, PlusOutlined, DeleteOutlined, HomeOutlined } from '@ant-design/icons';
import { docDirectoryApi, docFileApi } from '@/services/api';

export default function DocumentManagement() {
  const [dirs, setDirs] = useState<any[]>([]);
  const [files, setFiles] = useState<any[]>([]);
  const [filesLoading, setFilesLoading] = useState(false);
  const [selectedDir, setSelectedDir] = useState<any>(null);
  const [dirModalVisible, setDirModalVisible] = useState(false);
  const [dirForm] = Form.useForm();

  useEffect(() => { loadDirs(); }, []);

  const loadDirs = async () => {
    try {
      const res = await docDirectoryApi.list();
      setDirs(res.data || []);
    } catch (e) { /* ignore */ }
  };

  const loadFiles = async (dirId: number) => {
    setFilesLoading(true);
    try {
      const res = await docFileApi.list({ dirId, size: 100 });
      setFiles(res.data?.records || []);
    } catch (e) { /* ignore */ }
    setFilesLoading(false);
  };

  const handleSelectDir = (keys: any[]) => {
    if (keys.length > 0) {
      const dirId = keys[0];
      setSelectedDir(dirId);
      loadFiles(dirId);
    }
  };

  const handleCreateDir = async () => {
    try {
      const values = await dirForm.validateFields();
      await docDirectoryApi.create({ ...values, parentId: selectedDir || 0 });
      message.success('目录已创建');
      setDirModalVisible(false);
      dirForm.resetFields();
      loadDirs();
    } catch (e) { /* ignore */ }
  };

  const handleDeleteDir = async (id: number) => {
    await docDirectoryApi.delete(id);
    message.success('已删除');
    loadDirs();
    if (selectedDir === id) { setSelectedDir(null); setFiles([]); }
  };

  const handleDeleteFile = async (id: number) => {
    await docFileApi.delete(id);
    message.success('已删除');
    if (selectedDir) loadFiles(selectedDir);
  };

  const buildTreeData = (list: any[], parentId: number = 0): any[] => {
    return list.filter(d => d.parentId === parentId).map(d => ({
      key: d.id,
      title: d.name,
      icon: <FolderOutlined />,
      children: buildTreeData(list, d.id),
    }));
  };

  const fileColumns = [
    { title: '文件名', dataIndex: 'fileName', key: 'fileName',
      render: (t: string) => <span><FileOutlined style={{ marginRight: 8 }} />{t}</span> },
    { title: '大小', dataIndex: 'fileSize', key: 'fileSize', width: 120,
      render: (s: number) => s ? `${(s / 1024).toFixed(1)} KB` : '-' },
    { title: '类型', dataIndex: 'fileType', key: 'fileType', width: 120 },
    { title: '版本', dataIndex: 'version', key: 'version', width: 80 },
    { title: '操作', key: 'action', width: 100,
      render: (_: any, record: any) => (
        <a onClick={() => handleDeleteFile(record.id)} style={{ color: '#ff4d4f' }}>删除</a>
      ),
    },
  ];

  return (
    <div style={{ display: 'flex', gap: 16 }}>
      <Card title="目录" style={{ width: 280, minHeight: 500 }}
        extra={<Button size="small" icon={<PlusOutlined />} onClick={() => setDirModalVisible(true)} />}>
        {dirs.length > 0 ? (
          <Tree treeData={buildTreeData(dirs)} showIcon onSelect={handleSelectDir}
            defaultExpandAll />
        ) : (
          <p style={{ color: '#999', textAlign: 'center' }}>暂无目录</p>
        )}
      </Card>

      <Card title={selectedDir ? '文件列表' : '请选择目录'} style={{ flex: 1, minHeight: 500 }}>
        {selectedDir ? (
          <Table columns={fileColumns} dataSource={files} rowKey="id" loading={filesLoading}
            pagination={false} size="small" />
        ) : (
          <p style={{ color: '#999', textAlign: 'center', marginTop: 100 }}>请从左侧选择目录查看文件</p>
        )}
      </Card>

      <Modal title="新建目录" open={dirModalVisible} onOk={handleCreateDir}
        onCancel={() => setDirModalVisible(false)}>
        <Form form={dirForm} layout="vertical">
          <Form.Item name="name" label="目录名称" rules={[{ required: true, message: '请输入' }]}>
            <Input placeholder="请输入目录名称" />
          </Form.Item>
          <Form.Item name="type" label="类型" initialValue="SHARED">
            <Input />
          </Form.Item>
        </Form>
      </Modal>
    </div>
  );
}
