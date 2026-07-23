// 系统管理共享类型

export interface SysDept {
  id: number;
  parentId: number;
  deptName: string;
  sort: number;
  leaderId: number;
  status: number;
  children?: SysDept[];
}

export interface SysUser {
  id: number;
  employeeId: string;
  username: string;
  realName: string;
  email?: string;
  phone?: string;
  status: number;
  createTime?: string;
  deptId?: number;
  remark?: string;
  password?: string;
  roleIds?: number[];
}
