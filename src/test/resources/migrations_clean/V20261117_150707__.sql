DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT,
    location_id INTEGER,
    budget NUMERIC(15, 2),
    headcount_limit INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title TEXT,
    is_remote BOOLEAN DEFAULT FALSE,
    office_floor INTEGER,
    emergency_contact TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(id),
    is_completed BOOLEAN DEFAULT FALSE,
    owner_id INTEGER REFERENCES employees(id),
    budget_allocated INTEGER,
    phase_count INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assignment TEXT,
    joined_date DATE,
    weekly_hours INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status_code INTEGER,
    priority_score INTEGER,
    estimated_effort INTEGER,
    actual_effort INTEGER,
    notes TEXT,
    is_billable BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO project_analyst;
GRANT SELECT ON employees TO project_analyst;
GRANT SELECT ON projects TO project_analyst;
GRANT SELECT ON project_members TO project_analyst;
GRANT SELECT ON project_tasks TO project_analyst;

INSERT INTO departments (name, code, budget, headcount_limit) VALUES ('Engineering', 'ENG', 500000.00, 50);
INSERT INTO departments (name, code, budget, headcount_limit) VALUES ('Human Resources', 'HR', 100000.00, 10);
INSERT INTO departments (name, code, budget, headcount_limit) VALUES ('Marketing', 'MKT', 250000.00, 20);
INSERT INTO departments (name, code, budget, headcount_limit) VALUES ('Finance', 'FIN', 150000.00, 15);
INSERT INTO departments (name, code, budget, headcount_limit) VALUES ('Operations', 'OPS', 300000.00, 30);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 75000, 'HR Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Charlie', 'Brown', 'charlie@company.com', 3, '2019-07-10', 80000, 'Marketing Lead');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('David', 'Wilson', 'david@company.com', 4, '2022-05-01', 85000, 'Financial Analyst');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) 
VALUES ('Eve', 'Davis', 'eve@company.com', 5, '2023-02-14', 90000, 'Operations Manager');

INSERT INTO projects (title, description, start_date, priority_level, department_id, owner_id) 
VALUES ('System Migration', 'Migrate legacy DB', '2024-01-01', 1, 1, 1);
INSERT INTO projects (title, description, start_date, priority_level, department_id, owner_id) 
VALUES ('Q1 Hiring Plan', 'Expand engineering team', '2024-01-15', 2, 2, 2);
INSERT INTO projects (title, description, start_date, priority_level, department_id, owner_id) 
VALUES ('Summer Campaign', 'Marketing blitz', '2024-06-01', 3, 3, 3);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status_code, priority_score) 
VALUES (1, 'Initial Analysis', 1, '2024-02-01', 1, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status_code, priority_score) 
VALUES (1, 'Schema Design', 1, '2024-02-15', 0, 9);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status_code, priority_score) 
VALUES (2, 'Review Resumes', 2, '2024-02-05', 0, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status_code, priority_score) 
VALUES (3, 'Design Creative', 3, '2024-06-15', 0, 7);

ALTER TABLE employees ADD COLUMN active_status TEXT DEFAULT 'active';
ALTER TABLE departments ADD COLUMN internal_mail_stop TEXT DEFAULT 'A1';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN total_contribution_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_level_code INTEGER DEFAULT 1;