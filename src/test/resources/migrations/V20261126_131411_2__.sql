DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code INTEGER,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(150) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active_status BOOLEAN DEFAULT TRUE,
    performance_score INTEGER
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    assigned_date DATE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed, actual_hours) ON project_tasks TO developer_user;
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (1, 'Engineering', 101, 500000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (2, 'Design', 102, 250000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget_limit) VALUES (3, 'Marketing', 103, 300000.00);
INSERT INTO employees (emp_id, full_name, email, dept_id, hire_date, salary, performance_score) VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2020-01-15', 85000, 95);
INSERT INTO employees (emp_id, full_name, email, dept_id, hire_date, salary, performance_score) VALUES (102, 'Bob Jones', 'bob@company.com', 1, '2021-03-22', 72000, 88);
INSERT INTO employees (emp_id, full_name, email, dept_id, hire_date, salary, performance_score) VALUES (103, 'Charlie Brown', 'charlie@company.com', 2, '2019-11-05', 68000, 92);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, priority_level) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, priority_level) VALUES (502, 'Mobile App', '2023-06-01', '2024-06-01', 101, 2);
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, estimated_hours, actual_hours, deadline) VALUES (1001, 501, 'API Setup', 102, 40, 35, '2023-02-01 17:00:00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, estimated_hours, actual_hours, deadline) VALUES (1002, 501, 'DB Schema', 102, 20, 22, '2023-02-15 17:00:00');
INSERT INTO project_tasks (task_id, proj_id, task_name, assigned_to, estimated_hours, actual_hours, deadline) VALUES (1003, 502, 'UX Flow', 103, 50, 45, '2023-07-01 17:00:00');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assigned_date) VALUES (1, 501, 102, 'Lead Backend', '2023-01-01');
INSERT INTO project_assignments (assignment_id, proj_id, emp_id, role_name, assigned_date) VALUES (2, 502, 103, 'Lead Designer', '2023-06-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'contributor';
ALTER TABLE departments ALTER COLUMN budget_limit SET DEFAULT 0.00;
ALTER TABLE employees RENAME COLUMN performance_score TO appraisal_rating;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE project_tasks RENAME COLUMN estimated_hours TO target_hours;
ALTER TABLE project_assignments RENAME COLUMN assigned_date TO entry_date;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN director_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE employees ALTER COLUMN full_name SET DATA TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN proj_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN site_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN manager_id DROP NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN proj_id DROP NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN emp_id DROP NOT NULL;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN remote_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN deadline SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN entry_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments RENAME COLUMN location_code TO building_code;
ALTER TABLE employees RENAME COLUMN middle_name TO preferred_name;
ALTER TABLE projects RENAME COLUMN details TO summary;
ALTER TABLE project_tasks RENAME COLUMN target_hours TO plan_hours;