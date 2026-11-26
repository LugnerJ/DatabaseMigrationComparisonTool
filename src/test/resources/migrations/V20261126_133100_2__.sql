DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP ROLE IF EXISTS app_user;
CREATE ROLE manager_role;
CREATE ROLE staff_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INT,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    comment_date TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    hours_allocated INT
);
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT, UPDATE ON projects TO staff_role;
GRANT SELECT ON project_members TO staff_role;
GRANT SELECT, UPDATE ON project_tasks TO staff_role;
GRANT SELECT, INSERT ON task_comments TO staff_role;
GRANT SELECT ON project_assignments TO staff_role;
GRANT manager_role TO app_user;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Johnson', 'bob@company.com', 70000.00);
INSERT INTO departments (department_id, department_name, budget, manager_id) VALUES (10, 'Engineering', 500000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, department_id, status) VALUES (100, 'Cloud Migration', '2023-01-01', 10, 'Active');
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (500, 100, 'Define Architecture', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (501, 100, 'Database Setup', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (502, 100, 'API Development', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (503, 100, 'Frontend Integration', 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (504, 100, 'Security Audit', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (505, 100, 'Load Testing', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (506, 100, 'Documentation', 4);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (507, 100, 'Deployment', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (508, 100, 'User Acceptance', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (509, 100, 'Bug Fixing', 1);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, comment_date) VALUES (1, 500, 1, 'Initial draft approved', CURRENT_TIMESTAMP);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, comment_date) VALUES (2, 501, 2, 'Schema creation started', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated) VALUES (1, 500, 1, 20);
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_allocated) VALUES (2, 501, 2, 40);
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (1, 100, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (2, 100, 2, 'Developer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN deadline TIMESTAMP;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN is_remote SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN is_read SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN completion_percentage SET DEFAULT 0;
CREATE TABLE logs (log_id INT PRIMARY KEY, action VARCHAR(100), log_time TIMESTAMP);
ALTER TABLE logs ADD COLUMN user_name VARCHAR(100);
ALTER TABLE logs ADD COLUMN status_code INT;
ALTER TABLE logs ADD COLUMN detail TEXT;
ALTER TABLE logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE logs ADD COLUMN system_module VARCHAR(50);
ALTER TABLE logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN duration_ms INT;
ALTER TABLE logs ADD COLUMN retry_count INT;
ALTER TABLE logs ADD COLUMN transaction_ref VARCHAR(50);
ALTER TABLE logs ADD COLUMN error_code VARCHAR(20);
ALTER TABLE logs ADD COLUMN target_table VARCHAR(50);
ALTER TABLE logs ADD COLUMN record_id INT;
ALTER TABLE logs ADD COLUMN change_type VARCHAR(20);
ALTER TABLE logs ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE logs ADD COLUMN version VARCHAR(10);
ALTER TABLE logs ADD COLUMN client_app VARCHAR(50);
ALTER TABLE logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN correlation_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN error_msg TEXT;
ALTER TABLE logs ADD COLUMN stack_trace TEXT;
ALTER TABLE logs ADD COLUMN debug_info TEXT;
ALTER TABLE logs ADD COLUMN performance_metric NUMERIC(10,4);
ALTER TABLE logs ADD COLUMN cache_hit BOOLEAN;
ALTER TABLE logs ADD COLUMN compression_ratio NUMERIC(5,2);
ALTER TABLE logs ADD COLUMN encryption_level INT;
ALTER TABLE logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE logs ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE logs ADD COLUMN ttl_days INT;
ALTER TABLE logs ADD COLUMN storage_bucket VARCHAR(100);
ALTER TABLE logs ADD COLUMN blob_reference VARCHAR(255);
ALTER TABLE logs ADD COLUMN checksum VARCHAR(64);
ALTER TABLE logs ADD COLUMN signature VARCHAR(255);
ALTER TABLE logs ADD COLUMN certificate_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN issuer_name VARCHAR(100);
ALTER TABLE logs ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE logs ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE logs ADD COLUMN retention_policy VARCHAR(50);
ALTER TABLE logs ADD COLUMN purge_date DATE;
ALTER TABLE logs ADD COLUMN backup_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN replication_node VARCHAR(50);
ALTER TABLE logs ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE logs ADD COLUMN network_latency INT;
ALTER TABLE logs ADD COLUMN packet_loss NUMERIC(5,2);
ALTER TABLE logs ADD COLUMN retry_policy VARCHAR(50);
ALTER TABLE logs ADD COLUMN queue_name VARCHAR(50);
ALTER TABLE logs ADD COLUMN topic_name VARCHAR(100);
ALTER TABLE logs ADD COLUMN message_id VARCHAR(100);
ALTER TABLE logs ADD COLUMN payload_type VARCHAR(50);
ALTER TABLE logs ADD COLUMN schema_version VARCHAR(10);
ALTER TABLE logs ADD COLUMN field_mask TEXT;
ALTER TABLE logs ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE logs ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE logs ADD COLUMN feature_flag VARCHAR(50);
ALTER TABLE logs ADD COLUMN tenant_id VARCHAR(50);
ALTER TABLE logs ADD COLUMN subscription_id VARCHAR(50);
ALTER TABLE logs ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE logs ADD COLUMN usage_quota INT;
ALTER TABLE logs ADD COLUMN limit_tier VARCHAR(20);
ALTER TABLE logs ADD COLUMN support_ticket_id VARCHAR(50)