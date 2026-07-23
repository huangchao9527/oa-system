-- =============================================
-- 审批表单流程设计器 — 数据库迁移脚本
-- 执行方式: mysql -u root -p"Ysyyrps@133209" --default-character-set=utf8mb4 oa < sql/migrate_approval_designer.sql
-- =============================================

USE oa_db;

-- =============================================
-- 1. appr_form 新增 JSON 列
-- =============================================
ALTER TABLE appr_form
    ADD COLUMN form_schema  JSON                       COMMENT '表单字段定义JSON' AFTER form_type,
    ADD COLUMN flow_nodes   JSON                       COMMENT '审批节点链JSON'   AFTER form_schema,
    ADD COLUMN initiators   JSON                       COMMENT '发起人范围JSON'   AFTER flow_nodes,
    ADD COLUMN update_time  DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP AFTER create_time;

-- =============================================
-- 2. appr_instance 新增列
-- =============================================
ALTER TABLE appr_instance
    ADD COLUMN form_data        JSON                   COMMENT '提交的表单数据JSON' AFTER summary,
    ADD COLUMN current_node_index INT    DEFAULT 0     COMMENT '当前审批节点索引(0-based)' AFTER form_data;

-- =============================================
-- 3. appr_node_record 改造
-- =============================================
ALTER TABLE appr_node_record
    ADD COLUMN node_index   INT                        COMMENT '节点索引(对应flow_nodes.nodes下标)' AFTER instance_id;

-- 将 action 枚举扩展为 PENDING/APPROVE/REJECT/SKIPPED
-- (VARCHAR 已经支持任意值，只需确保业务层写入正确值，无需 ALTER COLUMN)

-- =============================================
-- 4. 种子数据: 迁移原有 appr_form 数据，填充 form_schema/flow_nodes/initiators
-- =============================================

-- 请假表单 (id=1)
UPDATE appr_form SET
    form_schema = '{"fields":[{"key":"leaveType","label":"请假类型","type":"SELECT","required":true,"options":[{"value":"ANNUAL","label":"年假"},{"value":"SICK","label":"病假"},{"value":"PERSONAL","label":"事假"},{"value":"MARRIAGE","label":"婚假"},{"value":"MATERNITY","label":"产假"},{"value":"OTHER","label":"其他"}]},{"key":"startDate","label":"开始日期","type":"DATE","required":true},{"key":"endDate","label":"结束日期","type":"DATE","required":true},{"key":"duration","label":"请假天数","type":"NUMBER","required":true,"min":0.5,"step":0.5},{"key":"reason","label":"请假事由","type":"TEXTAREA","required":true,"maxLength":500}]}',
    flow_nodes  = '{"nodes":[{"nodeIndex":0,"nodeName":"部门经理审批","approverType":"DEPT_LEADER","multiMode":"SINGLE"},{"nodeIndex":1,"nodeName":"HR审批","approverType":"ROLE","approverRef":"hr","multiMode":"SINGLE"}]}',
    initiators  = '{}'
WHERE id = 1;

-- 报销表单 (id=2)
UPDATE appr_form SET
    form_schema = '{"fields":[{"key":"expenseType","label":"费用类型","type":"SELECT","required":true,"options":[{"value":"TRAVEL","label":"差旅费"},{"value":"MATERIAL","label":"材料费"},{"value":"MEETING","label":"会议费"},{"value":"OTHER","label":"其他"}]},{"key":"amount","label":"报销金额","type":"NUMBER","required":true,"min":0.01,"step":0.01},{"key":"receiptCount","label":"发票张数","type":"NUMBER","required":false,"min":0},{"key":"reason","label":"报销事由","type":"TEXTAREA","required":true}]}',
    flow_nodes  = '{"nodes":[{"nodeIndex":0,"nodeName":"部门经理审批","approverType":"DEPT_LEADER","multiMode":"SINGLE"},{"nodeIndex":1,"nodeName":"财务审批","approverType":"ROLE","approverRef":"finance","multiMode":"SINGLE"}]}',
    initiators  = '{}'
