DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'open',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'London', 1500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 95000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 105000.00);
INSERT INTO projects (name, description, start_date, manager_id) VALUES ('Alpha', 'Core Infrastructure', '2023-01-01', 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Schema Migration', 1, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Documentation', 2, 20);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 2, 'Initial review complete.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Lead Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 5;
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER DEFAULT 3;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Paris', 2000000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'abrown@corp.com', 80000.00);
INSERT INTO projects (name, description, start_date, manager_id) VALUES ('Beta', 'Global Reach', '2023-06-01', 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Ad Campaign', 1, 100);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 3, 'Drafting content now.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Creative Director');

ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;

INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Tokyo', 3000000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Hiro', 'Tanaka', 'htanaka@corp.com', 120000.00);
INSERT INTO projects (name, description, start_date, manager_id) VALUES ('Gamma', 'Audit 2024', '2024-01-01', 3);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Financial Reports', 1, 80);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (3, 1, 'Reviewing compliance.');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 1, 'Auditor');

ALTER TABLE tasks ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN sentiment_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE tasks ADD COLUMN impact_factor INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);