# 企业 OA 办公系统设计文档

## 一、项目概述

基于前后端分离架构的企业级 OA 办公自动化系统，覆盖企业日常办公全场景，提供组织管理、考勤、审批、文档、会议、任务、即时通讯等核心功能。

---

## 二、技术选型

| 层级 | 技术 | 版本 | 选型理由 |
|------|------|------|----------|
| 前端框架 | React + TypeScript | 18+ | 生态最丰富，Ant Design 配套成熟 |
| UI 组件库 | Ant Design Pro | 5.x | 企业级中后台解决方案，开箱即用 |
| 构建工具 | Vite | 5.x | 比 Webpack 快 10x+ 的 HMR |
| 状态管理 | Zustand + React Query | - | 轻量级，避免 Redux 样板代码 |
| 后端框架 | Spring Boot | 3.x | 企业级 Java 框架，生态完善 |
| ORM | MyBatis Plus | 3.5+ | 简化 CRUD，保留 SQL 灵活性 |
| 安全框架 | Spring Security + JWT | - | 无状态认证，适合分布式部署 |
| 流程引擎 | Flowable | 7.x | 轻量级 BPMN 2.0 引擎 |
| 数据库 | MySQL + Redis | 8.0 / 7.x | MySQL 存储业务数据，Redis 缓存/会话 |
| 消息队列 | RabbitMQ | 3.x | 异步处理审批通知、消息推送 |
| 文件存储 | MinIO | - | S3 兼容对象存储，部署简单 |
| 实时通讯 | WebSocket (Netty) | - | 支持即时消息推送 |
| API 文档 | Knife4j (Swagger) | - | 自动生成 API 文档 |

---

## 三、系统架构

### 3.1 整体架构

```
┌─────────────────────────────────────────────────────────┐
│                      前端层 (React + Ant Design Pro)      │
│   ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐  │
│   │  组织管理  │ │  考勤模块  │ │  审批模块  │ │  文档管理  │  │
│   └──────────┘ └──────────┘ └──────────┘ └──────────┘  │
│   ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐  │
│   │  会议管理  │ │  任务管理  │ │  即时通讯  │ │  数据看板  │  │
│   └──────────┘ └──────────┘ └──────────┘ └──────────┘  │
└─────────────────────┬───────────────────────────────────┘
                      │ HTTP/REST + WebSocket
┌─────────────────────▼───────────────────────────────────┐
│                    Gateway (Nginx / Spring Cloud Gateway) │
├─────────────────────────────────────────────────────────┤
│                   后端服务层 (Spring Boot)                 │
│  ┌──────────────────────────────────────────────────┐   │
│  │             Spring Security + JWT 认证拦截         │   │
│  ├──────────┬──────────┬──────────┬─────────────────┤   │
│  │ 用户服务  │ 考勤服务  │ 审批服务  │  通知服务        │   │
│  ├──────────┼──────────┼──────────┼─────────────────┤   │
│  │ 文档服务  │ 会议服务  │ 任务服务  │  消息服务        │   │
│  └──────────┴──────────┴──────────┴─────────────────┘   │
│  ┌──────────────────────────────────────────────────┐   │
│  │          Flowable 工作流引擎 (审批流转)             │   │
│  └──────────────────────────────────────────────────┘   │
└─────────────────────┬───────────────────────────────────┘
                      │
┌─────────────────────▼───────────────────────────────────┐
│                      数据层                               │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐ ┌──────────┐ │
│  │  MySQL    │  │  Redis   │  │ RabbitMQ  │ │  MinIO   │ │
│  │ (主数据库) │  │ (缓存)    │  │ (消息队列) │ │ (文件存储)│ │
│  └──────────┘  └──────────┘  └──────────┘ └──────────┘ │
└─────────────────────────────────────────────────────────┘
```

### 3.2 前端分层架构

```
src/
├── assets/              # 静态资源
├── components/          # 通用组件
│   ├── ProTable/        # 表格封装
│   ├── ProForm/         # 表单封装
│   ├── Upload/          # 文件上传
│   └── RichEditor/      # 富文本编辑器
├── pages/               # 页面 (按模块划分)
│   ├── dashboard/       # 数据看板
│   ├── organization/    # 组织架构
│   ├── employee/        # 员工管理
│   ├── attendance/      # 考勤管理
│   ├── approval/        # 审批管理
│   ├── announcement/    # 公告通知
│   ├── document/        # 文档管理
│   ├── meeting/         # 会议管理
│   ├── task/            # 任务管理
│   └── message/         # 即时通讯
├── services/            # API 请求层
├── hooks/               # 自定义 Hooks
├── stores/              # Zustand 状态管理
├── utils/               # 工具函数
├── layouts/             # 布局组件
└── router/              # 路由配置
```