WHERE id = 2;

-- 出差表单 (id=3)
UPDATE appr_form SET
    form_schema = '{"fields":[{"key":"destination","label":"出差目的地","type":"TEXT","required":true,"maxLength":200},{"key":"startDate","label":"开始日期","type":"DATE","required":true},{"key":"endDate","label":"结束日期","type":"DATE","required":true},{"key":"days","label":"出差天数","type":"NUMBER","required":true,"min":1},{"key":"purpose","label":"出差目的","type":"TEXTAREA","required":true}]}',
    flow_nodes  = '{"nodes":[{"nodeIndex":0,"nodeName":"部门经理审批","approverType":"DEPT_LEADER","multiMode":"SINGLE"},{"nodeIndex":1,"nodeName":"HR审批","approverType":"ROLE","approverRef":"hr","multiMode":"SINGLE"}]}',
    initiators  = '{}'
WHERE id = 3;

-- 用印表单 (id=4)
UPDATE appr_form SET
    form_schema = '{"fields":[{"key":"sealType","label":"印章类型","type":"SELECT","required":true,"options":[{"value":"COMPANY","label":"公章"},{"value":"FINANCE","label":"财务章"},{"value":"CONTRACT","label":"合同章"},{"value":"LEGAL","label":"法人章"}]},{"key":"documentName","label":"文件名称","type":"TEXT","required":true},{"key":"copies","label":"用印份数","type":"NUMBER","required":true,"min":1},{"key":"purpose","label":"用印事由","type":"TEXTAREA","required":true}]}',
    flow_nodes  = '{"nodes":[{"nodeIndex":0,"nodeName":"部门经理审批","approverType":"DEPT_LEADER","multiMode":"SINGLE"},{"nodeIndex":1,"nodeName":"行政审批","approverType":"ROLE","approverRef":"admin","multiMode":"SINGLE"}]}',
    initiators  = '{}'
WHERE id = 4;

-- 加班表单 (id=5)
UPDATE appr_form SET
    form_schema = '{"fields":[{"key":"startDate","label":"开始日期","type":"DATE","required":true},{"key":"endDate","label":"结束日期","type":"DATE","required":true},{"key":"hours","label":"加班时长(小时)","type":"NUMBER","required":true,"min":0.5,"step":0.5},{"key":"reason","label":"加班事由","type":"TEXTAREA","required":true}]}',
    flow_nodes  = '{"nodes":[{"nodeIndex":0,"nodeName":"部门经理审批","approverType":"DEPT_LEADER","multiMode":"SINGLE"},{"nodeIndex":1,"nodeName":"HR审批","approverType":"ROLE","approverRef":"hr","multiMode":"SINGLE"}]}',
    initiators  = '{}'
WHERE id = 5;

-- 采购表单 (id=6)
UPDATE appr_form SET
    form_schema = '{"fields":[{"key":"itemName","label":"采购物品","type":"TEXT","required":true},{"key":"quantity","label":"数量","type":"NUMBER","required":true,"min":1},{"key":"estimatedAmount","label":"预估金额","type":"NUMBER","required":true,"min":0.01,"step":0.01},{"key":"reason","label":"采购事由","type":"TEXTAREA","required":true}]}',
    flow_nodes  = '{"nodes":[{"nodeIndex":0,"nodeName":"部门经理审批","approverType":"DEPT_LEADER","multiMode":"SINGLE"},{"nodeIndex":1,"nodeName":"财务审批","approverType":"ROLE","approverRef":"finance","multiMode":"SINGLE"}]}',
    initiators  = '{}'
WHERE id = 6;

-- =============================================
-- 5. 补填 appr_instance.current_node_index (基于现有已通过/已驳回记录)
-- =============================================
-- 已结束的实例默认设为最大节点索引
UPDATE appr_instance SET current_node_index = 1 WHERE status IN ('APPROVED','REJECTED','CANCELLED');
