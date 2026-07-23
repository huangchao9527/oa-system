import request from './request';

// 认证
export const authApi = {
  login: (data: { username: string; password: string }) =>
    request.post('/auth/login', data),
  refresh: () => request.post('/auth/refresh'),
};

// 用户管理
export const userApi = {
  list: (params: { page?: number; size?: number; keyword?: string; deptId?: number; includeChildren?: boolean }) =>
    request.get('/users', { params }),
  getById: (id: number) => request.get(`/users/${id}`),
  create: (data: any) => request.post('/users', data),
  update: (id: number, data: any) => request.put(`/users/${id}`, data),
  delete: (id: number) => request.delete(`/users/${id}`),
  getRoles: (id: number) => request.get(`/users/${id}/roles`),
  setRoles: (id: number, roleIds: number[]) => request.put(`/users/${id}/roles`, roleIds),
};

// 角色管理
export const roleApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/roles', { params }),
  all: () => request.get('/roles/all'),
  getById: (id: number) => request.get(`/roles/${id}`),
  create: (data: any) => request.post('/roles', data),
  update: (id: number, data: any) => request.put(`/roles/${id}`, data),
  delete: (id: number) => request.delete(`/roles/${id}`),
  getMenus: (id: number) => request.get(`/roles/${id}/menus`),
  setMenus: (id: number, menuIds: number[]) => request.put(`/roles/${id}/menus`, menuIds),
};

// 菜单管理
export const menuApi = {
  tree: () => request.get('/menus/tree'),
  allTree: () => request.get('/menus/tree/all'),
  list: () => request.get('/menus'),
  getById: (id: number) => request.get(`/menus/${id}`),
  create: (data: any) => request.post('/menus', data),
  update: (id: number, data: any) => request.put(`/menus/${id}`, data),
  delete: (id: number) => request.delete(`/menus/${id}`),
};

// 排班管理
export const scheduleApi = {
  list: (params: { page?: number; size?: number; keyword?: string }) =>
    request.get('/schedules', { params }),
  listAll: () => request.get('/schedules/list/all'),
  getById: (id: number) => request.get(`/schedules/${id}`),
  create: (data: any) => request.post('/schedules', data),
  update: (id: number, data: any) => request.put(`/schedules/${id}`, data),
  delete: (id: number) => request.delete(`/schedules/${id}`),
};

// 请假额度
export const leaveQuotaApi = {
  list: (params: { page?: number; size?: number; year?: number }) =>
    request.get('/leave-quotas', { params }),
  getById: (id: number) => request.get(`/leave-quotas/${id}`),
  create: (data: any) => request.post('/leave-quotas', data),
  update: (id: number, data: any) => request.put(`/leave-quotas/${id}`, data),
  delete: (id: number) => request.delete(`/leave-quotas/${id}`),
};

// 打卡管理
export const clockApi = {
  list: (params: { page?: number; size?: number; userId?: number }) =>
    request.get('/clock-records', { params }),
  clockIn: () => request.post('/clock-records/clock-in'),
  clockOut: () => request.post('/clock-records/clock-out'),
  today: () => request.get('/clock-records/today'),
};

// 考勤统计
export const attendanceStatsApi = {
  daily: (params: { startDate: string; endDate: string; deptId?: number }) =>
    request.get('/attendance-stats/daily', { params }),
  monthly: (params: { year: number; month: number; deptId?: number }) =>
    request.get('/attendance-stats/monthly', { params }),
  summary: (params: { startDate: string; endDate: string; deptId?: number }) =>
    request.get('/attendance-stats/summary', { params }),
};

// 部门管理
export const deptApi = {
  tree: () => request.get('/depts/tree'),
  list: () => request.get('/depts'),
  getById: (id: number) => request.get(`/depts/${id}`),
  create: (data: any) => request.post('/depts', data),
  update: (id: number, data: any) => request.put(`/depts/${id}`, data),
  delete: (id: number) => request.delete(`/depts/${id}`),
};

// ==================== 审批相关 ====================

// 请假申请
export const leaveApplyApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/approvals/leaves', { params }),
  getById: (id: number) => request.get(`/approvals/leaves/${id}`),
  create: (data: any) => request.post('/approvals/leaves', data),
  cancel: (id: number) => request.delete(`/approvals/leaves/${id}`),
};

// 报销申请
export const expenseApplyApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/approvals/expenses', { params }),
  getById: (id: number) => request.get(`/approvals/expenses/${id}`),
  create: (data: any) => request.post('/approvals/expenses', data),
  cancel: (id: number) => request.delete(`/approvals/expenses/${id}`),
};

// 出差申请
export const travelApplyApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/approvals/travels', { params }),
  getById: (id: number) => request.get(`/approvals/travels/${id}`),
  create: (data: any) => request.post('/approvals/travels', data),
  cancel: (id: number) => request.delete(`/approvals/travels/${id}`),
};

