-- =============================================
-- 企业 OA 办公系统 - 数据库初始化脚本
-- =============================================

CREATE DATABASE IF NOT EXISTS oa_db
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE oa_db;

-- =============================================
-- 系统管理：RBAC 权限体系
-- =============================================

-- 用户表
CREATE TABLE IF NOT EXISTS sys_user (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    employee_id VARCHAR(8)   NOT NULL UNIQUE     COMMENT '工号',
    username    VARCHAR(50)  NOT NULL UNIQUE     COMMENT '登录账号',
    password    VARCHAR(200) NOT NULL            COMMENT 'BCrypt 加密密码',
    real_name   VARCHAR(50)                      COMMENT '真实姓名',
    email       VARCHAR(100)                     COMMENT '邮箱',
    phone       VARCHAR(20)                      COMMENT '手机号',
    dept_id     BIGINT                           COMMENT '所属部门ID',
    avatar      VARCHAR(500)                     COMMENT '头像URL',
    status      TINYINT      DEFAULT 1           COMMENT '0=禁用 1=正常',
    remark      VARCHAR(500)                     COMMENT '备注',
    create_by   VARCHAR(64)                      COMMENT '创建人',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    update_by   VARCHAR(64)                      COMMENT '更新人',
    update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted     TINYINT      DEFAULT 0           COMMENT '0=未删除 1=已删除',
    UNIQUE KEY uk_username (username),
    INDEX idx_dept_id (dept_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 角色表
CREATE TABLE IF NOT EXISTS sys_role (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    role_name   VARCHAR(30)  NOT NULL            COMMENT '角色名称',
    role_key    VARCHAR(100) NOT NULL            COMMENT '角色标识',
    role_sort   INT          DEFAULT 0           COMMENT '排序',
    data_scope  VARCHAR(30)  DEFAULT 'SCOPE_SELF' COMMENT '数据范围: SCOPE_ALL/SCOPE_COMPANY/SCOPE_DEPT_AND_CHILD/SCOPE_DEPT/SCOPE_SELF',
    status      TINYINT      DEFAULT 1           COMMENT '0=停用 1=正常',
    remark      VARCHAR(500)                     COMMENT '备注',
    create_by   VARCHAR(64),
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    update_by   VARCHAR(64),
    update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted     TINYINT      DEFAULT 0,
    UNIQUE KEY uk_role_key (role_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色表';

-- 菜单表
CREATE TABLE IF NOT EXISTS sys_menu (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    parent_id   BIGINT       NOT NULL DEFAULT 0  COMMENT '父菜单ID',
    menu_name   VARCHAR(50)  NOT NULL            COMMENT '菜单名称',
    menu_type   CHAR(1)      NOT NULL            COMMENT 'M=目录 C=菜单 B=按钮',
    path        VARCHAR(200)                     COMMENT '前端路由路径',
    component   VARCHAR(255)                     COMMENT '前端组件路径',
    perms       VARCHAR(100)                     COMMENT '权限标识',
    icon        VARCHAR(100)                     COMMENT '菜单图标',
    sort        INT          DEFAULT 0           COMMENT '排序',
    visible     TINYINT      DEFAULT 1           COMMENT '0=隐藏 1=显示',
    status      TINYINT      DEFAULT 1           COMMENT '0=停用 1=正常',
    create_by   VARCHAR(64),
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    update_by   VARCHAR(64),
    update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted     TINYINT      DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='菜单表';

-- 部门表
CREATE TABLE IF NOT EXISTS sys_dept (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    parent_id   BIGINT       NOT NULL DEFAULT 0  COMMENT '父部门ID',
    dept_name   VARCHAR(100) NOT NULL            COMMENT '部门名称',
    sort        INT          DEFAULT 0           COMMENT '排序',
    leader_id   BIGINT                           COMMENT '部门负责人ID',
    status      TINYINT      DEFAULT 1           COMMENT '0=停用 1=正常',
    create_by   VARCHAR(64),
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    update_by   VARCHAR(64),
    update_time DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    deleted     TINYINT      DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='部门表';

-- 用户-角色关联表
CREATE TABLE IF NOT EXISTS sys_user_role (
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    PRIMARY KEY (user_id, role_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户-角色关联';

-- 角色-菜单关联表
CREATE TABLE IF NOT EXISTS sys_role_menu (
    role_id BIGINT NOT NULL,
    menu_id BIGINT NOT NULL,
    PRIMARY KEY (role_id, menu_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色-菜单关联';

-- =============================================
-- 考勤管理
-- =============================================
CREATE TABLE IF NOT EXISTS att_clock_in (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    user_id     BIGINT       NOT NULL            COMMENT '用户ID',
    dept_id     BIGINT                           COMMENT '部门ID',
    clock_date  DATE         NOT NULL            COMMENT '打卡日期',
    clock_in    DATETIME                         COMMENT '上班打卡时间',
    clock_out   DATETIME                         COMMENT '下班打卡时间',
    status      VARCHAR(20)  DEFAULT 'NORMAL'    COMMENT 'NORMAL/LATE/EARLY/MISS',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_date (user_id, clock_date),
    INDEX idx_dept_date (dept_id, clock_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='打卡记录';

CREATE TABLE IF NOT EXISTS att_schedule (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(50)  NOT NULL            COMMENT '班次名称',
    start_time  TIME         NOT NULL            COMMENT '上班时间',
    end_time    TIME         NOT NULL            COMMENT '下班时间',
    type        VARCHAR(20)  DEFAULT 'FIXED'     COMMENT 'FIXED/FLEXIBLE',
    status      TINYINT      DEFAULT 1,
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='排班表';

CREATE TABLE IF NOT EXISTS att_leave_quota (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    user_id     BIGINT       NOT NULL            COMMENT '用户ID',
    year        INT          NOT NULL            COMMENT '年份',
    annual      DECIMAL(5,1) DEFAULT 0           COMMENT '年假天数',
    sick        DECIMAL(5,1) DEFAULT 0           COMMENT '病假天数',
    personal    DECIMAL(5,1) DEFAULT 0           COMMENT '事假天数',
    used_annual DECIMAL(5,1) DEFAULT 0           COMMENT '已用年假',
    used_sick   DECIMAL(5,1) DEFAULT 0           COMMENT '已用病假',
    used_personal DECIMAL(5,1) DEFAULT 0         COMMENT '已用事假',
    UNIQUE KEY uk_user_year (user_id, year)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='假期额度';

-- =============================================
-- 审批管理
-- =============================================
CREATE TABLE IF NOT EXISTS appr_form (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    form_name   VARCHAR(100) NOT NULL            COMMENT '表单名称',
    form_key    VARCHAR(50)  NOT NULL            COMMENT '表单标识',
    form_type   VARCHAR(20)  NOT NULL            COMMENT 'LEAVE/EXPENSE/TRAVEL/SEAL/OVERTIME/PURCHASE',
    status      TINYINT      DEFAULT 1,
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='审批表单定义';

CREATE TABLE IF NOT EXISTS appr_instance (
    id              BIGINT       PRIMARY KEY AUTO_INCREMENT,
    form_id         BIGINT       NOT NULL        COMMENT '表单ID',
    process_def_id  VARCHAR(100)                 COMMENT 'Flowable 流程定义ID',
    process_inst_id VARCHAR(100)                 COMMENT 'Flowable 流程实例ID',
    applicant_id    BIGINT       NOT NULL        COMMENT '申请人ID',
    title           VARCHAR(200) NOT NULL        COMMENT '审批标题',
    status          VARCHAR(20)  DEFAULT 'PENDING' COMMENT 'PENDING/APPROVED/REJECTED/CANCELLED',
    summary         TEXT                         COMMENT '审批摘要JSON',
    create_time     DATETIME     DEFAULT CURRENT_TIMESTAMP,
    update_time     DATETIME     DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_applicant (applicant_id),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='审批实例';

CREATE TABLE IF NOT EXISTS appr_leave (
    id              BIGINT       PRIMARY KEY AUTO_INCREMENT,
    instance_id     BIGINT       NOT NULL            COMMENT '关联审批实例ID',
    leave_type      VARCHAR(20)  NOT NULL            COMMENT 'ANNUAL/SICK/PERSONAL/MARRIAGE/MATERNITY/OTHER',
    start_date      DATE         NOT NULL            COMMENT '开始日期',
    end_date        DATE         NOT NULL            COMMENT '结束日期',
    duration        DECIMAL(5,1) NOT NULL            COMMENT '请假天数',
    reason          VARCHAR(500)                     COMMENT '请假原因',
    create_time     DATETIME     DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_instance (instance_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='请假表单数据';

CREATE TABLE IF NOT EXISTS appr_node_record (
    id              BIGINT       PRIMARY KEY AUTO_INCREMENT,
    instance_id     BIGINT       NOT NULL            COMMENT '关联审批实例ID',
    node_name       VARCHAR(100) NOT NULL            COMMENT '节点名称',
    task_id         VARCHAR(100)                     COMMENT 'Flowable任务ID',
    approver_id     BIGINT                           COMMENT '审批人ID',
    approver_name   VARCHAR(50)                      COMMENT '审批人姓名',
    action          VARCHAR(20)                      COMMENT 'APPROVE/REJECT',
    comment         VARCHAR(500)                     COMMENT '审批意见',
    action_time     DATETIME                         COMMENT '操作时间',
    create_time     DATETIME     DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_instance (instance_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='审批节点记录';

-- =============================================
-- 审批明细表
-- =============================================
CREATE TABLE IF NOT EXISTS appr_expense (
    id             BIGINT        PRIMARY KEY AUTO_INCREMENT,
    instance_id    BIGINT        NOT NULL            COMMENT '审批实例ID',
    expense_type   VARCHAR(30)                       COMMENT '费用类型: TRAVEL/MATERIAL/MEETING/OTHER',
    amount         DECIMAL(12,2) NOT NULL DEFAULT 0  COMMENT '报销金额',
    reason         TEXT                              COMMENT '报销事由',
    receipt_count  INT           DEFAULT 0           COMMENT '发票张数',
    create_time    DATETIME      DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_instance (instance_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='报销申请明细';

CREATE TABLE IF NOT EXISTS appr_travel (
    id             BIGINT        PRIMARY KEY AUTO_INCREMENT,
    instance_id    BIGINT        NOT NULL            COMMENT '审批实例ID',
    destination    VARCHAR(200)  NOT NULL            COMMENT '出差目的地',
    start_date     DATE          NOT NULL            COMMENT '开始日期',
    end_date       DATE          NOT NULL            COMMENT '结束日期',
    days           INT           NOT NULL DEFAULT 1  COMMENT '出差天数',
    purpose        TEXT                              COMMENT '出差目的',
    create_time    DATETIME      DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_instance (instance_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='出差申请明细';

CREATE TABLE IF NOT EXISTS appr_seal (
    id             BIGINT        PRIMARY KEY AUTO_INCREMENT,
    instance_id    BIGINT        NOT NULL            COMMENT '审批实例ID',
    seal_type      VARCHAR(50)   NOT NULL            COMMENT '印章类型: COMPANY/CONTRACT/FINANCE/LEGAL',
    doc_name       VARCHAR(200)  NOT NULL            COMMENT '文件名称',
    copies         INT           DEFAULT 1           COMMENT '份数',
    reason         TEXT                              COMMENT '用章事由',
    create_time    DATETIME      DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_instance (instance_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用章申请明细';

CREATE TABLE IF NOT EXISTS appr_overtime (
    id             BIGINT        PRIMARY KEY AUTO_INCREMENT,
    instance_id    BIGINT        NOT NULL            COMMENT '审批实例ID',
    start_time     DATETIME      NOT NULL            COMMENT '开始时间',
    end_time       DATETIME      NOT NULL            COMMENT '结束时间',
    hours          DECIMAL(5,2)  NOT NULL DEFAULT 0  COMMENT '加班时长(小时)',
    reason         TEXT                              COMMENT '加班原因',
    create_time    DATETIME      DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_instance (instance_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='加班申请明细';

CREATE TABLE IF NOT EXISTS appr_purchase (
    id              BIGINT        PRIMARY KEY AUTO_INCREMENT,
    instance_id     BIGINT        NOT NULL            COMMENT '审批实例ID',
    item_name       VARCHAR(200)  NOT NULL            COMMENT '物品名称',
    quantity        INT           NOT NULL DEFAULT 1  COMMENT '数量',
    estimated_amount DECIMAL(12,2) NOT NULL DEFAULT 0 COMMENT '预估金额',
    reason          TEXT                             COMMENT '采购原因',
    create_time     DATETIME      DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_instance (instance_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='采购申请明细';

-- =============================================
-- 任务管理
-- =============================================
CREATE TABLE IF NOT EXISTS task_info (
    id              BIGINT        PRIMARY KEY AUTO_INCREMENT,
    title           VARCHAR(200)  NOT NULL            COMMENT '任务标题',
    content         TEXT                              COMMENT '任务内容',
    creator_id      BIGINT        NOT NULL            COMMENT '创建人ID',
    assignee_id     BIGINT                            COMMENT '指派人ID',
    priority        VARCHAR(10)   DEFAULT 'MEDIUM'    COMMENT 'HIGH/MEDIUM/LOW',
    status          VARCHAR(20)   DEFAULT 'PENDING'   COMMENT 'PENDING/IN_PROGRESS/COMPLETED/CANCELLED',
    deadline        DATETIME                          COMMENT '截止时间',
    completed_time  DATETIME                          COMMENT '完成时间',
    create_time     DATETIME      DEFAULT CURRENT_TIMESTAMP,
    update_time     DATETIME                          COMMENT '更新时间',
    deleted         TINYINT       DEFAULT 0,
    INDEX idx_creator (creator_id),
    INDEX idx_assignee (assignee_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='任务';

-- =============================================
-- 文档管理
-- =============================================
CREATE TABLE IF NOT EXISTS doc_directory (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    parent_id   BIGINT       DEFAULT 0           COMMENT '父目录ID',
    name        VARCHAR(100) NOT NULL            COMMENT '目录名称',
    type        VARCHAR(20)  DEFAULT 'DEPT'      COMMENT 'DEPT/PERSONAL/SHARED',
    dept_id     BIGINT                           COMMENT '所属部门',
    create_by   BIGINT                           COMMENT '创建人',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    deleted     TINYINT      DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='文档目录';

CREATE TABLE IF NOT EXISTS doc_file (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    dir_id      BIGINT       NOT NULL            COMMENT '所属目录',
    file_name   VARCHAR(200) NOT NULL            COMMENT '文件名称',
    file_path   VARCHAR(500) NOT NULL            COMMENT 'MinIO 存储路径',
    file_size   BIGINT                           COMMENT '文件大小(字节)',
    file_type   VARCHAR(50)                      COMMENT '文件类型',
    version     INT          DEFAULT 1           COMMENT '当前版本号',
    create_by   BIGINT                           COMMENT '上传人',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    deleted     TINYINT      DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='文档文件';

-- =============================================
-- 会议管理
-- =============================================
CREATE TABLE IF NOT EXISTS mt_room (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(100) NOT NULL            COMMENT '会议室名称',
    location    VARCHAR(200)                     COMMENT '位置',
    capacity    INT          DEFAULT 10          COMMENT '容量',
    equipment   VARCHAR(500)                     COMMENT '设备',
    status      TINYINT      DEFAULT 1           COMMENT '0=禁用 1=可用',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='会议室';

CREATE TABLE IF NOT EXISTS mt_booking (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    room_id     BIGINT       NOT NULL            COMMENT '会议室ID',
    title       VARCHAR(200) NOT NULL            COMMENT '会议标题',
    booker_id   BIGINT       NOT NULL            COMMENT '预约人',
    start_time  DATETIME     NOT NULL            COMMENT '开始时间',
    end_time    DATETIME     NOT NULL            COMMENT '结束时间',
    status      VARCHAR(20)  DEFAULT 'BOOKED'    COMMENT 'BOOKED/CANCELLED/CHECKED_IN',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='会议预约';

-- =============================================
-- 公告通知
-- =============================================
CREATE TABLE IF NOT EXISTS announcement (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    title       VARCHAR(200) NOT NULL            COMMENT '标题',
    content     TEXT                             COMMENT '内容',
    publisher   BIGINT       NOT NULL            COMMENT '发布人',
    scope_type  VARCHAR(20)  DEFAULT 'ALL'       COMMENT 'ALL/DEPT/USER',
    scope_value VARCHAR(500)                     COMMENT '范围值(部门ID列表)',
    is_top      TINYINT      DEFAULT 0           COMMENT '0=否 1=置顶',
    publish_time DATETIME                        COMMENT '发布时间(null=立即)',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    deleted     TINYINT      DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='公告';

CREATE TABLE IF NOT EXISTS notification (
    id          BIGINT       PRIMARY KEY AUTO_INCREMENT,
    user_id     BIGINT       NOT NULL            COMMENT '接收人',
    type        VARCHAR(30)  NOT NULL            COMMENT 'APPROVAL/ANNOUNCEMENT/AT/SYSTEM',
    title       VARCHAR(200) NOT NULL            COMMENT '通知标题',
    content     VARCHAR(500)                     COMMENT '通知内容',
    is_read     TINYINT      DEFAULT 0           COMMENT '0=未读 1=已读',
    create_time DATETIME     DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_read (user_id, is_read)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='通知消息';

-- =============================================
-- 初始数据
-- =============================================

-- 默认角色 (密码均为 BCrypt 加密，原文: admin123)
INSERT INTO sys_user (id, employee_id, username, password, real_name, status) VALUES
(1, 'A001', 'admin', '$2b$10$mbn3BRlCtiteHjGfLVkFCOAMdGiuZgYVsEsWMsH3qs297wVUVnAra', '超级管理员', 1);
-- 默认密码: 123456 (BCrypt 哈希由 bcryptjs 生成)，首次登录后请修改

INSERT INTO sys_role (id, role_name, role_key, role_sort, data_scope, status, remark) VALUES
(1, '超级管理员', 'super_admin', 1, 'SCOPE_ALL', 1, '系统内置超级管理员'),
(2, '公司管理员', 'company_admin', 2, 'SCOPE_COMPANY', 1, '公司级管理者'),
(3, '部门主管', 'dept_manager', 3, 'SCOPE_DEPT_AND_CHILD', 1, '部门级管理者'),
(4, '普通员工', 'employee', 4, 'SCOPE_SELF', 1, '默认角色');

INSERT INTO sys_user_role (user_id, role_id) VALUES (1, 1);

-- 默认部门
INSERT INTO sys_dept (id, parent_id, dept_name, sort, status) VALUES
(1, 0, '总公司', 1, 1),
(2, 1, '技术部', 1, 1),
(3, 1, '人事部', 2, 1),
(4, 1, '财务部', 3, 1),
(5, 1, '行政部', 4, 1);

-- 默认菜单
INSERT INTO sys_menu (id, parent_id, menu_name, menu_type, path, component, perms, icon, sort, status) VALUES
(14, 0, '工作台', 'C', '/dashboard', 'dashboard/index', 'dashboard:view', 'DashboardOutlined', 0, 1),
(1, 0, '系统管理', 'M', '/system', NULL, NULL, 'SettingOutlined', 1, 1),
(2, 1, '用户管理', 'C', 'user', 'system/user/index', 'system:user:list', 'UserOutlined', 1, 1),
(3, 1, '角色管理', 'C', 'role', 'system/role/index', 'system:role:list', 'TeamOutlined', 2, 1),
(4, 1, '菜单管理', 'C', 'menu', 'system/menu/index', 'system:menu:list', 'MenuOutlined', 3, 1),
(5, 1, '部门管理', 'C', 'dept', 'system/dept/index', 'system:dept:list', 'ApartmentOutlined', 4, 1),
(6, 0, '考勤管理', 'M', '/attendance', NULL, NULL, 'ClockCircleOutlined', 2, 1),
(12, 6, '排班管理', 'C', 'schedule', 'attendance/schedule/index', 'attendance:schedule:list', 'ScheduleOutlined', 0, 1),
(7, 6, '打卡记录', 'C', 'clock', 'attendance/clock/index', 'attendance:clock:list', 'FieldTimeOutlined', 1, 1),
(13, 6, '请假额度', 'C', 'leave', 'attendance/leave/index', 'attendance:leave:list', 'CalculatorOutlined', 3, 1),
(8, 6, '考勤统计', 'C', 'report', 'attendance/report/index', 'attendance:report:view', 'BarChartOutlined', 4, 1),
(9, 0, '审批管理', 'M', '/approval', NULL, NULL, 'AuditOutlined', 3, 1),
(10, 9, '发起审批', 'C', 'apply', 'approval/apply/index', 'approval:apply:add', 'FormOutlined', 1, 1),
(11, 9, '我的审批', 'C', 'todo', 'approval/todo/index', 'approval:todo:list', 'SolutionOutlined', 2, 1),
(27, 9, '审批设计', 'C', 'designer', 'approval/designer/index', 'approval:design:manage', 'FormOutlined', 3, 1);

-- 超级管理员拥有所有菜单权限
INSERT INTO sys_role_menu (role_id, menu_id) VALUES
(1,1),(1,2),(1,3),(1,4),(1,5),
(1,6),(1,7),(1,8),(1,9),(1,10),(1,11),(1,12),(1,13),(1,14),(1,27);

-- 审批表单定义初始化
INSERT INTO appr_form (id, form_name, form_key, form_type, status) VALUES
(1, '请假申请', 'leave', 'LEAVE', 1),
(2, '报销申请', 'expense', 'EXPENSE', 1),
(3, '出差申请', 'travel', 'TRAVEL', 1),
(4, '用章申请', 'seal', 'SEAL', 1),
(5, '加班申请', 'overtime', 'OVERTIME', 1),
(6, '采购申请', 'purchase', 'PURCHASE', 1);

-- 文档管理菜单
INSERT INTO sys_menu (id, parent_id, menu_name, menu_type, path, component, perms, icon, sort, status) VALUES
(15, 0, '文档管理', 'M', '/document', NULL, NULL, 'FolderOutlined', 4, 1),
(16, 15, '文档中心', 'C', 'index', 'document/index', 'document:list', 'FileOutlined', 1, 1),
(17, 15, '我的文件', 'C', 'my', 'document/my', 'document:my', 'FileTextOutlined', 2, 1);

-- 会议管理菜单
INSERT INTO sys_menu (id, parent_id, menu_name, menu_type, path, component, perms, icon, sort, status) VALUES
(18, 0, '会议管理', 'M', '/meeting', NULL, NULL, 'VideoCameraOutlined', 5, 1),
(19, 18, '会议室管理', 'C', 'room', 'meeting/room', 'meeting:room:list', 'HomeOutlined', 1, 1),
(20, 18, '会议预约', 'C', 'booking', 'meeting/booking', 'meeting:booking:list', 'CalendarOutlined', 2, 1);

-- 任务管理菜单
INSERT INTO sys_menu (id, parent_id, menu_name, menu_type, path, component, perms, icon, sort, status) VALUES
(21, 0, '任务管理', 'M', '/task', NULL, NULL, 'ProjectOutlined', 6, 1),
(22, 21, '我的任务', 'C', 'index', 'task/index', 'task:list', 'CarryOutOutlined', 1, 1);

-- 公告通知菜单
INSERT INTO sys_menu (id, parent_id, menu_name, menu_type, path, component, perms, icon, sort, status) VALUES
(23, 0, '公告通知', 'M', '/notice', NULL, NULL, 'BellOutlined', 7, 1),
(24, 23, '公告管理', 'C', 'announcement', 'notice/announcement', 'notice:announcement:list', 'SoundOutlined', 1, 1),
(25, 23, '消息中心', 'C', 'list', 'notice/list', 'notice:list', 'MailOutlined', 2, 1);

-- 普通员工拥有基础菜单权限
INSERT INTO sys_role_menu (role_id, menu_id) VALUES
(4,14),
(4,6),(4,7),(4,8),(4,12),(4,13),
(4,9),(4,10),(4,11),
(4,15),(4,16),(4,17),
(4,18),(4,19),(4,20),
(4,21),(4,22),
(4,23),(4,24),(4,25);

-- 超级管理员拥有所有新菜单权限
INSERT INTO sys_role_menu (role_id, menu_id) VALUES
(1,15),(1,16),(1,17),(1,18),(1,19),(1,20),(1,21),(1,22),(1,23),(1,24),(1,25);
