/**
 * 审批模块类型定义
 */

/** 表单字段选项 */
export interface FieldOption {
  value: string;
  label: string;
}

/** 表单字段定义 */
export interface ApprFormField {
  key: string;
  label: string;
  type: 'TEXT' | 'NUMBER' | 'DATE' | 'DATE_RANGE' | 'SELECT' | 'TEXTAREA' | 'FILE';
  required: boolean;
  options?: FieldOption[];
  min?: number;
  step?: number;
  maxLength?: number;
}

/** 审批节点定义 */
export interface ApprFlowNode {
  nodeIndex: number;
  nodeName: string;
  approverType: 'ROLE' | 'USER' | 'DEPT_LEADER';
  approverRef?: string;
  approverRefList?: number[];
  multiMode: 'SINGLE' | 'ALL' | 'ANY';
}

/** 发起人范围 */
export interface ApprInitiator {
  roleIds?: number[];
  userIds?: number[];
}

/** 审批表单 */
export interface ApprForm {
  id: number;
  formName: string;
  formKey: string;
  formType: string;
  formSchema?: { fields: ApprFormField[] };
  flowNodes?: { nodes: ApprFlowNode[] };
  initiators?: ApprInitiator;
  status: number;
  createTime?: string;
  updateTime?: string;
}

/** 审批实例 */
export interface ApprInstance {
  id: number;
  formId: number;
  applicantId: number;
  title: string;
  status: 'PENDING' | 'APPROVED' | 'REJECTED' | 'CANCELLED';
  formData?: Record<string, any>;
  currentNodeIndex?: number;
  createTime?: string;
  updateTime?: string;
}

/** 审批节点记录 */
export interface ApprNodeRecord {
  id: number;
  instanceId: number;
  nodeIndex?: number;
  nodeName: string;
  approverId?: number;
  approverName?: string;
  action: 'PENDING' | 'APPROVE' | 'REJECT' | 'SKIPPED';
  comment?: string;
  actionTime?: string;
  createTime?: string;
}

/** 审批实例详情 (含关联数据) */
export interface ApprInstanceDetail extends ApprInstance {
  formName?: string;
  formSchema?: ApprFormField[];    // 详情接口返回扁平数组
  flowNodes?: ApprFlowNode[];      // 详情接口返回扁平数组
  nodeRecords?: ApprNodeRecord[];
  isCurrentApprover?: boolean;
}