### 3.3 后端分层架构

```
oa-server/
├── oa-common/           # 公共模块 (工具类、异常、常量)
├── oa-security/         # 安全模块 (JWT、RBAC)
├── oa-system/           # 系统模块 (用户、角色、部门、菜单)
├── oa-attendance/       # 考勤模块
├── oa-approval/         # 审批模块 (集成 Flowable)
├── oa-document/         # 文档模块
├── oa-meeting/          # 会议模块
├── oa-task/             # 任务模块
├── oa-message/          # 消息模块 (WebSocket)
├── oa-notification/     # 通知模块
└── oa-admin/            # 管理后台启动入口
```

---

## 四、RBAC 权限体系设计

> **核心结论：不分"用户端"和"管理端"两套应用。** 所有用户共用同一套前端 + 后端，通过 RBAC 角色控制每个人能看到的菜单、能点击的按钮、能访问的数据范围。

### 4.1 为什么不分端？

| 对比维度 | 分两套应用 | 一套应用 + RBAC |
|----------|-----------|----------------|
| 维护成本 | 组件/逻辑/样式重复，改一处要改两边 | 一套代码，零冗余 |
| 权限粒度 | 只能控制页面级可见 | 可控制到 **菜单 → 按钮 → 数据行** |
| 角色扩展 | 新增"部门主管"这种中间角色很尴尬 | 新建角色 + 勾选权限即可 |
| 用户体验 | 两套 UI 风格难统一 | 所有角色同一套交互体验 |
| 部署运维 | 两个域名、两套 CI/CD | 一次构建、一次部署 |

### 4.2 角色层级定义

```
┌────────────────────────────────────────────────┐
│              超级管理员 (Super Admin)             │
│  权限范围：全部公司、全部部门、全部功能            │
│  典型身份：系统运维 / IT 负责人                   │
│  数量：1-2 人                                    │
├────────────────────────────────────────────────┤
│              公司管理员 (Company Admin)           │
│  权限范围：本公司数据 + 除系统配置外的全部功能      │
│  典型身份：HR 经理 / 行政总监                     │
│  数量：每公司 1-3 人                             │
├────────────────────────────────────────────────┤
│              部门主管 (Dept Manager)              │
│  权限范围：本部门及下级部门数据 + 审批/考勤/任务    │
│  典型身份：部门经理 / 团队 Leader                 │
│  数量：按部门数量                                 │
├────────────────────────────────────────────────┤
│              普通员工 (Employee)                  │
│  权限范围：个人数据 + 基础办公功能                 │
│  典型身份：全体正式员工                           │
│  数量：全体员工                                   │
└────────────────────────────────────────────────┘
```

**角色的关键设计原则：**

- **角色是权限的集合，不是岗位的代名词。** 一个人可以拥有多个角色。例如：张三是技术部主管（部门主管角色），同时兼任公司安全管理员（安全审计角色）。
- **角色支持数据范围配置。** 同样叫"部门主管"，技术部主管只能看技术部数据，销售部主管只能看销售部数据。这通过绑定用户的 `dept_id` 实现，而非创建两个不同角色。
- **超级管理员角色为系统内置，不可删除。** 其他角色可由公司管理员自定义创建和授权。

### 4.3 权限层级模型 (五层)

```
第一层：菜单权限     →  用户能看到哪些左侧导航菜单
第二层：页面权限     →  用户能访问哪些路由/页面
第三层：按钮权限     →  用户能看到并操作哪些按钮（新增/删除/导出等）
第四层：接口权限     →  用户能调用哪些后端 API（最后一道防线）
第五层：数据权限     →  用户在同一个页面能看到多少数据（全公司/本部门/仅自己）
```

#### 4.3.1 各角色权限矩阵

