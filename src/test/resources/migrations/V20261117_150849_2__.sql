DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    head_of_department TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    office_location TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT,
    department_id INTEGER REFERENCES departments(id),
    role TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER,
    hired_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status TEXT,
    priority INTEGER,
    description TEXT,
    technical_stack TEXT[],
    is_public BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    contribution_score INTEGER,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name TEXT NOT NULL,
    deadline TIMESTAMP WITH TIME ZONE,
    status TEXT,
    complexity_level INTEGER,
    note TEXT,
    estimation_hours INTEGER,
    actual_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON users TO developer;
GRANT SELECT, UPDATE ON projects TO developer;
GRANT SELECT, UPDATE ON project_tasks TO developer;

INSERT INTO departments (name, code, head_of_department, budget, office_location) VALUES ('Engineering', 'ENG', 'Alice Smith', 500000.00, 'Building A');
INSERT INTO departments (name, code, head_of_department, budget, office_location) VALUES ('Marketing', 'MKT', 'Bob Jones', 250000.00, 'Building B');
INSERT INTO departments (name, code, head_of_department, budget, office_location) VALUES ('Sales', 'SAL', 'Charlie Brown', 300000.00, 'Building C');

INSERT INTO users (username, email, full_name, department_id, role, salary_grade, hired_date) VALUES ('alice_eng', 'alice@company.com', 'Alice Smith', 1, 'Manager', 10, '2020-01-15');
INSERT INTO users (username, email, full_name, department_id, role, salary_grade, hired_date) VALUES ('bob_dev', 'bob@company.com', 'Bob Dev', 1, 'Developer', 8, '2021-03-10');
INSERT INTO users (username, email, full_name, department_id, role, salary_grade, hired_date) VALUES ('charlie_sales', 'charlie@company.com', 'Charlie Sales', 3, 'Lead', 9, '2019-11-20');

INSERT INTO projects (project_name, start_date, manager_id, status, priority, description, technical_stack) VALUES ('Cloud Migration', '2023-06-01', 1, 'In Progress', 1, 'Migrating on-prem to cloud', ARRAY['AWS', 'Terraform', 'PostgreSQL']);
INSERT INTO projects (project_name, start_date, manager_id, status, priority, description, technical_stack) VALUES ('AI Assistant', '2024-01-01', 2, 'Planning', 2, 'Internal AI bot', ARRAY['Python', 'PyTorch']);

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, status, complexity_level, estimation_hours) VALUES (1, 2, 'Setup VPC', '2023-07-01 17:00:00+00', 'Completed', 5, 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline, status, complexity_level, estimation_hours) VALUES (1, 2, 'Database Schema', '2023-08-01 17:00:00+00', 'In Progress', 8, 40);

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN cost_center_code TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_email TEXT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE users ALTER COLUMN full_name SET DATA TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'New';