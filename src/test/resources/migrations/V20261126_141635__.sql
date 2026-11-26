DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS auditor_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    status VARCHAR(50),
    estimated_hours INTEGER,
    assigned_employee_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;
INSERT INTO departments (department_id, department_name, budget, location) VALUES (1, 'Engineering', 5000000, 'Building A');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (2, 'Marketing', 2000000, 'Building B');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (3, 'Sales', 3000000, 'Building C');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Lead Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 2, 75000, 'Designer');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, description) VALUES (501, 'Database Migration', '2023-01-01', '2024-01-01', 1, 1, 'Upgrade legacy systems');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level, description) VALUES (502, 'Brand Refresh', '2023-06-01', '2023-12-31', 2, 2, 'Update company identity');
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours, assigned_employee_id) VALUES (1001, 501, 'Schema Design', 'Completed', 40, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, status, estimated_hours, assigned_employee_id) VALUES (1002, 501, 'Data Validation', 'In Progress', 80, 102);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2001, 501, 101, 'Architect', 120);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2002, 501, 102, 'Implementation', 200);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2003, 502, 103, 'Lead Designer', 150);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME COLUMN employee_id TO staff_id;
ALTER TABLE departments RENAME COLUMN department_id TO dept_id;
ALTER TABLE departments RENAME COLUMN department_name TO dept_name;
ALTER TABLE projects RENAME COLUMN project_id TO proj_id;
ALTER TABLE projects RENAME COLUMN project_name TO proj_name;
ALTER TABLE project_tasks RENAME COLUMN task_id TO t_id;
ALTER TABLE project_tasks RENAME COLUMN task_name TO t_name;
ALTER TABLE project_assignments RENAME COLUMN assignment_id TO assign_id;
ALTER TABLE staff_directory RENAME TO base_employees;
ALTER TABLE base_employees RENAME TO employees;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME TO departments;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE company_projects RENAME TO projects;
ALTER TABLE project_tasks RENAME TO task_list;
ALTER TABLE task_list RENAME TO project_tasks;
ALTER TABLE project_assignments RENAME TO active_assignments;
ALTER TABLE active_assignments RENAME TO project_assignments;
ALTER TABLE employees ADD CONSTRAINT employee_email_unique UNIQUE(email);
ALTER TABLE departments ADD CONSTRAINT department_name_unique UNIQUE(dept_name);
ALTER TABLE projects ADD CONSTRAINT project_name_unique UNIQUE(proj_name);
ALTER TABLE project_tasks ALTER COLUMN status SET DATA TYPE VARCHAR(60);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN comment_log TEXT;
ALTER TABLE employees ALTER COLUMN office_floor SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN floor_number SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN project_type SET DEFAULT 'Internal';
ALTER TABLE project_tasks ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE project_assignments ALTER COLUMN approval_status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN internal_rank SET DEFAULT 10;
ALTER TABLE departments ALTER COLUMN internal_code SET DEFAULT 'GEN';
ALTER TABLE projects ALTER COLUMN budget_estimate SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN comment_log SET DEFAULT 'None';