| 功能模块 | 权限项 | 超级管理员 | 公司管理员 | 部门主管 | 普通员工 |
|----------|--------|:---------:|:---------:|:-------:|:-------:|
| **系统管理** |
| 用户管理 | 查看/新增/编辑/禁用 | ✅ | ✅ (本公司) | ❌ | ❌ |
| 角色管理 | 分配权限 | ✅ | ✅ (本公司) | ❌ | ❌ |
| 部门管理 | 增删改查 | ✅ | ✅ (本公司) | ❌ | ❌ |
| 操作日志 | 查看 | ✅ | ✅ (本公司) | ❌ | ❌ |
| 系统配置 | 参数设置 | ✅ | ❌ | ❌ | ❌ |
| **考勤管理** |
| 排班设置 | 配置/修改 | ✅ | ✅ (本公司) | ✅ (本部门) | ❌ |
| 打卡 | 本人打卡 | ✅ | ✅ | ✅ | ✅ |
| 考勤统计 | 查看报表 | ✅ | ✅ (本公司) | ✅ (本部门) | ✅ (仅自己) |
| 假期额度 | 设置额度 | ✅ | ✅ (本公司) | ❌ | ❌ |
| **审批管理** |
| 发起审批 | 提交申请 | ✅ | ✅ | ✅ | ✅ |
| 审批处理 | 通过/驳回/转签 | (不参与) | (不参与) | ✅ (本部门) | ✅ (自己的) |
| 流程设计 | BPMN 建模 | ✅ | ❌ | ❌ | ❌ |
| 审批统计 | 查看报表 | ✅ | ✅ (本公司) | ✅ (本部门) | ❌ |
| **文档管理** |
| 部门文档 | 查看/上传/删除 | ✅ | ✅ (本公司) | ✅ (本部门) | ✅ (查看) |
| 个人文档 | 全部操作 | ✅ | ✅ | ✅ | ✅ |
| 文档权限 | 设置分享 | ✅ | ✅ | ✅ (本部门) | ✅ (自己的) |
| **会议管理** |
| 会议室 | 增删改查 | ✅ | ✅ (本公司) | ❌ | ❌ |
| 会议预约 | 创建/取消 | ✅ | ✅ | ✅ | ✅ |
| **公告通知** |
| 发布公告 | 全公司/定时/置顶 | ✅ | ✅ (本公司) | ✅ (本部门) | ❌ |
| 查看公告 | 阅读 | ✅ | ✅ | ✅ | ✅ |
| **任务管理** |
| 创建任务 | 指派给他人 | ✅ | ✅ | ✅ (本部门) | ❌ |
| 查看任务 | 查看看板 | ✅ | ✅ (本公司) | ✅ (本部门) | ✅ (自己的) |
| **即时通讯** |
| 聊天 | 单聊/群聊 | ✅ | ✅ | ✅ | ✅ |
| **数据看板** |
| 管理驾驶舱 | 全公司数据 | ✅ | ✅ (本公司) | ✅ (本部门) | ❌ |
| 个人工作台 | 个人数据 | ✅ | ✅ | ✅ | ✅ |

#### 4.3.2 数据权限规则

数据权限是本系统最核心的设计——它决定了**同一个接口、同一个页面，不同人看到的数据范围不同**。

| 数据范围级别 | 标识 | 说明 | 适用角色 |
|-------------|------|------|----------|
| 全部数据 | `SCOPE_ALL` | 不做数据过滤，看到所有公司所有部门数据 | 超级管理员 |
| 本公司数据 | `SCOPE_COMPANY` | 只看到所属公司的数据 | 公司管理员 |
| 本部门及下级 | `SCOPE_DEPT_AND_CHILD` | 看到本部门 + 所有子部门数据 | 部门主管 |
| 本部门 | `SCOPE_DEPT` | 仅看到本部门数据 | 特定主管 |
| 仅自己 | `SCOPE_SELF` | 只看到自己的数据 | 普通员工 |

**SQL 拦截实现示例：**

```sql
-- 原始查询
SELECT * FROM att_clock_in WHERE clock_date = '2026-05-25';

-- 部门主管角色自动追加条件 (SCOPE_DEPT_AND_CHILD)
SELECT * FROM att_clock_in WHERE clock_date = '2026-05-25'
  AND dept_id IN (1, 3, 5); -- 本部门 1 + 子部门 3、5

-- 普通员工角色自动追加条件 (SCOPE_SELF)
SELECT * FROM att_clock_in WHERE clock_date = '2026-05-25'
  AND user_id = 42; -- 仅自己
```

