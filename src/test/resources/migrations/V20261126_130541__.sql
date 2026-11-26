DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    notes TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    record_id INTEGER,
    executed_by VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 101);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 102);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 95000, 'Director', TRUE, '555-0101', 'Bob Smith');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 2, 85000, 'Manager', TRUE, '555-0102', 'Alice Smith');

INSERT INTO projects VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1, 101, 'Active', 'Strategic initiative', 1000000, 'Deliver core product');

INSERT INTO tasks VALUES (1, 1, 101, 'Initialize DB', 40, 35, '2023-02-01 17:00:00', TRUE, 10, NULL);

INSERT INTO project_assignments VALUES (1, 1, 102, 'Developer', 160);

INSERT INTO task_comments VALUES (1, 1, 102, 'Database schema finalized', CURRENT_TIMESTAMP);

INSERT INTO audit_logs (event_type, table_name, record_id, executed_by, ip_address, session_id) VALUES ('INSERT', 'tasks', 1, 'admin', '127.0.0.1', 'sess_001');

INSERT INTO audit_logs (event_type, table_name, record_id, executed_by, ip_address, session_id) VALUES ('UPDATE', 'projects', 1, 'manager', '127.0.0.1', 'sess_002');

INSERT INTO audit_logs (event_type, table_name, record_id, executed_by, ip_address, session_id) VALUES ('DELETE', 'task_comments', 99, 'admin', '192.168.1.1', 'sess_003');

INSERT INTO audit_logs (event_type, table_name, record_id, executed_by, ip_address, session_id) VALUES ('INSERT', 'employees', 103, 'admin', '10.0.0.1', 'sess_004');

INSERT INTO audit_logs (event_type, table_name, record_id, executed_by, ip_address, session_id) VALUES ('UPDATE', 'departments', 1, 'admin', '10.0.0.2', 'sess_005');

INSERT INTO audit_logs (event_type, table_name, record_id, executed_by, ip_address, session_id) VALUES ('INSERT', 'projects', 2, 'manager', '10.0.0.3', 'sess_006');