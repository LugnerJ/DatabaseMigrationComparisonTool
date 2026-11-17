DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE company_meta (
    id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    founded_date DATE DEFAULT CURRENT_DATE,
    registration_number INTEGER UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier TEXT
);

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location_code INTEGER,
    budget NUMERIC(15, 2),
    head_of_department TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code TEXT UNIQUE NOT NULL,
    title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO project_manager;
GRANT SELECT ON employees, departments TO project_manager;

INSERT INTO departments (dept_name, location_code, budget, head_of_department) VALUES ('Engineering', 101, 500000.00, 'Alice Smith');
INSERT INTO departments (dept_name, location_code, budget, head_of_department) VALUES ('HR', 102, 100000.00, 'Bob Jones');
INSERT INTO departments (dept_name, location_code, budget, head_of_department) VALUES ('Finance', 103, 200000.00, 'Charlie Brown');
INSERT INTO departments (dept_name, location_code, budget, head_of_department) VALUES ('Sales', 104, 300000.00, 'David White');
INSERT INTO departments (dept_name, location_code, budget, head_of_department) VALUES ('Marketing', 105, 150000.00, 'Eve Black');

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@company.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 82000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Mike', 'Wilson', 'mike.wilson@company.com', 65000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Sara', 'Davis', 'sara.davis@company.com', 70000, 3);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Tom', 'Miller', 'tom.miller@company.com', 68000, 4);

INSERT INTO projects (project_code, title, start_date, end_date, status, manager_id) VALUES ('PRJ-001', 'Cloud Migration', '2023-01-01', '2024-01-01', 'active', 1);
INSERT INTO projects (project_code, title, start_date, end_date, status, manager_id) VALUES ('PRJ-002', 'Mobile App', '2023-03-01', '2024-03-01', 'active', 2);
INSERT INTO projects (project_code, title, start_date, end_date, status, manager_id) VALUES ('PRJ-003', 'Database Optimization', '2023-06-01', '2023-12-01', 'planned', 1);

INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (2, 2, 'UI Designer');
INSERT INTO project_members (project_id, employee_id, role_description) VALUES (3, 1, 'Database Expert');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 1, 'Setup Kubernetes', 1, 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (1, 2, 'Build API', 1, 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (2, 2, 'Design Mockups', 2, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (3, 1, 'Query Profiling', 1, 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, estimated_hours) VALUES (3, 1, 'Indexing Strategy', 2, 15);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN social_security_number TEXT;
ALTER TABLE employees ADD COLUMN work_permit_status TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN client_contact TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN sprint_length_weeks INTEGER;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_mail_code TEXT;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE company_meta ADD COLUMN fiscal_year_end TEXT;
ALTER TABLE company_meta ADD COLUMN website_url TEXT;
ALTER TABLE company_meta ADD COLUMN ticker_symbol TEXT;
ALTER TABLE company_meta ADD COLUMN industry_type TEXT;
ALTER TABLE company_meta ADD COLUMN hq_country TEXT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN reference_link TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;