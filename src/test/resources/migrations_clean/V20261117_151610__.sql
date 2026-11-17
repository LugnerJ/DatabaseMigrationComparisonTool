DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT,
    notes TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    job_title TEXT,
    salary INTEGER,
    status TEXT,
    phone_number TEXT,
    address TEXT,
    emergency_contact TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER,
    skills TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    owner_id INTEGER REFERENCES employees(id),
    status TEXT,
    priority INTEGER,
    client_name TEXT,
    project_code TEXT,
    is_billable BOOLEAN,
    tags TEXT[],
    metadata_json TEXT,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name TEXT NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    priority TEXT,
    status TEXT,
    complexity_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    allocation_percentage INTEGER,
    assigned_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE project_assignments ADD COLUMN cost_center TEXT;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planning';
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'todo';

INSERT INTO departments (name, code, budget, description) VALUES ('Engineering', 'ENG', 500000.00, 'Core development team');
INSERT INTO departments (name, code, budget, description) VALUES ('Marketing', 'MKT', 250000.00, 'Promotions and growth');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title) VALUES ('John', 'Doe', 'john@example.com', '2023-01-01', 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, job_title) VALUES ('Jane', 'Smith', 'jane@example.com', '2023-02-01', 'Manager');
INSERT INTO projects (project_name, project_code, status) VALUES ('Migration Project', 'MP-001', 'in-progress');
INSERT INTO tasks (task_name, project_id, status) VALUES ('Initial schema setup', 1, 'in-progress');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial migration script deployed.');