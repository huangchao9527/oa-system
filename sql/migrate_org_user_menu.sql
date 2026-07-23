-- 组织人员管理:合并原"用户管理"(id=2)与"部门管理"(id=5)
-- 执行前已确认: id=26 未占用; menu 2/5 仅授权给 role 1、2

-- 1. 新增"组织人员"菜单(挂在系统管理目录 parent_id=1 下)
INSERT INTO sys_menu (id, parent_id, menu_name, menu_type, path, component, perms, icon, sort, status)
VALUES (26, 1, '组织人员', 'C', 'org-user', 'system/org-user/index', 'system:org:list', 'ApartmentOutlined', 1, 1)
ON DUPLICATE KEY UPDATE
  menu_name = VALUES(menu_name), path = VALUES(path), component = VALUES(component),
  perms = VALUES(perms), icon = VALUES(icon), parent_id = VALUES(parent_id);

-- 2. 授权给原拥有用户/部门管理权限的角色(role_id=1 超管, role_id=2)
INSERT IGNORE INTO sys_role_menu (role_id, menu_id) VALUES (1, 26), (2, 26);

-- 3. 移除原"用户管理""部门管理"菜单授权与菜单记录(从侧边栏隐藏)
DELETE FROM sys_role_menu WHERE menu_id IN (2, 5);
DELETE FROM sys_menu WHERE id IN (2, 5);
