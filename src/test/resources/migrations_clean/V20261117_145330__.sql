DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_date DATE
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    change_details TEXT,
    recorded_at TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON audit_logs TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'IT', 'New York', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'HR', 'London', 200000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Finance', 'Tokyo', 750000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, 60000, '2021-03-22');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary, hire_date) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, 120000, '2019-11-05');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated) VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 150000);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated) VALUES (501, 'Payroll Upgrade', '2023-06-01', '2024-06-01', 'Planning', 80000);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (1, 500, 'Setup staging environment', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (2, 500, 'Data validation', 2, 80);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, estimated_hours) VALUES (3, 501, 'Requirement gathering', 1, 20);

INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (1, 101, 500, 'Lead Architect', '2023-01-05');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, role, assigned_date) VALUES (2, 102, 501, 'HR Consultant', '2023-06-10');

INSERT INTO audit_logs (log_id, event_type, entity_name, change_details, recorded_at) VALUES (1, 'INSERT', 'departments', 'Department ID 1 created', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (log_id, event_type, entity_name, change_details, recorded_at) VALUES (2, 'INSERT', 'employees', 'Employee ID 101 added', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (log_id, event_type, entity_name, change_details, recorded_at) VALUES (3, 'INSERT', 'projects', 'Project ID 500 created', CURRENT_TIMESTAMP);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN operator_user VARCHAR(100);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE TEXT;
ALTER TABLE employees ALTER COLUMN salary SET DATA TYPE BIGINT;
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN role SET DATA TYPE VARCHAR(150);
ALTER TABLE audit_logs ALTER COLUMN event_type SET DATA TYPE VARCHAR(100);
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME TO departments;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members RENAME TO employees;
ALTER TABLE projects RENAME TO business_projects;
ALTER TABLE business_projects RENAME TO projects;
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE project_assignments RENAME TO assignments;
ALTER TABLE assignments RENAME TO project_assignments;
ALTER TABLE audit_logs RENAME TO system_logs;
ALTER TABLE system_logs RENAME TO audit_logs;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ALTER COLUMN active_status SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN active_status SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN active_status SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT TRUE;
ALTER TABLE project_assignments ALTER COLUMN completed SET DEFAULT TRUE;
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DEFAULT 'INFO';
ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE employees DROP COLUMN middle_name;
ALTER TABLE projects DROP COLUMN manager_id;
ALTER TABLE project_tasks DROP COLUMN deadline;
ALTER TABLE project_assignments DROP COLUMN workload_percentage;
ALTER TABLE audit_logs DROP COLUMN operator_user