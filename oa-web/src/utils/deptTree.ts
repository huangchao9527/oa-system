import type { SysDept } from '@/types/system';

// AntD TreeSelect 节点
export interface TreeSelectNode {
  value: number;
  label: string;
  children?: TreeSelectNode[];
}

// AntD Tree 节点
export interface TreeNode {
  key: number | string;
  title: string;
  children?: TreeNode[];
}

/** 部门树 → AntD TreeSelect 数据 */
export function toTreeSelectData(nodes: SysDept[] | undefined): TreeSelectNode[] {
  if (!nodes) return [];
  return nodes.map((n) => ({
    value: n.id,
    label: n.deptName,
    children: n.children ? toTreeSelectData(n.children) : undefined,
  }));
}

/** 部门树 → AntD Tree 数据 */
export function toTreeNodeData(nodes: SysDept[] | undefined): TreeNode[] {
  if (!nodes) return [];
  return nodes.map((n) => ({
    key: n.id,
    title: n.deptName,
    children: n.children ? toTreeNodeData(n.children) : undefined,
  }));
}

/** 在部门树中按 id 查找节点 */
export function findDept(nodes: SysDept[] | undefined, deptId: number): SysDept | undefined {
  if (!nodes) return undefined;
  for (const n of nodes) {
    if (n.id === deptId) return n;
    const found = findDept(n.children, deptId);
    if (found) return found;
  }
  return undefined;
}
