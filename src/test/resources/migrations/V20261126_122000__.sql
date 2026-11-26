DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code CHAR(10),
    contact_email VARCHAR(255)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_room VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    project_lead INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_category VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    due_date DATE,
    status_code VARCHAR(20),
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (dept_id, dept_name, location, budget, established_date, internal_code, contact_email) VALUES (1, 'Engineering', 'Building A', 500000, '2020-01-01', 'ENG001', 'eng@corp.com');
INSERT INTO departments (dept_id, dept_name, location, budget, established_date, internal_code, contact_email) VALUES (2, 'HR', 'Building B', 200000, '2020-02-01', 'HR001', 'hr@corp.com');

INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary, job_title, is_active, office_room) VALUES (101, 'John', 'Doe', 1, '2021-01-01', 80000, 'Senior Engineer', TRUE, '101A');
INSERT INTO employees (emp_id, first_name, last_name, dept_id, hire_date, salary, job_title, is_active, office_room) VALUES (102, 'Jane', 'Smith', 1, '2021-02-01', 85000, 'Lead Engineer', TRUE, '102A');

INSERT INTO projects (project_id, project_name, start_date, end_date, project_lead, priority_level, is_confidential, project_category) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 102, 1, FALSE, 'IT');
INSERT INTO projects (project_id, project_name, start_date, end_date, project_lead, priority_level, is_confidential, project_category) VALUES (502, 'Security Audit', '2023-06-01', '2023-09-01', 102, 2, TRUE, 'Compliance');

INSERT INTO tasks (task_id, project_id, description, due_date, status_code, estimated_hours, assigned_to) VALUES (1001, 501, 'Setup Kubernetes Cluster', '2023-03-01', 'OPEN', 40, 101);
INSERT INTO tasks (task_id, project_id, description, due_date, status_code, estimated_hours, assigned_to) VALUES (1002, 502, 'Penetration Testing', '2023-07-01', 'IN_PROGRESS', 80, 101);

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated, assignment_date) VALUES (1, 101, 501, 'Lead Developer', 160, '2023-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role_description, hours_allocated, assignment_date) VALUES (2, 102, 502, 'Architect', 120, '2023-06-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN review_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);