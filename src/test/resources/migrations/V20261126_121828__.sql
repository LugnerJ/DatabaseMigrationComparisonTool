DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    office_room VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    notes TEXT,
    progress_percentage INTEGER,
    reviewer_name VARCHAR(255),
    approval_status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_by VARCHAR(100),
    priority_level INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Sales', 200000.00, 'Building B');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, department_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00, '2020-01-15', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, department_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 65000.00, '2021-03-22', 2);
INSERT INTO projects (project_id, title, description, start_date, end_date, department_id, status, budget_allocated) VALUES (10, 'Cloud Migration', 'Migrate servers to cloud', '2023-01-01', '2023-12-31', 1, 'In Progress', 100000.00);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, progress_percentage) VALUES (1, 10, 'Phase 1 Setup', '2023-06-01', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 10, 101, 'Lead Architect', 500);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN version_num INTEGER DEFAULT 1;
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 2;
UPDATE projects SET version_num = 2 WHERE project_id = 10;
UPDATE employees SET supervisor_id = 101 WHERE emp_id = 102;
UPDATE project_milestones SET complexity_score = 5 WHERE milestone_id = 1;
UPDATE project_assignments SET skill_set = 'Cloud, Linux, SQL' WHERE assignment_id = 1;

ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Planning';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN priority_level SET DEFAULT 1;

INSERT INTO departments (dept_id, name, budget, location, internal_code) VALUES (3, 'HR', 100000.00, 'Building C', 'HR-01');
INSERT INTO employees (emp_id, first_name, last_name, email, salary, hire_date, department_id, supervisor_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 55000.00, '2022-05-10', 3, 101);
INSERT INTO projects (project_id, title, description, start_date, end_date, department_id, status, budget_allocated, version_num) VALUES (11, 'Onboarding System', 'Improve HR portal', '2023-07-01', '2023-09-01', 3, 'Draft', 50000.00, 1);
INSERT INTO project_milestones (milestone_id, project_id, milestone_name, due_date, progress_percentage, complexity_score) VALUES (2, 11, 'Requirement Analysis', '2023-07-15', 50, 3);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated, skill_set, priority_level) VALUES (2, 11, 103, 'Portal Admin', 200, 'HR Policy, Web', 2);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;