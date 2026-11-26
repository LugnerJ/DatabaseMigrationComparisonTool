DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority VARCHAR(10)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(10),
    executed_at TIMESTAMP,
    user_identity VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-10', 1, 95000, 'Active');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2019-05-22', 1, 85000, 'Active');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', '2021-03-15', 2, 70000, 'Active');

INSERT INTO projects VALUES (501, 'Database Migration', '2023-01-01', '2023-12-31', 101, 'High');
INSERT INTO projects VALUES (502, 'App Redesign', '2023-06-01', '2024-06-01', 102, 'Medium');

INSERT INTO project_tasks VALUES (1001, 501, 'Cleanup Schemas', 101, 40, '2023-02-01');
INSERT INTO project_tasks VALUES (1002, 501, 'Write Procedures', 102, 80, '2023-03-01');
INSERT INTO project_tasks VALUES (1003, 502, 'UI Mockups', 103, 120, '2023-07-01');

INSERT INTO project_assignments VALUES (2001, 501, 101, 'Lead', 100);
INSERT INTO project_assignments VALUES (2002, 501, 102, 'Developer', 160);
INSERT INTO project_assignments VALUES (2003, 502, 103, 'Designer', 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(50);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN transaction_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN server_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_actual INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_message TEXT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN effort_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE departments ADD COLUMN maintenance_day VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN verifier_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN client_app VARCHAR(50);