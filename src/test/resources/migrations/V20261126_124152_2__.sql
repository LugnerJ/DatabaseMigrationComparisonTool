DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    user_name VARCHAR(100),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE ON project_tasks TO staff_member;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments VALUES (2, 'Marketing', 200000.00, 'Building B');
INSERT INTO departments VALUES (3, 'HR', 100000.00, 'Building C');
INSERT INTO departments VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO departments VALUES (5, 'IT Support', 150000.00, 'Building E');

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice.s@corp.com', 1, '2020-01-10', 85000.00, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob.j@corp.com', 1, '2021-03-15', 75000.00, TRUE);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'c.brown@corp.com', 2, '2019-11-22', 65000.00, TRUE);
INSERT INTO employees VALUES (104, 'Diana', 'Prince', 'diana.p@corp.com', 4, '2022-05-01', 90000.00, TRUE);
INSERT INTO employees VALUES (105, 'Eve', 'Adams', 'eve.a@corp.com', 5, '2023-01-15', 55000.00, TRUE);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects VALUES (2, 'New Website', '2024-02-01', '2024-08-01', 2, 'Planning');
INSERT INTO projects VALUES (3, 'Data Warehouse', '2024-03-01', '2025-03-01', 1, 'In Progress');
INSERT INTO projects VALUES (4, 'Campaign Q3', '2024-06-01', '2024-09-01', 3, 'Not Started');
INSERT INTO projects VALUES (5, 'Security Audit', '2024-07-01', '2024-10-01', 1, 'Planning');

INSERT INTO project_tasks VALUES (1, 1, 'Inventory Setup', 'Setup servers', 101, '2024-02-01');
INSERT INTO project_tasks VALUES (2, 1, 'Database Export', 'Export legacy data', 102, '2024-02-15');
INSERT INTO project_tasks VALUES (3, 2, 'Draft Landing Page', 'Design wireframes', 103, '2024-03-01');
INSERT INTO project_tasks VALUES (4, 3, 'Schema Design', 'Define tables', 101, '2024-04-01');
INSERT INTO project_tasks VALUES (5, 5, 'Firewall Config', 'Review rules', 105, '2024-08-01');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Backend Developer');
INSERT INTO project_assignments VALUES (3, 2, 103, 'UI Designer');
INSERT INTO project_assignments VALUES (4, 3, 101, 'Lead Data Engineer');
INSERT INTO project_assignments VALUES (5, 5, 105, 'Security Specialist');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;

INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'departments', 'admin', 'Created 5 records');
INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'employees', 'admin', 'Created 5 records');
INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'projects', 'admin', 'Created 5 records');
INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'project_tasks', 'admin', 'Created 5 records');
INSERT INTO audit_logs (action_type, table_name, user_name, details) VALUES ('INSERT', 'project_assignments', 'admin', 'Created 5 records');

ALTER TABLE employees ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE departments ALTER COLUMN name SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE project_tasks ALTER COLUMN title SET DEFAULT 'To Be Defined';
ALTER TABLE audit_logs ALTER COLUMN action_type SET DEFAULT 'UNKNOWN';

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'Active' WHERE status = 'In Progress';
UPDATE project_tasks SET priority_level = 1 WHERE priority_level IS NULL;
UPDATE departments SET budget = budget * 1.10 WHERE location = 'Building A';
UPDATE project_assignments SET role = 'Senior ' || role WHERE project_id = 1;

ALTER TABLE employees RENAME COLUMN office_number TO office_code;
ALTER TABLE projects RENAME TO business_projects;
ALTER TABLE business_projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN description TO details;
ALTER TABLE project_assignments RENAME TO resource_allocation;

ALTER TABLE resource_allocation RENAME COLUMN assigned_at TO start_time;
ALTER TABLE departments RENAME COLUMN department_id TO id;
ALTER TABLE employees RENAME COLUMN employee_id TO id;
ALTER TABLE business_projects RENAME COLUMN project_id TO id;
ALTER TABLE project_tasks RENAME COLUMN task_id TO id;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE business_projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE resource_allocation ADD COLUMN cost_rate NUMERIC(10, 2);

ALTER TABLE employees ALTER COLUMN active SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE business_projects ALTER COLUMN budget_allocated SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE resource_allocation ALTER COLUMN cost_rate SET DEFAULT 0.00;

UPDATE departments SET manager_name = 'Unassigned' WHERE manager_name IS NULL;
UPDATE business_projects SET external_reference = 'REF-' || id::text;
UPDATE project_tasks SET estimated_hours = 8;
UPDATE resource_allocation SET cost_rate = 50.00;
UPDATE employees SET last_login = CURRENT_TIMESTAMP;

ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE business_projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE resource_allocation ADD COLUMN is_remote BOOLEAN;

ALTER TABLE employees ALTER COLUMN notes SET DEFAULT 'N/A';
ALTER TABLE departments ALTER COLUMN region SET DEFAULT 'Global';
ALTER TABLE business_projects ALTER COLUMN category SET DEFAULT 'Operations';
ALTER TABLE project_tasks ALTER COLUMN severity SET DEFAULT 'Low';
ALTER TABLE resource_allocation ALTER COLUMN is_remote SET DEFAULT FALSE;

UPDATE employees SET notes = 'None';
UPDATE departments SET region = 'North America';
UPDATE business_projects SET category = 'Internal';
UPDATE project_tasks SET severity = 'Medium';
UPDATE resource_allocation SET is_remote = TRUE;

ALTER TABLE employees ADD COLUMN department_code CHAR(5);
ALTER TABLE departments ADD COLUMN tax_code VARCHAR(10);
ALTER TABLE business_projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE resource_allocation ADD COLUMN approval_date DATE;

ALTER TABLE employees ALTER COLUMN department_code SET DEFAULT 'DEPT0';
ALTER TABLE departments ALTER COLUMN tax_code SET DEFAULT '000000';
ALTER TABLE business_projects ALTER COLUMN owner_id SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN tag_list SET DEFAULT 'general';
ALTER TABLE resource_allocation ALTER COLUMN approval_date SET DEFAULT CURRENT_DATE;

UPDATE employees SET department_code = 'D-001';
UPDATE departments SET tax_code = 'TX-100';
UPDATE business_projects SET owner_id = 101;
UPDATE project_tasks SET tag_list = 'urgent';
UPDATE resource_allocation SET approval_date = '2024-01-01';