**实现方式：** MyBatis Plus 拦截器 + 自定义注解 `@DataScope`，在 SQL 执行前根据当前用户角色动态拼接 WHERE 条件，对业务代码零侵入。

### 4.4 数据库表设计 (RBAC 五张表)

#### ER 关系

```
sys_user ──┬── sys_user_role ──┬── sys_role ──┬── sys_role_menu ──┬── sys_menu
  id           user_id (FK)        id            role_id (FK)         id
  username     role_id (FK)        role_name     menu_id (FK)         parent_id
  password                         role_key                          menu_name
  dept_id (FK)                     data_scope                        perms (权限标识)
  status                           status                            menu_type (M/C/B)
                                                          ┌─ sys_dept ──────────────┐
                                                          │ id    parent_id         │
                                                          │ dept_name   ancestor    │
                                                          └─────────────────────────┘
```

#### 4.4.1 菜单表 `sys_menu`

```sql
CREATE TABLE sys_menu (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    parent_id   BIGINT       NOT NULL DEFAULT 0  COMMENT '父菜单ID，0为顶级',
    menu_name   VARCHAR(50)  NOT NULL            COMMENT '菜单名称',
    menu_type   CHAR(1)      NOT NULL            COMMENT 'M=目录 C=菜单 B=按钮',
    path        VARCHAR(200)                     COMMENT '前端路由路径',
    component   VARCHAR(255)                     COMMENT '前端组件路径',
    perms       VARCHAR(100)                     COMMENT '权限标识 sys:user:add',
    icon        VARCHAR(100)                     COMMENT '菜单图标',
    sort        INT          DEFAULT 0           COMMENT '排序',
    visible     TINYINT      DEFAULT 1           COMMENT '0=隐藏 1=显示',
    status      TINYINT      DEFAULT 1           COMMENT '0=停用 1=正常'
);
```

**菜单层级示例数据：**

| menu_type | menu_name | perms | 说明 |
|-----------|-----------|-------|------|
| M (目录) | 系统管理 | - | 左侧导航的一级目录，不含权限 |
| C (菜单) | 用户管理 | `system:user:list` | 页面级，控制路由访问 |
| B (按钮) | 新增用户 | `system:user:add` | 按钮级，控制页面内操作按钮 |

#### 4.4.2 角色表 `sys_role`

```sql
CREATE TABLE sys_role (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    role_name   VARCHAR(30)  NOT NULL            COMMENT '角色名称 (如：部门主管)',
    role_key    VARCHAR(100) NOT NULL            COMMENT '角色标识 (如：dept_manager)',
    role_sort   INT          DEFAULT 0           COMMENT '排序',
    data_scope  VARCHAR(10)  DEFAULT 'SCOPE_SELF' COMMENT '数据范围',
    status      TINYINT      DEFAULT 1           COMMENT '0=停用 1=正常',
    create_by   VARCHAR(64),
    create_time DATETIME,
    update_by   VARCHAR(64),
    update_time DATETIME,
    remark      VARCHAR(500),
    UNIQUE KEY uk_role_key (role_key)
);
```

**预置角色数据：**

| role_key | role_name | data_scope | 说明 |
|----------|-----------|------------|------|
| `super_admin` | 超级管理员 | SCOPE_ALL | 内置，不可删除 |
| `company_admin` | 公司管理员 | SCOPE_COMPANY | 公司级管理者 |
| `dept_manager` | 部门主管 | SCOPE_DEPT_AND_CHILD | 部门级管理者 |
| `hr_manager` | 人事专员 | SCOPE_COMPANY | 可管理员工档案+考勤 |
| `finance` | 财务人员 | SCOPE_COMPANY | 可处理报销审批 |
| `employee` | 普通员工 | SCOPE_SELF | 默认角色，全员拥有 |

#### 4.4.3 用户表 `sys_user` (RBAC 相关字段)

