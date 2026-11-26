DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary DECIMAL(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(200),
    assignment_date DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'john@company.com', 85000.00, 1, '2020-01-01', TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane@company.com', 95000.00, 1, '2019-05-15', TRUE);
INSERT INTO projects VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 102);
INSERT INTO tasks VALUES (1001, 501, 'Setup Kubernetes', 101, 'IN_PROGRESS', '2023-06-01 17:00:00');
INSERT INTO tasks VALUES (1002, 501, 'Configure Networking', 101, 'PENDING', '2023-06-15 17:00:00');
INSERT INTO project_assignments VALUES (9001, 501, 101, 'Lead Developer', '2023-01-05');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('INSERT', 'departments', 'Initial load');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('INSERT', 'employees', 'Initial load');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('INSERT', 'projects', 'Initial load');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('INSERT', 'tasks', 'Initial load');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate DECIMAL(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN user_performed VARCHAR(100);

-- Extensive placeholder logic for schema extension requirements
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('UPDATE', 'SCHEMA', 'Added columns to tables');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('UPDATE', 'departments', 'Added internal_code');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('UPDATE', 'employees', 'Added phone_number');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('UPDATE', 'projects', 'Added budget_estimate');
INSERT INTO audit_logs (action_type, target_table, details) VALUES ('UPDATE', 'tasks', 'Added estimated_hours');