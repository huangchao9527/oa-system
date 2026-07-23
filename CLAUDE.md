# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概述

企业 OA 办公系统，基于前后端分离架构。前端 React + Ant Design，后端 Spring Boot + MyBatis Plus，JWT + RBAC 权限体系。

## 开发环境

- Java 8, Maven 3.9+ (使用 Maven Wrapper，首次运行 `mvnw` 自动下载)
- Node.js v24+, npm 11+
- MySQL 8.0 (root / Ysyyrps@133209) + Redis 7.x
- 数据库需手动执行 `sql/init.sql` 初始化

## 项目结构

```
OA/
├── oa-server/              # Maven 多模块后端 (Spring Boot 2.7.18)
│   ├── oa-common/          # 公共模块: Result, 异常, BaseEntity
│   ├── oa-security/        # 安全模块: JWT, Spring Security, @DataScope
│   ├── oa-system/          # 系统模块: 用户/角色/菜单/部门 CRUD
│   ├── oa-attendance/      # 考勤模块 (占位)
│   ├── oa-approval/        # 审批模块 (占位)
│   ├── oa-document/        # 文档模块 (占位)
│   ├── oa-meeting/         # 会议模块 (占位)
│   ├── oa-task/            # 任务模块 (占位)
│   ├── oa-message/         # 消息模块 (占位)
│   ├── oa-notification/    # 通知模块 (占位)
│   └── oa-admin/           # 启动入口 + 配置
├── oa-web/                 # 前端 (React 18 + Vite + Ant Design 5)
│   └── src/
│       ├── layouts/        # BasicLayout (侧边栏+顶栏+内容)
│       ├── pages/
│       │   ├── login/      # 登录页
│       │   ├── dashboard/  # 工作台首页
│       │   └── system/     # 系统管理 (user/role/menu/dept)
│       ├── components/     # Auth/AuthGuard
│       ├── services/       # Axios 封装 (request.ts) + API 层 (api.ts)
│       └── stores/         # Zustand (user.ts)
├── sql/init.sql            # 数据库建表 + 初始数据
├── docker/docker-compose.yml
└── docs/                   # 设计文档 + 任务排期
```

## 常用命令

```bash
# 后端 (Maven 已下载到 oa-server/apache-maven-3.9.16/)
cd oa-server
apache-maven-3.9.16/bin/mvn -s .mvn/settings.xml clean package -DskipTests     # 构建
apache-maven-3.9.16/bin/mvn -s .mvn/settings.xml spring-boot:run -pl oa-admin  # 启动
# 或直接运行 JAR
java -jar oa-admin/target/oa-admin-1.0.0-SNAPSHOT.jar

# 前端
cd oa-web
npm install        # 安装依赖
npm run dev        # 启动开发服务器 (localhost:3000) → 代理 /api 到 8080

# 初始化数据库 (需 MySQL 客户端)
mysql -u root -p"Ysyyrps@133209" --default-character-set=utf8mb4 < sql/init.sql

# Docker
cd docker
docker-compose up -d mysql redis minio  # 启动基础设施
```

## 已完成任务

### 第一阶段: 基础设施搭建 ✅ (2026-05-25)

- [x] P1-01: 前端脚手架 (Vite + React + Ant Design)
- [x] P1-02: Spring Boot 多模块项目 (11 个模块)
- [x] P1-03: 数据库设计 + init.sql (10+ 张表 + 初始数据)
- [x] P1-04: MyBatis Plus 配置 + 分页插件
- [x] P1-05: Spring Security + JWT (登录签发 Token, 过滤器校验)
- [x] P1-06: 统一响应 Result + 全局异常处理
- [x] P1-07: 前端路由 + 登录页 + BasicLayout (侧边栏导航)
- [x] P1-08: Axios 封装 (Token 注入 + 401/403 拦截)
- [x] P1-09: Docker Compose (MySQL + Redis + MinIO)
- [x] P1-10: Knife4j API 文档 (localhost:8080/doc.html)

### 第二阶段: 系统管理模块 ✅ (2026-05-25)