```sql
CREATE TABLE sys_user (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    username    VARCHAR(50)  NOT NULL UNIQUE     COMMENT '登录账号',
    password    VARCHAR(200) NOT NULL            COMMENT 'BCrypt 加密',
    real_name   VARCHAR(50)                      COMMENT '真实姓名',
    email       VARCHAR(100),
    phone       VARCHAR(20),
    dept_id     BIGINT                           COMMENT '所属部门ID',
    avatar      VARCHAR(500)                     COMMENT '头像URL',
    status      TINYINT      DEFAULT 1           COMMENT '0=禁用 1=正常',
    create_time DATETIME,
    update_time DATETIME,
    UNIQUE KEY uk_username (username),
    INDEX idx_dept_id (dept_id)
);
```

#### 4.4.4 关联表

```sql
-- 用户-角色关联 (多对多)
CREATE TABLE sys_user_role (
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    PRIMARY KEY (user_id, role_id)
);

-- 角色-菜单关联 (多对多)
CREATE TABLE sys_role_menu (
    role_id BIGINT NOT NULL,
    menu_id BIGINT NOT NULL,
    PRIMARY KEY (role_id, menu_id)
);
```

### 4.5 前端权限实现

#### 4.5.1 登录后权限初始化流程

```
登录成功
  │
  ▼
后端返回 JWT Token (含 userId + deptId)
  │
  ▼
前端调用 GET /api/v1/user/perm-info  返回:
  {
    user: { id, username, deptId, ... },
    roles: ["employee", "dept_manager"],          // 角色标识列表
    permissions: [                                 // 扁平化权限标识
      "system:user:list",
      "system:user:add",
      "attendance:report:view",
      ...
    ],
    menus: [...]                                   // 菜单树 (已按角色过滤)
  }
  │
  ▼
存入 Zustand store → 渲染左侧菜单 → 注册路由守卫
```

#### 4.5.2 路由守卫

```typescript
// router/guards.ts — 核心逻辑示意
router.beforeEach((to, _from, next) => {
  const { permissions, user } = useUserStore.getState();

  // 1. 无 Token → 跳登录页
  if (!user) return next('/login');

  // 2. 页面权限：检查路由 meta 中声明的权限
  const requiredPerm = to.meta?.permission as string | undefined;
  if (requiredPerm && !permissions.includes(requiredPerm)) {
    return next('/403');  // 无权限页面
  }

  next();
});
```

**路由配置示例：**

```typescript
// router/modules/system.ts
export default [
  {
    path: '/system',
    meta: { title: '系统管理', icon: 'SettingOutlined' },
    children: [
      {
        path: 'user',
        component: () => import('@/pages/system/user'),
        meta: { title: '用户管理', permission: 'system:user:list' },  // ← 权限校验
      },
    ],
  },
];
```

#### 4.5.3 按钮权限

```tsx
// components/AuthButton.tsx — 权限按钮封装
// 使用方式：
<AuthButton permission="system:user:add" onClick={handleAdd}>
  新增用户
</AuthButton>

// 实现：检查当前用户权限列表，无权限则返回 null（按钮不渲染）
```

Ant Design Pro 中的实际写法：

```tsx
import { useAccess, Access } from '@umijs/max';

<Access accessible={access.hasPerm('system:user:add')}>
  <Button type="primary" onClick={handleAdd}>新增用户</Button>
</Access>
```

### 4.6 后端权限实现

#### 4.6.1 认证流程 (JWT)

```
POST /api/v1/auth/login { username, password }
  │
  ▼
1. Spring Security 过滤器拦截
2. 查询 sys_user，BCrypt 验证密码
3. 查询用户角色 → 角色对应权限标识
4. 生成 JWT：
   - AccessToken (2h) — 存放在前端内存，每次请求 header 携带
   - RefreshToken (7d) — 存放在 httpOnly cookie，用于续期
5. 返回 Token + 用户信息 + 权限列表
```

**JWT Payload 结构：**

```json
{
  "sub": "42",
  "username": "zhangsan",
  "deptId": 3,
  "roles": ["employee", "dept_manager"],
  "iat": 1716652800,
  "exp": 1716660000
}
```

#### 4.6.2 接口权限 (Spring Security)

