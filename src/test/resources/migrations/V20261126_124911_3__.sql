DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS audit_viewer;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    due_date DATE,
    status VARCHAR(50)
);

CREATE TABLE employee_performance (
    review_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    performance_score INTEGER,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER,
    role_assigned VARCHAR(100)
);

CREATE TABLE system_audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_name VARCHAR(255),
    event_timestamp TIMESTAMP,
    user_performed VARCHAR(100),
    severity_level INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON system_audit_logs TO audit_viewer;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 5000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 1000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Developer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 85000, 'Backend Developer');
INSERT INTO projects VALUES (500, 'Database Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO project_tasks VALUES (1001, 500, 101, 'Schema Design', '2023-06-01', 'Completed');
INSERT INTO project_tasks VALUES (1002, 500, 102, 'Query Optimization', '2023-07-01', 'In Progress');
INSERT INTO employee_performance VALUES (1, 101, '2023-01-10', 5, 'Excellent performance');
INSERT INTO project_assignments VALUES (1, 500, 101, 160, 'Lead');
INSERT INTO system_audit_logs VALUES (1, 'LOGIN', CURRENT_TIMESTAMP, 'admin', 1);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO system_audit_logs VALUES (2, 'ACCESS_DENIED', CURRENT_TIMESTAMP, 'guest', 3);
INSERT INTO system_audit_logs VALUES (3, 'FILE_UPLOAD', CURRENT_TIMESTAMP, 'admin', 1);
INSERT INTO system_audit_logs VALUES (4, 'PASSWORD_CHANGE', CURRENT_TIMESTAMP, 'user1', 2);
INSERT INTO system_audit_logs VALUES (5, 'SESSION_TIMEOUT', CURRENT_TIMESTAMP, 'system', 0);
INSERT INTO system_audit_logs VALUES (6, 'DB_BACKUP', CURRENT_TIMESTAMP, 'admin', 1);
INSERT INTO system_audit_logs VALUES (7, 'LOGOUT', CURRENT_TIMESTAMP, 'admin', 0);
INSERT INTO system_audit_logs VALUES (8, 'QUERY_EXECUTION', CURRENT_TIMESTAMP, 'project_manager', 1);
INSERT INTO system_audit_logs VALUES (9, 'AUTH_FAILURE', CURRENT_TIMESTAMP, 'unknown', 4);
INSERT INTO system_audit_logs VALUES (10, 'USER_CREATED', CURRENT_TIMESTAMP, 'admin', 1);
INSERT INTO system_audit_logs VALUES (11, 'TABLE_TRUNCATE', CURRENT_TIMESTAMP, 'admin', 5);
INSERT INTO system_audit_logs VALUES (12, 'SYSTEM_REBOOT', CURRENT_TIMESTAMP, 'system', 2);
INSERT INTO system_audit_logs VALUES (13, 'MAINTENANCE_MODE', CURRENT_TIMESTAMP, 'admin', 3);
INSERT INTO system_audit_logs VALUES (14, 'KEY_ROTATION', CURRENT_TIMESTAMP, 'system', 2);
INSERT INTO system_audit_logs VALUES (15, 'ENCRYPTION_UPDATE', CURRENT_TIMESTAMP, 'admin', 2);
INSERT INTO system_audit_logs VALUES (16, 'FIREWALL_UPDATE', CURRENT_TIMESTAMP, 'system', 4);
INSERT INTO system_audit_logs VALUES (17, 'CERT_RENEWAL', CURRENT_TIMESTAMP, 'admin', 1);
INSERT INTO system_audit_logs VALUES (18, 'IP_BLOCK', CURRENT_TIMESTAMP, 'system', 3);
INSERT INTO system_audit_logs VALUES (19, 'VPN_CONNECT', CURRENT_TIMESTAMP, 'remote_user', 1);
INSERT INTO system_audit_logs VALUES (20, 'VPN_DISCONNECT', CURRENT_TIMESTAMP, 'remote_user', 0);
INSERT INTO system_audit_logs VALUES (21, 'API_CALL_START', CURRENT_TIMESTAMP, 'service', 1);
INSERT INTO system_audit_logs VALUES (22, 'API_CALL_END', CURRENT_TIMESTAMP, 'service', 1);
INSERT INTO system_audit_logs VALUES (23, 'DATA_SYNC', CURRENT_TIMESTAMP, 'system', 2);
INSERT INTO system_audit_logs VALUES (24, 'CACHE_CLEAR', CURRENT_TIMESTAMP, 'admin', 2);
INSERT INTO system_audit_logs VALUES (25, 'DEBUG_LOG', CURRENT_TIMESTAMP, 'dev', 1);
INSERT INTO system_audit_logs VALUES (26, 'TOKEN_REFRESH', CURRENT_TIMESTAMP, 'user', 1);
INSERT INTO system_audit_logs VALUES (27, 'EMAIL_SENT', CURRENT_TIMESTAMP, 'system', 1);
INSERT INTO system_audit_logs VALUES (28, 'FILE_DELETE', CURRENT_TIMESTAMP, 'admin', 3);
INSERT INTO system_audit_logs VALUES (29, 'PERMISSION_CHANGE', CURRENT_TIMESTAMP, 'admin', 4);
INSERT INTO system_audit_logs VALUES (30, 'HEARTBEAT', CURRENT_TIMESTAMP, 'system', 0);
INSERT INTO system_audit_logs VALUES (31, 'LOG_PURGE', CURRENT_TIMESTAMP, 'system', 5);
INSERT INTO system_audit_logs VALUES (32, 'INDEX_OPTIMIZE', CURRENT_TIMESTAMP, 'admin', 2);
INSERT INTO system_audit_logs VALUES (33, 'NETWORK_TEST', CURRENT_TIMESTAMP, 'admin', 2);
INSERT INTO system_audit_logs VALUES (34, 'CONFIG_UPDATE', CURRENT_TIMESTAMP, 'admin', 3);
INSERT INTO system_audit_logs VALUES (35, 'LICENSE_CHECK', CURRENT_TIMESTAMP, 'system', 1);
INSERT INTO system_audit_logs VALUES (36, 'STORAGE_LIMIT', CURRENT_TIMESTAMP, 'system', 4);
INSERT INTO system_audit_logs VALUES (37, 'TEMP_TABLE_CLEANUP', CURRENT_TIMESTAMP, 'system', 1);
INSERT INTO system_audit_logs VALUES (38, 'CRON_JOB_START', CURRENT_TIMESTAMP, 'system', 1);
INSERT INTO system_audit_logs VALUES (39, 'CRON_JOB_END', CURRENT_TIMESTAMP, 'system', 1);
INSERT INTO system_audit_logs VALUES (40, 'SERVICE_RESTART', CURRENT_TIMESTAMP, 'admin', 3);
INSERT INTO system_audit_logs VALUES (41, 'SERVICE_STOP', CURRENT_TIMESTAMP, 'admin', 4);
INSERT INTO system_audit_logs VALUES (42, 'SERVICE_START', CURRENT_TIMESTAMP, 'admin', 1);
INSERT INTO system_audit_logs VALUES (43, 'USER_SUSPEND', CURRENT_TIMESTAMP, 'admin', 3);
INSERT INTO system_audit_logs VALUES (44, 'USER_ACTIVATE', CURRENT_TIMESTAMP, 'admin', 1);
INSERT INTO system_audit_logs VALUES (45, 'PROXY_CONNECT', CURRENT_TIMESTAMP, 'system', 2);
INSERT INTO system_audit_logs VALUES (46, 'PROXY_DISCONNECT', CURRENT_TIMESTAMP, 'system', 2);
INSERT INTO system_audit_logs VALUES (47, 'DATA_EXPORT', CURRENT_TIMESTAMP, 'user', 2);
INSERT INTO system_audit_logs VALUES (48, 'DATA_IMPORT', CURRENT_TIMESTAMP, 'user', 2);
INSERT INTO system_audit_logs VALUES (49, 'BATCH_PROCESSING', CURRENT_TIMESTAMP, 'system', 1);
INSERT INTO system_audit_logs VALUES (50, 'FULL_SCAN', CURRENT_TIMESTAMP, 'admin', 3)