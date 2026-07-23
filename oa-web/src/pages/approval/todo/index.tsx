import React, { useState, useEffect, useCallback } from 'react';
import {
  Card, Table, Tag, Button, Modal, Input, message, Tabs,
  Drawer, Timeline, Descriptions
} from 'antd';
import { approvalTaskApi, approvalInstanceApi } from '@/services/api';
import type { ApprInstanceDetail, ApprFormField } from '@/types/approval';
import dayjs from 'dayjs';

const { TextArea } = Input;

const statusMap: Record<string, { color: string; text: string }> = {
  PENDING: { color: 'processing', text: '审批中' },
  APPROVED: { color: 'success', text: '已通过' },
  REJECTED: { color: 'error', text: '已驳回' },
  CANCELLED: { color: 'default', text: '已撤回' },
};

const actionMap: Record<string, { color: string; text: string }> = {
  PENDING: { color: 'processing', text: '待审批' },
  APPROVE: { color: 'success', text: '已通过' },
  REJECT: { color: 'error', text: '已驳回' },
  SKIPPED: { color: 'default', text: '已跳过' },
};

const ApprovalTodo: React.FC = () => {
  const [todoData, setTodoData] = useState<any[]>([]);
  const [todoLoading, setTodoLoading] = useState(false);
  const [todoPage, setTodoPage] = useState(1);
  const [todoTotal, setTodoTotal] = useState(0);
  const [doneData, setDoneData] = useState<any[]>([]);
  const [doneLoading, setDoneLoading] = useState(false);
  const [donePage, setDonePage] = useState(1);
  const [doneTotal, setDoneTotal] = useState(0);
  const [activeTab, setActiveTab] = useState('todo');
  const [modalVisible, setModalVisible] = useState(false);
  const [modalAction, setModalAction] = useState<'APPROVE' | 'REJECT'>('APPROVE');
  const [currentId, setCurrentId] = useState<number | null>(null);
  const [comment, setComment] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [detailVisible, setDetailVisible] = useState(false);
  const [detail, setDetail] = useState<ApprInstanceDetail | null>(null);

  const loadTodo = useCallback(async () => {
    setTodoLoading(true);
    try {
      const res = await approvalTaskApi.todo({ page: todoPage, size: 10 });
      setTodoData(res.data?.records || []);
      setTodoTotal(res.data?.total || 0);
    } catch (e) {
      console.error(e);
    }
    setTodoLoading(false);
  }, [todoPage]);

  const loadDone = useCallback(async () => {
    setDoneLoading(true);
    try {
      const res = await approvalTaskApi.done({ page: donePage, size: 10 });
      setDoneData(res.data?.records || []);
      setDoneTotal(res.data?.total || 0);
    } catch (e) {
      console.error(e);
    }
    setDoneLoading(false);
  }, [donePage]);

  useEffect(() => {
    if (activeTab === 'todo') loadTodo();
    else loadDone();
  }, [activeTab, loadTodo, loadDone]);

  const handleAction = (id: number, action: 'APPROVE' | 'REJECT') => {
    setCurrentId(id);
    setModalAction(action);
    setComment('');
    setModalVisible(true);
  };

  const handleConfirmAction = async () => {
    if (!currentId) return;
    setSubmitting(true);
    try {
      if (modalAction === 'APPROVE') {
        await approvalTaskApi.approve(currentId, { comment });
        message.success('已通过');
      } else {
        await approvalTaskApi.reject(currentId, { comment });
        message.success('已驳回');
      }
      setModalVisible(false);
      loadTodo();
    } catch (e: any) {
      message.error(e?.message || '操作失败');
    }
    setSubmitting(false);
  };

  const handleViewDetail = async (id: number) => {
    try {
      const res = await approvalInstanceApi.detail(id);
      setDetail(res.data);
      setDetailDrawerVisibleTrue();
    } catch (e) {
      message.error('获取详情失败');
    }
  };

  const setDetailDrawerVisibleTrue = () => setDetailVisible(true);

  const todoColumns = [
    { title: '审批标题', dataIndex: 'title', ellipsis: true },
    { title: '表单类型', dataIndex: 'formName', width: 120 },
    { title: '当前节点', dataIndex: 'currentNodeName', width: 120 },
    {
      title: '提交时间', dataIndex: 'createTime', width: 180,
      render: (v: string) => v ? dayjs(v).format('YYYY-MM-DD HH:mm') : '-',
    },
    {
      title: '操作', width: 200,
      render: (_: any, r: any) => (
        <span>
          <Button type="link" size="small" onClick={() => handleViewDetail(r.id)}>详情</Button>
          <Button type="link" size="small" style={{ color: '#52c41a' }} onClick={() => handleAction(r.id, 'APPROVE')}>通过</Button>
          <Button type="link" size="small" danger onClick={() => handleAction(r.id, 'REJECT')}>驳回</Button>
        </span>
      ),
    },
  ];

  const doneColumns = [
    { title: '审批标题', dataIndex: 'title', ellipsis: true },
    { title: '表单类型', dataIndex: 'formName', width: 120 },
    {
      title: '我的操作', dataIndex: 'myAction', width: 100,
      render: (v: string) => <Tag color={actionMap[v]?.color}>{actionMap[v]?.text || v}</Tag>,
    },
    { title: '审批意见', dataIndex: 'myComment', ellipsis: true },
    {
      title: '实例状态', dataIndex: 'status', width: 100,
      render: (v: string) => <Tag color={statusMap[v]?.color}>{statusMap[v]?.text || v}</Tag>,
    },
    {
      title: '处理时间', dataIndex: 'actionTime', width: 180,
      render: (v: string) => v ? dayjs(v).format('YYYY-MM-DD HH:mm') : '-',
    },
    {
      title: '操作', width: 80,
      render: (_: any, r: any) => (
        <Button type="link" size="small" onClick={() => handleViewDetail(r.id)}>详情</Button>
      ),
    },
  ];

  const renderFormData = () => {
    if (!detail?.formData || !detail?.formSchema) return null;
    return (
      <Descriptions column={2} bordered size="small">
        {detail.formSchema.map((field: ApprFormField) => {
          const value = detail.formData?.[field.key];
          let displayValue: any = value;
          if (field.type === 'SELECT' && field.options) {
            const opt = field.options.find(o => o.value === value);
            displayValue = opt ? opt.label : value;
          }
          return (
            <Descriptions.Item key={field.key} label={field.label}>
              {displayValue?.toString() || '-'}
            </Descriptions.Item>
          );
        })}
      </Descriptions>
    );
  };

  const renderTimeline = () => {
    if (!detail?.flowNodes || !detail?.nodeRecords) return null;

    return detail.flowNodes.map((node, index) => {
      const records = detail.nodeRecords?.filter((r: any) => r.nodeIndex === index) || [];
      const isCurrentNode = index === detail.currentNodeIndex;

      return (
        <div key={index} style={{ marginBottom: 16 }}>
          <div style={{ fontWeight: 500, marginBottom: 8, color: isCurrentNode ? '#1890ff' : undefined }}>
            {isCurrentNode && <Tag color="processing">当前</Tag>}
            {node.nodeName}
          </div>
          {records.length > 0 ? (
            <Timeline
              items={records.map((r: any) => ({
                color: r.action === 'APPROVE' ? 'green' : r.action === 'REJECT' ? 'red' : r.action === 'PENDING' ? 'blue' : 'gray',
                children: (
                  <div>
                    <span>{r.approverName || `用户${r.approverId}`}</span>
                    <Tag color={actionMap[r.action]?.color || 'default'} style={{ marginLeft: 8 }}>
                      {actionMap[r.action]?.text || r.action}
                    </Tag>
                    {r.comment && <div style={{ color: '#666' }}>意见: {r.comment}</div>}
                    {r.actionTime && <div style={{ color: '#999', fontSize: 12 }}>{dayjs(r.actionTime).format('YYYY-MM-DD HH:mm')}</div>}
                  </div>
                ),
              }))}
            />
          ) : (
            <div style={{ color: '#999' }}>暂无审批记录</div>
          )}
        </div>
      );
    });
  };

  return (
    <div style={{ padding: 24 }}>
      <Card>
        <Tabs activeKey={activeTab} onChange={setActiveTab} items={[
          {
            key: 'todo',
            label: `待我审批 (${todoTotal})`,
            children: (
              <Table
                dataSource={todoData}
                columns={todoColumns}
                rowKey="id"
                loading={todoLoading}
                pagination={{
                  current: todoPage,
                  pageSize: 10,
                  total: todoTotal,
                  onChange: setTodoPage,
                }}
              />
            ),
          },
          {
            key: 'done',
            label: '我已处理',
            children: (
              <Table
                dataSource={doneData}
                columns={doneColumns}
                rowKey="id"
                loading={doneLoading}
                pagination={{
                  current: donePage,
                  pageSize: 10,
                  total: doneTotal,
                  onChange: setDonePage,
                }}
              />
            ),
          },
        ]} />
      </Card>

      <Modal
        title={modalAction === 'APPROVE' ? '审批通过' : '驳回'}
        open={modalVisible}
        onCancel={() => setModalVisible(false)}
        onOk={handleConfirmAction}
        confirmLoading={submitting}
      >
        <TextArea
          rows={3}
          placeholder={modalAction === 'APPROVE' ? '审批意见(选填)' : '驳回理由'}
          value={comment}
          onChange={e => setComment(e.target.value)}
        />
      </Modal>

      <Drawer
        title="审批详情"
        open={detailVisible}
        onClose={() => setDetailVisible(false)}
        width={600}
      >
        {detail && (
          <>
            <Descriptions column={1} bordered size="small" style={{ marginBottom: 24 }}>
              <Descriptions.Item label="审批标题">{detail.title}</Descriptions.Item>
              <Descriptions.Item label="表单类型">{detail.formName}</Descriptions.Item>
              <Descriptions.Item label="状态">
                <Tag color={statusMap[detail.status]?.color}>{statusMap[detail.status]?.text}</Tag>
              </Descriptions.Item>
              <Descriptions.Item label="提交时间">
                {detail.createTime ? dayjs(detail.createTime).format('YYYY-MM-DD HH:mm') : '-'}
              </Descriptions.Item>
            </Descriptions>

            <div style={{ fontWeight: 500, marginBottom: 8 }}>申请内容</div>
            {renderFormData()}

            <div style={{ fontWeight: 500, marginTop: 24, marginBottom: 8 }}>审批流程</div>
            {renderTimeline()}
          </>
        )}
      </Drawer>
    </div>
  );
};

export default ApprovalTodo;