```java
// 方式一：注解声明所需权限
@RestController
@RequestMapping("/api/v1/users")
public class UserController {

    @PreAuthorize("@ss.hasPerm('system:user:list')")
    @GetMapping
    public Result<Page<UserVO>> list(...) { }

    @PreAuthorize("@ss.hasPerm('system:user:add')")
    @PostMapping
    public Result<Void> create(@RequestBody UserDTO dto) { }

    @PreAuthorize("@ss.hasPerm('system:user:remove')")
    @DeleteMapping("/{id}")
    public Result<Void> delete(@PathVariable Long id) { }
}

// 方式二：配置类集中声明（推荐 — 更清晰）
// SecurityConfig.java 中按角色和权限匹配 URL 模式
```

**`@PreAuthorize` 校验失败时 → 全局异常处理器 → 返回 HTTP 403 JSON：**

```json
{ "code": 403, "message": "无此操作权限", "data": null }
```

#### 4.6.3 数据权限 (MyBatis 拦截器)

```java
// 自定义注解 — 标注在 Mapper 方法上
@Retention(RetentionPolicy.RUNTIME)
@Target(ElementType.METHOD)
public @interface DataScope {
    // 指定 SQL 中部门列名，默认 dept_id
    String deptColumn() default "dept_id";
    // 指定 SQL 中用户列名，默认 user_id
    String userColumn() default "user_id";
}

// 使用示例 — Mapper 层声明
@Mapper
public interface ClockInMapper {
    @DataScope(deptColumn = "dept_id")
    List<ClockIn> selectByDate(@Param("date") LocalDate date);
}

// 拦截器实现 — DataScopeInterceptor.java
// 1. 获取当前登录用户的数据范围 (from JWT → SecurityContext → UserDetails)
// 2. 解析 @DataScope 注解的列名
// 3. 根据 data_scope 拼接不同的 WHERE 子句:
//    SCOPE_SELF   → 追加 " AND user_id = ?"
//    SCOPE_DEPT   → 追加 " AND dept_id = ?"
//    SCOPE_DEPT_AND_CHILD → 追加 " AND dept_id IN (?, ?, ?)"
//    SCOPE_COMPANY → 追加 " AND company_id = ?"
//    SCOPE_ALL    → 不追加任何条件
```

**完整拦截器流程：**

```
Mapper 方法执行
  │
  ▼
MyBatis Plus 拦截器拦截 SQL
  │
  ▼
检查 @DataScope 注解
  ├─ 无注解 → 放行
  └─ 有注解 → 从 SecurityContextHolder 获取 LoginUser
                  │
                  ▼
              根据 LoginUser.roles 确定 maxDataScope
                  │
                  ▼
              解析当前 SQL 的 FROM 子句 + 主表别名
                  │
                  ▼
              拼接数据过滤 WHERE 条件
                  │
                  ▼
              修改 BoundSql → 交给 MyBatis 执行
```

### 4.7 权限缓存策略

```
                    用户请求到达
                        │
         ┌──────────────▼──────────────┐
         │   JWT 过滤器解析 Token        │
         │   → 提取 userId + roles      │
         └──────────────┬──────────────┘
                        │
         ┌──────────────▼──────────────┐
         │   从 Redis 读取权限缓存       │
         │   key: "perm:{userId}"       │
         │   value: Set<权限标识>        │
         │   TTL: 30 分钟               │
         └──────────────┬──────────────┘
                        │
              ┌─────────▼─────────┐
              │ 缓存命中？         │
              └──┬────────────┬──┘
              是 │            │ 否
                 │            │
         ┌───────▼──┐  ┌──────▼──────────┐
         │ 直接使用  │  │ 查询 DB         │
         │ 缓存数据  │  │ (sys_role_menu  │
         └──────────┘  │  三表 JOIN)      │
                       │ → 写入 Redis     │
                       │ → 返回           │
                       └─────────────────┘
```

**缓存更新时机：**
- 角色权限被修改 → 清除该角色关联的所有用户的权限缓存
- 用户角色被修改 → 清除该用户的权限缓存
- 菜单被禁用 → 清除所有相关角色的权限缓存

### 4.8 组织架构管理

> 本节内容属于系统管理模块，与 RBAC 配套使用，控制权限的数据范围。

**实体关系：**
- 公司 (Company) → 部门 (Department) → 岗位 (Position) → 员工 (Employee)
- 部门采用**闭包表 (Closure Table)** 方案存储树形结构，查询任意层级的子部门只需一次 JOIN

**部门表设计 (闭包表方案)：**

