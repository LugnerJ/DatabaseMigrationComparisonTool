DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    floor_number INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE employee_departments (
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_department VARCHAR(100),
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_weight INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT, INSERT ON project_tasks TO dev_user;

INSERT INTO departments (name, floor_number, budget) VALUES ('Engineering', 1, 500000.00);
INSERT INTO departments (name, floor_number, budget) VALUES ('Marketing', 2, 250000.00);
INSERT INTO departments (name, floor_number, budget) VALUES ('Human Resources', 1, 100000.00);
INSERT INTO departments (name, floor_number, budget) VALUES ('Sales', 3, 300000.00);
INSERT INTO departments (name, floor_number, budget) VALUES ('Operations', 4, 200000.00);

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 85000, 'Project Manager');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Charlie', 'Davis', 'charlie@company.com', 75000, 'Software Dev');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Diana', 'Evans', 'diana@company.com', 90000, 'Team Lead');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Eve', 'Foster', 'eve@company.com', 65000, 'Junior Dev');

INSERT INTO projects (title, deadline, priority, status, manager_id) VALUES ('Database Migration', '2024-12-31', 1, 'In Progress', 2);
INSERT INTO projects (title, deadline, priority, status, manager_id) VALUES ('Frontend Redesign', '2024-11-15', 2, 'Planned', 4);
INSERT INTO projects (title, deadline, priority, status, manager_id) VALUES ('Security Audit', '2025-01-20', 1, 'Not Started', 2);
INSERT INTO projects (title, deadline, priority, status, manager_id) VALUES ('Mobile App Launch', '2024-10-01', 3, 'In Progress', 4);
INSERT INTO projects (title, deadline, priority, status, manager_id) VALUES ('Server Maintenance', '2024-09-01', 2, 'Completed', 2);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (1, 'Schema Design', 20, 18, 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (1, 'Data Backup', 10, 8, 4);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (2, 'UI Mockups', 40, 35, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (2, 'CSS Framework', 30, 25, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (3, 'Log Review', 50, 45, 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (4, 'API Integration', 60, 50, 4);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (5, 'Patching', 15, 15, 3);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (1, 'Testing', 15, 10, 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (2, 'Component Lib', 25, 20, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, priority_weight) VALUES (3, 'Pen Testing', 40, 30, 5);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN start_time TIME;
ALTER TABLE employees ADD COLUMN end_time TIME;
ALTER TABLE employees ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN evaluation_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN certification_level INTEGER;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE employees ADD COLUMN university_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;