- [x] P2-01: 部门管理页面 (树形表格 CRUD + 子部门添加)
- [x] P2-03: 用户管理页面 (CRUD + 角色分配 + 部门筛选)
- [x] P2-04: 角色管理页面 + 菜单权限配置 (树形勾选)
- [x] P2-05: 菜单管理页面 (树形表格 CRUD + 类型区分)

**后端新增**:
- SysUserRole / SysRoleMenu 实体 + Mapper，用户-角色关联接口 (GET/PUT `/api/v1/users/{id}/roles`)
- 角色-菜单关联接口 (GET/PUT `/api/v1/roles/{id}/menus`)
- 菜单全树接口 `/api/v1/menus/tree/all` (用于权限配置)
- Token 刷新接口 `/api/v1/auth/refresh`
- 部门删除子部门校验
- JwtUtils 新增 refreshToken 方法

### Bug 修复 ✅ (2026-05-25)

- [x] **新增用户列表不可见**: `BaseEntity` 的 `@TableField(fill = FieldFill.INSERT)` 注解字段（deleted/createTime 等）未被填充，导致 `deleted` 为 NULL，MyBatis Plus `@TableLogic` 的 `WHERE deleted=0` 无法匹配 NULL 值
- **修复**: 新增 `MyMetaObjectHandler`（`MetaObjectHandler` 实现类）自动填充 deleted=0、时间戳、操作人；新增 `DataFixRunner`（`CommandLineRunner`）启动时修复已存在的 NULL 数据

### 第三阶段: 考勤管理模块 ✅ (2026-05-26)

- [x] P3-01: 排班管理 (AttSchedule CRUD + 固定/弹性班次 + 搜索 + 分页)
- [x] P3-02: 打卡功能 (AttClockIn + 上班/下班打卡 + 今日状态 + 记录列表)
- [x] P3-03: 请假额度管理 (AttLeaveQuota CRUD + 年假/病假/事假 + 年份筛选)

**后端新增**:
- `oa-attendance` 模块: 3 个 Entity + 3 个 Mapper + 3 个 Service + 3 个 Controller
- 排班接口: `GET/POST/PUT/DELETE /api/v1/schedules` + `/list/all`
- 打卡接口: `GET /api/v1/clock-records` + `POST /clock-in` + `POST /clock-out` + `GET /today`
- 请假额度接口: `GET/POST/PUT/DELETE /api/v1/leave-quotas`
- 打卡控制器注入 JwtUtils 解析 Token Claims 获取 userId/deptId

**前端新增**:
- `pages/attendance/schedule/` — 排班管理页
- `pages/attendance/clock/` — 打卡记录页（上下班打卡按钮 + 今日状态卡片）
- `pages/attendance/leave/` — 请假额度页（年度筛选 + 多类型额度管理）
- `api.ts` 新增 `scheduleApi` / `clockApi` / `leaveQuotaApi`
- 新增菜单项: 排班管理(id=12) / 请假额度(id=13)

### P3-04~P3-05: 考勤统计 + 报表 ✅ (2026-05-26)

- [x] P3-04: 后端考勤统计服务 (AttStatisticsService + Controller)
- [x] P3-05: 前端考勤报表页面 (ECharts 柱状图/饼图 + 统计卡片 + 月度汇总表)

**后端新增**:
- `AttStatisticsService` + `AttStatisticsServiceImpl` — 考勤数据聚合（按天/按月/汇总）
- `AttStatisticsController` — `GET /api/v1/attendance-stats/{daily,monthly,summary}`
- 统计逻辑: 查询 `att_clock_in` 数据，按日期/用户分组，统计 NORMAL/LATE/EARLY/MISS 四种状态计数

**前端新增**:
- `pages/attendance/report/index.tsx` — 替换原 Placeholder 占位
- 统计卡片: 正常出勤/迟到/早退/缺卡 (Ant Design Statistic)
- ECharts 每日趋势柱状图 + 状态分布饼图
- 月度汇总表格（用户维度）
- `api.ts` 新增 `attendanceStatsApi` (daily/monthly/summary)
- `BasicLayout.tsx` 导入 `AttendanceReport` 替换 Placeholder
- 依赖: `echarts@6.1.0` + `echarts-for-react@3.0.6`