```sql
-- 部门主表
CREATE TABLE sys_dept (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    parent_id   BIGINT       NOT NULL DEFAULT 0  COMMENT '父部门ID',
    dept_name   VARCHAR(100) NOT NULL            COMMENT '部门名称',
    sort        INT          DEFAULT 0           COMMENT '排序',
    leader_id   BIGINT                           COMMENT '部门负责人ID',
    status      TINYINT      DEFAULT 1           COMMENT '0=停用 1=正常',
    create_time DATETIME
);

-- 部门路径表 (闭包表 — 快速查询所有祖先/后代)
CREATE TABLE sys_dept_closure (
    ancestor    BIGINT NOT NULL COMMENT '祖先节点ID',
    descendant  BIGINT NOT NULL COMMENT '后代节点ID',
    distance    INT    NOT NULL COMMENT '层级距离 (0=自己, 1=父子, ...)',
    PRIMARY KEY (ancestor, descendant),
    INDEX idx_descendant (descendant)
);
```

**闭包表查询示例：**

```sql
-- 查询部门ID=3 的所有子部门 (含自身)
SELECT descendant FROM sys_dept_closure WHERE ancestor = 3;

-- 查询部门ID=7 的所有上级部门 (含自身)
SELECT ancestor FROM sys_dept_closure WHERE descendant = 7;
```

**核心功能：**
- 部门 CRUD + 树形展示（开闭包表自动维护路径）
- 员工入职/离职/调岗/转正（触发审批流程）
- 用户账号管理（启用/禁用/重置密码）
- 自定义角色创建与权限分配

---

## 五、核心业务模块设计

### 5.1 考勤管理

**核心功能：**
- 打卡：GPS 定位打卡 / WiFi 打卡 / 固定 IP 打卡
- 排班：固定班次 / 弹性班次 / 自定义排班
- 考勤统计：迟到/早退/缺卡/加班/出勤天数
- 假期管理：年假/事假/病假/调休 额度管理

**关键设计：**
- 打卡记录写入 Redis 缓存 + 异步落库
- 考勤统计采用定时任务 (XXL-Job) 每日凌晨计算

### 5.2 审批流程

**基于 Flowable 工作流引擎设计：**

| 审批类型 | 流程节点示例 |
|----------|-------------|
| 请假申请 | 发起人 → 直属主管 → (≥3天)部门经理 → 人事备案 |
| 报销申请 | 发起人 → 直属主管 → 财务审核 → 出纳打款 |
| 出差申请 | 发起人 → 直属主管 → 部门经理 → 行政备案 |
| 用章申请 | 发起人 → 部门经理 → 行政审批 |
| 加班申请 | 发起人 → 直属主管 → 人事备案 |
| 采购申请 | 发起人 → 部门经理 → (≥5000)总经理 → 财务 |

**关键设计：**
- BPMN 2.0 流程图可视化 => Flowable Modeler
- 支持会签、转签、加签、撤回
- 审批超时自动提醒/自动通过

### 5.3 文档管理

**核心功能：**
- 目录树管理 (部门文档 / 个人文档 / 共享文档)
- 文件上传/下载/预览 (MinIO 存储)
- 文档权限：查看/编辑/下载/分享
- 版本管理：保留历史版本，支持回滚
- 全文检索 (Elasticsearch 可选)

### 5.4 会议管理

**核心功能：**
- 会议室管理：位置/容量/设备/状态
- 会议预约：选择会议室 + 参会人 + 时间
- 冲突检测：同时间同会议室冲突提醒
- 会议签到：扫码/定位签到
- 会议纪要：富文本编辑，关联参会人

### 5.5 任务管理

**核心功能：**
- 个人任务 / 部门任务 / 项目任务
- 任务看板 (看板视图 / 列表视图 / 日历视图)
- 子任务拆解 + 进度追踪
- 任务评论 + 附件

### 5.6 公告通知

**核心功能：**
- 公告发布：富文本编辑，支持置顶/定时发布
- 受众范围：全公司/指定部门/指定人员
- 已读/未读追踪
- 通知中心：审批通知、公告通知、@提醒 聚合展示

### 5.7 即时通讯

**核心功能：**
- 单聊/群聊
- 消息已读/未读状态
- 表情/图片/文件发送
- 消息漫游 (最近 30 天)
- WebSocket 长连接 (Netty + Redis 分布式支持)

