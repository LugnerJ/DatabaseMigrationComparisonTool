DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER,
    hire_date DATE,
    salary INTEGER,
    performance_score INTEGER,
    role_level VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    manager_id INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER,
    title VARCHAR(255),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE TABLE task_assignments (
    task_id INTEGER,
    employee_id INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT,
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER,
    employee_id INTEGER,
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON tasks TO staff_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_value INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_notes TEXT;
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

INSERT INTO departments (name, budget, is_active) VALUES ('Engineering', 500000, TRUE);
INSERT INTO departments (name, budget, is_active) VALUES ('Design', 250000, TRUE);
INSERT INTO departments (name, budget, is_active) VALUES ('Marketing', 300000, TRUE);
INSERT INTO departments (name, budget, is_active) VALUES ('Human Resources', 100000, TRUE);
INSERT INTO departments (name, budget, is_active) VALUES ('Finance', 150000, TRUE);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('David', 'Davis', 'david@company.com', 3, 72000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Wilson', 'eve@company.com', 4, 68000);

INSERT INTO projects (project_code, title, status, priority) VALUES ('PRJ-001', 'Cloud Migration', 'In Progress', 1);
INSERT INTO projects (project_code, title, status, priority) VALUES ('PRJ-002', 'Mobile App Redesign', 'Planning', 2);
INSERT INTO projects (project_code, title, status, priority) VALUES ('PRJ-003', 'Marketing Campaign Q4', 'Active', 3);

INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Setup', 20);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (1, 'API Development', 40);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'User Flow Wireframes', 15);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (2, 'Design System Update', 25);
INSERT INTO tasks (project_id, title, estimated_hours) VALUES (3, 'Content Creation', 30);

UPDATE employees SET phone_number = '555-0101', office_location = 'Building A', years_of_experience = 5 WHERE id = 1;
UPDATE employees SET phone_number = '555-0102', office_location = 'Building A', years_of_experience = 3 WHERE id = 2;
UPDATE employees SET phone_number = '555-0103', office_location = 'Building B', years_of_experience = 4 WHERE id = 3;
UPDATE employees SET phone_number = '555-0104', office_location = 'Building C', years_of_experience = 2 WHERE id = 4;
UPDATE employees SET phone_number = '555-0105', office_location = 'Building C', years_of_experience = 6 WHERE id = 5;

UPDATE projects SET client_name = 'Tech Corp', project_value = 100000, funding_source = 'Internal' WHERE id = 1;
UPDATE projects SET client_name = 'Design Inc', project_value = 50000, funding_source = 'Client' WHERE id = 2;
UPDATE projects SET client_name = 'Marketing Group', project_value = 75000, funding_source = 'Internal' WHERE id = 3;

UPDATE tasks SET tags = 'Backend,Database', complexity_score = 5 WHERE project_id = 1;
UPDATE tasks SET tags = 'Frontend,UI', complexity_score = 3 WHERE project_id = 2;
UPDATE tasks SET tags = 'Media,Creative', complexity_score = 4 WHERE project_id = 3;

COMMIT;