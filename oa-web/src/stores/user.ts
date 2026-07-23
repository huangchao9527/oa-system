import { create } from 'zustand';
import { persist } from 'zustand/middleware';

interface SysMenuData {
  id: number;
  parentId: number;
  menuName: string;
  menuType: string;
  path: string;
  icon: string | null;
  sort: number;
  children?: SysMenuData[];
}

interface UserState {
  token: string | null;
  userId: number | null;
  employeeId: string | null;
  username: string | null;
  realName: string | null;
  permissions: string[];
  menus: SysMenuData[];
  setToken: (token: string) => void;
  setUser: (user: Partial<UserState>) => void;
  logout: () => void;
  hasPerm: (perm: string) => boolean;
}

export type { SysMenuData };

export const useUserStore = create<UserState>()(
  persist(
    (set, get) => ({
      token: null,
      userId: null,
      employeeId: null,
      username: null,
      realName: null,
      permissions: [],
      menus: [],
      setToken: (token) => set({ token }),
      setUser: (user) => set(user),
      logout: () =>
        set({ token: null, userId: null, employeeId: null, username: null, realName: null, permissions: [], menus: [] }),
      hasPerm: (perm) => get().permissions.includes(perm),
    }),
    { name: 'oa-user' },
  ),
);