### 5.8 数据看板

**核心功能：**
- 个人工作台：待办审批、未读消息、今日考勤、任务进度
- 管理驾驶舱：
  - 考勤统计图表 (出勤率/迟到排行)
  - 审批统计 (平均审批时长/各类型审批量)
  - 人员结构 (学历/年龄/工龄分布)
  - 部门效能分析

---

## 六、数据库设计 (核心表)

```
-- RBAC 权限体系
sys_user              # 用户表
sys_role              # 角色表
sys_menu              # 菜单/权限表
sys_user_role         # 用户-角色关联
sys_role_menu         # 角色-菜单关联
sys_dept              # 部门表
sys_position          # 岗位表

-- 考勤模块
att_clock_in          # 打卡记录
att_schedule          # 排班表
att_leave_quota       # 假期额度
att_overtime          # 加班记录

-- 审批模块
appr_form             # 审批表单定义
appr_instance         # 审批实例 (关联 Flowable 流程实例)
appr_node_record      # 审批节点记录

-- 文档模块
doc_directory         # 文档目录
doc_file              # 文档文件
doc_version           # 文档版本
doc_permission        # 文档权限

-- 会议模块
mt_room               # 会议室
mt_booking            # 会议预约
mt_attendee           # 参会人

-- 任务模块
task_project          # 项目/任务组
task_item             # 任务
task_comment          # 任务评论

-- 公告模块
announcement          # 公告
announcement_read     # 已读记录
notification          # 通知消息

-- 即时通讯
im_conversation       # 会话
im_message            # 消息记录
```

---

## 七、API 设计规范

### 7.1 RESTful 风格

```
GET    /api/v1/users            # 分页查询用户
POST   /api/v1/users            # 创建用户
PUT    /api/v1/users/{id}       # 更新用户
DELETE /api/v1/users/{id}       # 删除用户
GET    /api/v1/users/{id}       # 用户详情
```

### 7.2 统一响应格式

```json
{
  "code": 200,
  "message": "success",
  "data": {},
  "timestamp": 1716652800000
}
```

### 7.3 分页请求/响应

```json
// Request: GET /api/v1/users?page=1&size=20&keyword=张三&deptId=3
// Response:
{
  "code": 200,
  "data": {
    "records": [...],
    "total": 156,
    "page": 1,
    "size": 20
  }
}
```

---

## 八、安全设计

- **认证流程**：登录 → 验证密码 (BCrypt) → 签发 JWT (AccessToken 2h + RefreshToken 7d)
- **权限控制**：`@PreAuthorize` 注解 + 菜单级/按钮级权限
- **XSS 防护**：前端输出编码 + 后端请求过滤
- **CSRF 防护**：JWT 天然免疫 (无 Cookie)
- **SQL 注入**：MyBatis `#{}` 预编译
- **文件上传**：类型白名单 + 大小限制 + 病毒扫描(可选)
- **日志审计**：操作日志 AOP 自动记录 (谁/什么时间/做了什么/IP)

---

## 九、部署架构 (Docker Compose)

```yaml
services:
  mysql:       # MySQL 8.0
  redis:       # Redis 7.x
  rabbitmq:    # RabbitMQ 3.x
  minio:       # MinIO (文件存储)
  nginx:       # Nginx (前端 + 反向代理)
  oa-server:   # Spring Boot 后端
```

Nginx 配置：`/api` 路径代理到后端 8080 端口，其余走前端静态文件。

---

## 十、开发规范

### 10.1 分支管理
- `main` — 生产分支
- `dev` — 开发分支
- `feature/{模块}-{功能}` — 功能分支 (如 `feature/approval-leave-apply`)

### 10.2 命名规范
- Java 类：PascalCase (`AttendanceService`)
- 数据库表/字段：snake_case (`att_clock_in`, `create_time`)
- 前端组件：PascalCase (`AttendanceList.tsx`)
- API 路径：kebab-case (`/api/v1/attendance/clock-in`)
- Git 提交：`feat: 添加请假申请功能` / `fix: 修复考勤统计错误`

### 10.3 提交规范 (Conventional Commits)
```
feat:     新功能
fix:      Bug 修复
docs:     文档更新
style:    代码格式
refactor: 重构
test:     测试
chore:    构建/工具
```