### 待开始

- P3-06: XXL-Job 定时任务（延后）

### RBAC 动态菜单 ✅ (2026-05-26)

- [x] 前端菜单由数据库动态生成，根据用户角色过滤可见菜单
- [x] 登录接口返回 `permissions`(权限标识列表) + `menus`(菜单树)
- [x] 前端 `BasicLayout` 移除硬编码菜单，改为 `useUserStore().menus` 动态渲染
- [x] 图标通过 `@ant-design/icons` 动态映射（数据库存字符串，前端动态创建组件）
- [x] 菜单祖先自动包含：子菜单授权后，父级目录自动出现在导航树中
- [x] `GET /api/v1/menus/user` — 获取当前用户菜单树（支持刷新）

**后端变更**:
- `SysMenuService`: 新增 `getUserMenus(userId)` 和 `getUserPermissions(userId)`
- `SysMenuServiceImpl`: 注入 `SysUserRoleMapper` + `SysRoleMenuMapper`，查询链: user→roles→menuIds→menus(含祖先)
- `SysUserServiceImpl`: 登录响应新增 `permissions` 和 `menus` 字段
- `SysMenuController`: 新增 `/user` 端点，从 JWT 解析 userId

**前端变更**:
- `stores/user.ts`: 新增 `menus: SysMenuData[]` 字段，导出 `SysMenuData` 类型
- `login/index.tsx`: 登录后存储 `permissions` 和 `menus`
- `BasicLayout.tsx`: 移除硬编码 `menuItems`，使用 `toMenuItems(menus)` 动态生成

**数据库变更**:
- `sys_menu`: 新增工作台菜单(id=14, `/dashboard`)
- `sys_role_menu`: 超级管理员(role=1)关联全部14个菜单；普通员工(role=4)关联基础菜单

### 第四阶段: 审批流程模块 ✅ (2026-05-26)

- [x] P4-01: Flowable 引擎集成 (6.8.0 + 禁用IDM + BPMN自动部署)
- [x] P4-02: 请假审批流程 (提交→部门经理审批→HR审批→扣减额度)

**后端新增**:
- `oa-approval` 模块: FlowableConfig + 4 Entity + 4 Mapper + 4 Service + 1 Controller + 1 BPMN
- BPMN 流程: `leave-approval.bpmn20.xml`（两节点审批 + 排他网关）
- 审批接口: `GET/POST/DELETE /api/v1/approvals/leaves` + `/todo` + `/todo/{id}/approve` + `/todo/{id}/reject` + `/done`
- `ApprInstanceServiceImpl`: submitLeave → 查询部门经理(sys_dept.leader_id) + HR角色(sys_user_role role_id=3) → 启动Flowable流程 → 动态分配任务
- 审批通过后自动扣减 att_leave_quota 额度（年假/病假/事假）
- HR用户不存在时自动完成HR审批节点（防止流程卡死）

**数据库新增**:
- `appr_leave`: 请假表单数据 (leave_type, start_date, end_date, duration, reason)
- `appr_node_record`: 审批节点记录 (node_name, task_id, approver_id, action, comment, action_time)
- `appr_form`: 6种表单类型种子数据 (LEAVE/EXPENSE/TRAVEL/SEAL/OVERTIME/PURCHASE)

**前端新增**:
- `pages/approval/apply/index.tsx` — 请假申请(表单) + 我的申请(列表+详情抽屉+审批时间线)
- `pages/approval/todo/index.tsx` — 待我审批(通过/驳回弹窗) + 我已处理(审批记录)
- `api.ts` 新增 `leaveApplyApi` + `approvalTaskApi`
- `BasicLayout.tsx` 导入审批页面替换 Placeholder

**Bug 修复**:
- 审批页面 API 响应解构错误: `res.records` → `res.data?.records`（响应拦截器返回完整响应体）

