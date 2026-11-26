DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INTEGER,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    department_head_id INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    allocated_budget INTEGER,
    project_lead_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned',
    notes TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    complexity_score INTEGER,
    estimated_effort INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;

GRANT manager_role TO dev_user;

INSERT INTO departments (dept_name, location, budget_limit) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget_limit) VALUES ('Marketing', 'San Francisco', 250000.00);

INSERT INTO employees (first_name, last_name, email, salary, job_title, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 'Lead Engineer', 1);
INSERT INTO employees (first_name, last_name, email, salary, job_title, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 85000, 'Senior Analyst', 2);

INSERT INTO projects (project_name, start_date, status, project_lead_id) VALUES ('Cloud Migration', '2024-01-01', 'in-progress', 1);
INSERT INTO projects (project_name, start_date, status, project_lead_id) VALUES ('Global Branding', '2024-02-15', 'planned', 2);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Technical Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'Project Coordinator');

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (1, 'Setup Kubernetes', '2024-03-01', 1);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (2, 'Market Research', '2024-04-01', 2);

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20) DEFAULT 'junior';
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 40;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_proj_lead ON projects(project_lead_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_task_emp ON project_tasks(assigned_to);
CREATE INDEX idx_member_proj ON project_members(project_id);
CREATE INDEX idx_member_emp ON project_members(employee_id);
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_dept_name ON departments(dept_name);

ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE project_members;
ANALYZE project_tasks;