DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(200),
    description TEXT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_members TO employee_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO employee_user;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 'Senior Dev');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 'Junior Dev');
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level) VALUES (2, 'New Web Portal', '2023-06-01', '2024-06-01', 'Planning', 2);
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (1, 1, 101, 'Lead Architect');
INSERT INTO project_members (member_id, project_id, employee_id, role_description) VALUES (2, 1, 102, 'Implementation Specialist');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed) VALUES (1, 1, 101, 'Setup DB', 'Initialize PostgreSQL 16 cluster', '2023-02-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed) VALUES (2, 1, 102, 'API Design', 'Define REST endpoints', '2023-03-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed) VALUES (3, 2, 101, 'Mockups', 'Design UI layouts', '2023-07-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed) VALUES (4, 2, 102, 'Frontend Skeleton', 'Setup React environment', '2023-08-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed) VALUES (5, 1, 101, 'Review PRs', 'Code review cycle', '2023-04-01', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

INSERT INTO departments (department_id, department_name, office_location, budget, internal_code) VALUES (3, 'HR', 'Building C', 100000.00, 'HR-001');
INSERT INTO departments (department_id, department_name, office_location, budget, internal_code) VALUES (4, 'Sales', 'Building D', 300000.00, 'SL-002');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title, phone_number, active_status) VALUES (103, 3, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 60000.00, 'HR Manager', '555-0101', TRUE);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title, phone_number, active_status) VALUES (104, 4, 'Diana', 'Prince', 'diana@company.com', '2022-06-12', 90000.00, 'Sales Director', '555-0102', TRUE);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, manager_id) VALUES (3, 'Holiday Party', '2023-11-01', '2023-12-20', 'Draft', 3, 103);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, priority_level, manager_id) VALUES (4, 'Sales Campaign', '2023-09-01', '2023-11-01', 'Active', 1, 104);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed, priority_score) VALUES (6, 3, 103, 'Catering', 'Select food vendor', '2023-11-15', FALSE, 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed, priority_score) VALUES (7, 4, 104, 'Email Blast', 'Prepare newsletters', '2023-09-15', FALSE, 10);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed, priority_score) VALUES (8, 3, 103, 'Venue Booking', 'Book the banquet hall', '2023-11-05', TRUE, 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed, priority_score) VALUES (9, 4, 104, 'Lead Gen', 'Contact prospective clients', '2023-10-01', FALSE, 9);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, description, due_date, is_completed, priority_score) VALUES (10, 1, 101, 'Testing', 'Unit testing of backend', '2023-05-01', FALSE, 7);