// 用章申请
export const sealApplyApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/approvals/seals', { params }),
  getById: (id: number) => request.get(`/approvals/seals/${id}`),
  create: (data: any) => request.post('/approvals/seals', data),
  cancel: (id: number) => request.delete(`/approvals/seals/${id}`),
};

// 加班申请
export const overtimeApplyApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/approvals/overtimes', { params }),
  getById: (id: number) => request.get(`/approvals/overtimes/${id}`),
  create: (data: any) => request.post('/approvals/overtimes', data),
  cancel: (id: number) => request.delete(`/approvals/overtimes/${id}`),
};

// 采购申请
export const purchaseApplyApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/approvals/purchases', { params }),
  getById: (id: number) => request.get(`/approvals/purchases/${id}`),
  create: (data: any) => request.post('/approvals/purchases', data),
  cancel: (id: number) => request.delete(`/approvals/purchases/${id}`),
};

// 审批任务（通用）
export const approvalTaskApi = {
  todo: (params: { page?: number; size?: number }) =>
    request.get('/approvals/instances/todo', { params }),
  detail: (id: number) => request.get(`/approvals/instances/${id}`),
  approve: (id: number, data: { comment: string }) =>
    request.post(`/approvals/instances/${id}/approve`, data),
  reject: (id: number, data: { comment: string }) =>
    request.post(`/approvals/instances/${id}/reject`, data),
  done: (params: { page?: number; size?: number }) =>
    request.get('/approvals/instances/done', { params }),
};

// 审批表单管理 (超管)
export const approvalFormApi = {
  list: () => request.get('/approvals/forms'),
  listAll: () => request.get('/approvals/forms/all'),
  getById: (id: number) => request.get(`/approvals/forms/${id}`),
  create: (data: any) => request.post('/approvals/forms', data),
  update: (id: number, data: any) => request.put(`/approvals/forms/${id}`, data),
  delete: (id: number) => request.delete(`/approvals/forms/${id}`),
};

// 审批实例 (通用提交/撤回/我的申请)
export const approvalInstanceApi = {
  submit: (data: { formId: number; title: string; formData: Record<string, any> }) =>
    request.post('/approvals/instances', data),
  mine: (params: { page?: number; size?: number; formId?: number; status?: string }) =>
    request.get('/approvals/instances/mine', { params }),
  detail: (id: number) => request.get(`/approvals/instances/${id}`),
  cancel: (id: number) => request.delete(`/approvals/instances/${id}`),
};

// ==================== 文档管理 ====================

export const docDirectoryApi = {
  list: (params?: { parentId?: number }) =>
    request.get('/doc-directories', { params }),
  create: (data: any) => request.post('/doc-directories', data),
  update: (id: number, data: any) => request.put(`/doc-directories/${id}`, data),
  delete: (id: number) => request.delete(`/doc-directories/${id}`),
};

export const docFileApi = {
  list: (params: { dirId?: number; keyword?: string; page?: number; size?: number }) =>
    request.get('/doc-files', { params }),
  delete: (id: number) => request.delete(`/doc-files/${id}`),
};

// ==================== 会议管理 ====================

export const meetingRoomApi = {
  list: () => request.get('/meeting-rooms'),
  create: (data: any) => request.post('/meeting-rooms', data),
  update: (id: number, data: any) => request.put(`/meeting-rooms/${id}`, data),
  delete: (id: number) => request.delete(`/meeting-rooms/${id}`),
};

export const meetingBookingApi = {
  list: (params: { roomId?: number; page?: number; size?: number }) =>
    request.get('/meeting-bookings', { params }),
  create: (data: any) => request.post('/meeting-bookings', data),
  cancel: (id: number) => request.delete(`/meeting-bookings/${id}`),
};

// ==================== 任务管理 ====================

export const taskApi = {
  list: (params: { type?: string; status?: string; page?: number; size?: number }) =>
    request.get('/tasks', { params }),
  create: (data: any) => request.post('/tasks', data),
  update: (id: number, data: any) => request.put(`/tasks/${id}`, data),
  updateStatus: (id: number, status: string) =>
    request.put(`/tasks/${id}/status`, { status }),
  delete: (id: number) => request.delete(`/tasks/${id}`),
};

// ==================== 公告通知 ====================

export const announcementApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/announcements', { params }),
  getById: (id: number) => request.get(`/announcements/${id}`),
  create: (data: any) => request.post('/announcements', data),
  update: (id: number, data: any) => request.put(`/announcements/${id}`, data),
  delete: (id: number) => request.delete(`/announcements/${id}`),
};

export const notificationApi = {
  list: (params: { page?: number; size?: number }) =>
    request.get('/notifications', { params }),
  unreadCount: () => request.get('/notifications/unread-count'),
  markRead: (id: number) => request.put(`/notifications/${id}/read`),
  markAllRead: () => request.put('/notifications/read-all'),
};
