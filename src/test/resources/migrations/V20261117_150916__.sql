DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT,
    department_code VARCHAR(10) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    performance_score INTEGER,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    budget_allocated INTEGER,
    notes TEXT,
    internal_code VARCHAR(20)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    difficulty_level INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    tag_list TEXT[]
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    revision_number INTEGER DEFAULT 1
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocation_percentage INTEGER,
    assigned_since DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;

INSERT INTO departments (name, location, budget, department_code) VALUES ('Engineering', 'New York', 5000000.00, 'ENG-01');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Marketing', 'London', 2000000.00, 'MKT-02');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Sales', 'Berlin', 1500000.00, 'SAL-03');
INSERT INTO departments (name, location, budget, department_code) VALUES ('HR', 'Tokyo', 800000.00, 'HR-04');
INSERT INTO departments (name, location, budget, department_code) VALUES ('Finance', 'Paris', 3000000.00, 'FIN-05');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 80000, 'Software Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2019-11-05', 75000, 'Marketing Manager');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana@example.com', 3, '2022-06-10', 70000, 'Sales Representative');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Eve', 'Adams', 'eve@example.com', 4, '2023-01-20', 65000, 'HR Specialist');

INSERT INTO projects (project_name, start_date, deadline, status, priority, owner_id) VALUES ('Alpha System', '2024-01-01', '2024-12-31', 'active', 1, 1);
INSERT INTO projects (project_name, start_date, deadline, status, priority, owner_id) VALUES ('Beta Campaign', '2024-02-15', '2024-08-30', 'planning', 2, 3);
INSERT INTO projects (project_name, start_date, deadline, status, priority, owner_id) VALUES ('Gamma Migration', '2024-03-01', '2024-06-01', 'in-progress', 3, 2);

INSERT INTO tasks (project_id, task_name, description, assigned_to, due_date, difficulty_level) VALUES (1, 'Architecture Design', 'Define system boundaries', 1, '2024-02-01', 5);
INSERT INTO tasks (project_id, task_name, description, assigned_to, due_date, difficulty_level) VALUES (1, 'Database Schema', 'Build core tables', 2, '2024-02-15', 4);
INSERT INTO tasks (project_id, task_name, description, assigned_to, due_date, difficulty_level) VALUES (2, 'Ad Campaign', 'Design creative assets', 3, '2024-03-10', 3);
INSERT INTO tasks (project_id, task_name, description, assigned_to, due_date, difficulty_level) VALUES (3, 'Data Audit', 'Review existing legacy data', 2, '2024-03-20', 4);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER REFERENCES departments(id);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_man_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;