DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS application_user;

CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    founded_date DATE DEFAULT CURRENT_DATE,
    active_status BOOLEAN DEFAULT TRUE,
    tax_id TEXT UNIQUE,
    region_code INTEGER
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    dept_code VARCHAR(10) UNIQUE,
    head_count INTEGER DEFAULT 0,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employee_details (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    budget_limit INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    estimated_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    hours_allocated INTEGER,
    performance_rating INTEGER,
    comments TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organization_metadata TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT analyst_role TO application_user;
GRANT manager_role TO application_user;

INSERT INTO organization_metadata (org_name, tax_id, region_code) VALUES ('Global Tech Solutions', 'TX-998877', 101);
INSERT INTO departments (dept_name, dept_code, head_count, budget_allocation) VALUES ('Engineering', 'ENG', 50, 5000000.00);
INSERT INTO departments (dept_name, dept_code, head_count, budget_allocation) VALUES ('Human Resources', 'HR', 10, 1000000.00);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 1, 95000, 'Senior Developer');
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 1, 105000, 'Lead Architect');
INSERT INTO projects (project_name, start_date, priority_level, budget_limit) VALUES ('Migration Phase 1', '2023-01-01', 5, 250000);
INSERT INTO projects (project_name, start_date, priority_level, budget_limit) VALUES ('Cloud Infra Setup', '2023-06-01', 4, 150000);
INSERT INTO project_tasks (project_id, task_description, deadline, assigned_to, estimated_hours, complexity_score) VALUES (1, 'Database Schema Design', '2023-02-01', 1, 40, 8);
INSERT INTO project_tasks (project_id, task_description, deadline, assigned_to, estimated_hours, complexity_score) VALUES (1, 'API Documentation', '2023-02-15', 1, 20, 3);
INSERT INTO project_tasks (project_id, task_description, deadline, assigned_to, estimated_hours, complexity_score) VALUES (2, 'Network Partitioning', '2023-07-01', 2, 80, 9);
INSERT INTO project_tasks (project_id, task_description, deadline, assigned_to, estimated_hours, complexity_score) VALUES (2, 'Security Audit', '2023-07-15', 2, 30, 7);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, performance_rating) VALUES (1, 1, 'Lead Developer', 120, 5);
INSERT INTO project_assignments (project_id, emp_id, role_description, hours_allocated, performance_rating) VALUES (2, 2, 'Infrastructure Specialist', 150, 5);

ALTER TABLE organization_metadata ALTER COLUMN org_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employee_details ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employee_details(dept_id);
CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_assignments_emp ON project_assignments(emp_id);
CREATE INDEX idx_projects_priority ON projects(priority_level);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_org_tax ON organization_metadata(tax_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_employee_email ON employee_details(email);
CREATE INDEX idx_tasks_deadline ON project_tasks(deadline);