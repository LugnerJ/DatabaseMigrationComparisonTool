DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_roles;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE,
    description TEXT
);

CREATE TABLE users_roles (
    user_id INTEGER REFERENCES employees(employee_id),
    role_id INTEGER REFERENCES roles(role_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, role_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_title VARCHAR(150),
    target_date DATE,
    completed_status BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours NUMERIC(6, 2),
    complexity_score INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_logged NUMERIC(6, 2),
    assignment_date DATE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;

INSERT INTO roles (role_id, role_name, description) VALUES (1, 'Admin', 'Full System Access');
INSERT INTO roles (role_id, role_name, description) VALUES (2, 'Manager', 'Can create projects');
INSERT INTO roles (role_id, role_name, description) VALUES (3, 'Developer', 'Can log hours');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 'DEV');

INSERT INTO projects (project_id, project_name, budget, start_date, end_date, priority_level) VALUES (500, 'Alpha Internal', 50000.00, '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, priority_level) VALUES (501, 'Beta Customer', 120000.00, '2023-06-01', '2024-06-01', 2);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, complexity_score) VALUES (1000, 500, 'Database Schema Setup', 20.50, 5);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, complexity_score) VALUES (1001, 500, 'Auth Implementation', 45.00, 8);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, complexity_score) VALUES (1002, 501, 'API Documentation', 15.00, 3);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, complexity_score) VALUES (1003, 501, 'UI Component Design', 60.00, 9);

INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_logged, assignment_date) VALUES (5000, 1000, 102, 18.00, '2023-01-10');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_logged, assignment_date) VALUES (5001, 1001, 102, 40.00, '2023-01-20');
INSERT INTO project_assignments (assignment_id, task_id, employee_id, hours_logged, assignment_date) VALUES (5002, 1002, 101, 12.50, '2023-06-05');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE roles ADD COLUMN permission_bitmask INTEGER;
ALTER TABLE roles ADD COLUMN can_delete_records BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN parent_role_id INTEGER;

-- Final cleanup of structure related metadata
ALTER TABLE employees DROP COLUMN middle_name;
ALTER TABLE projects DROP COLUMN documentation_url;
ALTER TABLE project_tasks DROP COLUMN parent_task_id;
ALTER TABLE project_milestones DROP COLUMN last_updated;
ALTER TABLE roles DROP COLUMN parent_role_id;

-- Ensure constraints remain intact
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;