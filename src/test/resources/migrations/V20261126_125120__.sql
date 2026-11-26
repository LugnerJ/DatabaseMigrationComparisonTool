DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_employee_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    role_title VARCHAR(100),
    manager_id INTEGER REFERENCES employees(id),
    is_full_time BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    priority SMALLINT DEFAULT 1,
    status VARCHAR(50),
    budget_allocated INTEGER,
    tags TEXT[],
    internal_ref VARCHAR(50)
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_name VARCHAR(100),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score SMALLINT,
    is_urgent BOOLEAN
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    user_performed VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    record_id INTEGER
);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deadline TIMESTAMP;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000, 'ENG01');
INSERT INTO departments (name, budget, location_code) VALUES ('Human Resources', 100000, 'HR001');
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice.s@corp.com', '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Jones', 'bob.j@corp.com', '2021-03-22', 72000);
INSERT INTO projects (title, owner_id, priority, status) VALUES ('Cloud Migration', 1, 3, 'In Progress');
INSERT INTO projects (title, owner_id, priority, status) VALUES ('Internal Portal', 2, 2, 'Planning');
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score) VALUES (1, 'Setup VPC', 20, 5);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score) VALUES (1, 'Database Schema', 40, 8);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score) VALUES (2, 'Frontend Mockups', 30, 4);
INSERT INTO project_tasks (project_id, task_description, estimated_hours, complexity_score) VALUES (2, 'API Design', 50, 7);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Completion', '2024-12-01');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO audit_logs (table_name, action_type, user_performed, record_id) VALUES ('projects', 'INSERT', 'admin', 1);
INSERT INTO audit_logs (table_name, action_type, user_performed, record_id) VALUES ('projects', 'INSERT', 'admin', 2);