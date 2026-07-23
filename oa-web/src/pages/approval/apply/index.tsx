import React, { useState, useEffect } from 'react';
import {
  Card, Table, Button, Modal, Form, Input, Space, Tag, message,
  Tabs, Drawer, Timeline, Descriptions, Empty
} from 'antd';
import { PlusOutlined, EyeOutlined, StopOutlined } from '@ant-design/icons';
import { approvalFormApi, approvalInstanceApi } from '@/services/api';
import FieldRenderer from '@/components/FieldRenderer';
import type { ApprForm, ApprInstance, ApprInstanceDetail, ApprFormField } from '@/types/approval';
import dayjs from 'dayjs';

const ApprovalApply: React.FC = () => {
  const [forms, setForms] = useState<ApprForm[]>([]);
  const [instances, setInstances] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [selectedForm, setSelectedForm] = useState<ApprForm | null>(null);
  const [submitModalVisible, setSubmitModalVisible] = useState(false);
  const [detailDrawerVisible, setDetailDrawerVisible] = useState(false);
  const [detailData, setDetailData] = useState<ApprInstanceDetail | null>(null);
  const [activeTab, setActiveTab] = useState('apply');
  const [myPage, setMyPage] = useState(1);
  const [myTotal, setMyTotal] = useState(0);
  const [form] = Form.useForm();

  useEffect(() => {
    loadForms();
    loadMyInstances();
  }, [myPage]);

  const loadForms = async () => {
    try {
      const res = await approvalFormApi.list();
      setForms(res.data || []);
    } catch (e) {
      console.error(e);
    }
  };

  const loadMyInstances = async () => {
    setLoading(true);
    try {
      const res = await approvalInstanceApi.mine({ page: myPage, size: 10 });
      setInstances(res.data?.records || []);
      setMyTotal(res.data?.total || 0);
    } catch (e) {
      console.error(e);
    }
    setLoading(false);
  };

  const handleSelectForm = (formId: number) => {
    const f = forms.find(f => f.id === formId);
    setSelectedForm(f || null);
    form.resetFields();
    setSubmitModalVisible(true);
  };

  const handleSubmit = async () => {
    if (!selectedForm) return;
    try {
      const values = await form.validateFields();
      setSubmitting(true);
      const formData: Record<string, any> = {};
      for (const [key, val] of Object.entries(values)) {
        if (val && typeof val === 'object' && (val as any).$d) {
          formData[key] = dayjs((val as any).$d).format('YYYY-MM-DD');
        } else if (val !== undefined && val !== null) {
          formData[key] = val;
        }
      }
      await approvalInstanceApi.submit({
        formId: selectedForm.id,
        title: `${selectedForm.formName} - ${formData[selectedForm.formSchema?.fields?.[0]?.key || ''] || ''}`,
        formData,
      });
      message.success('已提交审批');
      setSubmitModalVisible(false);
      loadMyInstances();
    } catch (e) {
      console.error(e);
    }
    setSubmitting(false);
  };

  const handleCancel = async (id: number) => {
    Modal.confirm({
      title: '确定撤回此审批?',
      onOk: async () => {
        try {
          await approvalInstanceApi.cancel(id);
          message.success('已撤回');
          loadMyInstances();
        } catch (e) {
          message.error('撤回失败');
        }
      },
    });
  };

  const handleViewDetail = async (id: number) => {
    try {
      const res = await approvalInstanceApi.detail(id);
      setDetailData(res.data);
      setDetailDrawerVisible(true);
    } catch (e) {
      message.error('获取详情失败');
    }
  };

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

  const instanceColumns = [
    { title: '审批标题', dataIndex: 'title', ellipsis: true },
    {
      title: '状态', dataIndex: 'status', width: 100,
      render: (v: string) => {
        const s = statusMap[v] || { color: 'default', text: v };
        return <Tag color={s.color}>{s.text}</Tag>;
      },
    },
    {
      title: '提交时间', dataIndex: 'createTime', width: 180,
      render: (v: string) => v ? dayjs(v).format('YYYY-MM-DD HH:mm') : '-',
    },
    {
      title: '操作', width: 140,
      render: (_: any, r: any) => (
        <Space>
          <Button type="link" size="small" icon={<EyeOutlined />} onClick={() => handleViewDetail(r.id)}>详情</Button>
          {r.status === 'PENDING' && (
            <Button type="link" size="small" danger icon={<StopOutlined />} onClick={() => handleCancel(r.id)}>撤回</Button>
          )}
        </Space>
      ),
    },
  ];

  const renderFormData = () => {
    if (!detailData?.formData || !detailData?.formSchema) return null;
    return (
      <Descriptions column={2} bordered size="small">
        {detailData.formSchema.map((field: ApprFormField) => {
          const value = detailData.formData?.[field.key];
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
    if (!detailData?.flowNodes || !detailData?.nodeRecords) return null;

    return detailData.flowNodes.map((node, index) => {
      const records = detailData.nodeRecords?.filter((r: any) => r.nodeIndex === index) || [];
      const isCurrentNode = index === detailData.currentNodeIndex;

      return (
        <div key={index} style={{ marginBottom: 16 }}>
          <div style={{ fontWeight: 500, marginBottom: 8, color: isCurrentNode ? '#1890ff' : undefined }}>
            {isCurrentNode && <Tag color="processing">当前</Tag>}
            {node.nodeName}
            <span style={{ color: '#888', marginLeft: 8, fontWeight: 'normal' }}>
              ({node.approverType === 'ROLE' ? `角色: ${node.approverRef}` :
                node.approverType === 'DEPT_LEADER' ? '部门负责人' : '指定员工'})
            </span>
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
      <Tabs activeKey={activeTab} onChange={setActiveTab} items={[
        {
          key: 'apply',
          label: '发起审批',
          children: (
            <Card>
              {forms.length === 0 ? (
                <Empty description="暂无可用审批表单" />
              ) : (
                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(220px, 1fr))', gap: 16 }}>
                  {forms.map(f => (
                    <Card
                      key={f.id}
                      hoverable
                      onClick={() => handleSelectForm(f.id)}
                      style={{ textAlign: 'center' }}
                    >
                      <div style={{ fontSize: 16, fontWeight: 500 }}>{f.formName}</div>
                      <div style={{ color: '#888', marginTop: 8 }}>{f.formType}</div>
                    </Card>
                  ))}
                </div>
              )}
            </Card>
          ),
        },
        {
          key: 'mine',
          label: '我的申请',
          children: (
            <Card>
              <Table
                dataSource={instances}
                columns={instanceColumns}
                rowKey="id"
                loading={loading}
                pagination={{
                  current: myPage,
                  pageSize: 10,
                  total: myTotal,
                  onChange: setMyPage,
                }}
              />
            </Card>
          ),
        },
      ]} />

      <Modal
        title={selectedForm?.formName || '提交审批'}
        open={submitModalVisible}
        onCancel={() => setSubmitModalVisible(false)}
        onOk={handleSubmit}
        confirmLoading={submitting}
        destroyOnClose
        width={600}
      >
        {selectedForm?.formSchema?.fields && (
          <Form form={form} layout="vertical">
            {selectedForm.formSchema.fields.map((field: ApprFormField) => (
              <FieldRenderer key={field.key} field={field} />
            ))}
          </Form>
        )}
      </Modal>

      <Drawer
        title="审批详情"
        open={detailDrawerVisible}
        onClose={() => setDetailDrawerVisible(false)}
        width={600}
      >
        {detailData && (
          <>
            <Descriptions column={1} bordered size="small" style={{ marginBottom: 24 }}>
              <Descriptions.Item label="审批标题">{detailData.title}</Descriptions.Item>
              <Descriptions.Item label="表单类型">{detailData.formName}</Descriptions.Item>
              <Descriptions.Item label="状态">
                <Tag color={statusMap[detailData.status]?.color}>{statusMap[detailData.status]?.text}</Tag>
              </Descriptions.Item>
              <Descriptions.Item label="提交时间">
                {detailData.createTime ? dayjs(detailData.createTime).format('YYYY-MM-DD HH:mm') : '-'}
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

export default ApprovalApply;