### 待开始

- P3-06: XXL-Job 定时任务（延后）
- 第五阶段: 报销/出差等其他审批类型

### 组织人员管理整合 ✅ (2026-07-21)

- [x] 合并"用户管理"与"部门管理"为单一"组织人员"页面（左部门树 + 右人员表）
- [x] 左侧部门树: 虚拟"全部部门"根节点 + 真实部门层级，节点悬停显示"添加子部门/编辑/删除"，顶部"新增部门"按钮，完整部门 CRUD
- [x] 右侧人员表: 按选中部门过滤（**含子部门**）+ 关键字搜索 + 分页 + 用户 CRUD + 角色分配
- [x] 侧边栏合并为一个新菜单"组织人员"，移除原"用户管理""部门管理"两个菜单

**后端变更**:
- `SysUserController.list` 新增 `includeChildren` 参数（默认 false，向后兼容）
  - `includeChildren=true` 时: 注入 `SysDeptService`，调用 `getDeptTree()` 递归收集所选部门及全部后代 dept id，用 `wrapper.in(SysUser::getDeptId, ids)` 查询
  - `=false` 时维持原 `wrapper.eq` 精确匹配
  - 新增私有方法 `collectDescendantDeptIds` / `collectChildren` 递归收集（含自身）

**前端新增/变更**:
- `pages/system/org-user/index.tsx` — 整合页（Row/Col 分栏: 左 6 右 18，响应式）
  - 左侧 `Card` + `Tree`（受控 selectedKeys），节点 title render 悬停显示操作图标
  - 右侧 `Card` + `Table`，标题动态显示"XX部 及下属 人员列表"，新增用户时所属部门默认填当前选中部门
  - 沿用原用户页"创建后按 employeeId 反查再 setRoles"逻辑
- `src/types/system.ts` — 新增共享类型 `SysUser` / `SysDept`（原两页用 any / 局部 DeptItem）
- `src/utils/deptTree.ts` — 抽离两页重复的部门树助手 `toTreeSelectData` / `toTreeNodeData` / `findDept`
- `services/api.ts` — `userApi.list` 参数类型增加 `includeChildren?: boolean`
- `BasicLayout.tsx` — 新增 `import OrgUserManagement` + `<Route path="/system/org-user">`（原 /system/user、/system/dept 路由保留可回滚）

**数据库变更**（`sql/migrate_org_user_menu.sql`）:
- 新增菜单 `sys_menu` id=26 "组织人员"（parent_id=1, path='org-user', component='system/org-user/index', perms='system:org:list', icon='ApartmentOutlined', sort=1）
  - 注: 原方案拟用 id=24，实际已被"公告管理"占用，改用 id=26
- `sys_role_menu` 授权 role 1（超管）、role 2 访问新菜单
- 删除原菜单 id=2（用户管理）、id=5（部门管理）的 `sys_role_menu` 授权与 `sys_menu` 记录
- ⚠️ 菜单缓存在前端 localStorage（`oa-user` key）+ Zustand store，已登录用户**需重新登录**以拉取新菜单

**保留项**: 原 `pages/system/user/index.tsx`、`pages/system/dept/index.tsx` 文件与路由保留不删，仅从菜单隐藏，便于回滚

## 关键设计决策

- **不分用户端/管理端**: 同一套前后端 + RBAC 五层权限控制
- **Java 8 兼容**: 使用 Spring Boot 2.7.18 而非 3.x
- **Spring Security 跳过登录接口**: `/api/v1/auth/login` 等白名单放行
- **前端代理**: Vite 开发服务器将 `/api` 代理到 `localhost:8080`
- **密码加密**: BCrypt, 默认账号 A001/123456（工号登录）
- **工号系统**: `sys_user.employee_id VARCHAR(8)` 作为登录凭证，替代原有的 username 登录方式
  - 工号最大 8 个字符，当前初始用户工号为 `A001`
  - JWT claims 包含 `employeeId`，登录响应也返回 `employeeId`
  - 用户管理页支持工号的录入和搜索
