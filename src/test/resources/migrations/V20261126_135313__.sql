DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    established_date DATE,
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary_grade INT,
    work_phone VARCHAR(50),
    employment_status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    client_name VARCHAR(255),
    budget_allocated NUMERIC(15, 2),
    manager_id INT REFERENCES employees(id),
    description TEXT
);

CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date DATE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    milestone_id INT REFERENCES project_milestones(id),
    task_title VARCHAR(255),
    assigned_to INT REFERENCES employees(id),
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    comment_text TEXT,
    author_id INT REFERENCES employees(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO intern_user;
GRANT SELECT ON employees TO intern_user;
GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_milestones TO intern_user;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (name, budget, location, established_date) VALUES ('Engineering', 500000.00, 'Building A', '2020-01-01');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Marketing', 250000.00, 'Building B', '2020-06-15');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Sales', 300000.00, 'Building C', '2021-03-20');
INSERT INTO departments (name, budget, location, established_date) VALUES ('HR', 150000.00, 'Building A', '2019-11-05');
INSERT INTO departments (name, budget, location, established_date) VALUES ('Finance', 400000.00, 'Building D', '2020-02-10');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-02-01');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2020-03-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2021-05-20');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('David', 'Wilson', 'david@company.com', 3, '2022-01-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Eve', 'Davis', 'eve@company.com', 4, '2019-12-01');

INSERT INTO projects (project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'High', 100000.00, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES ('Beta', '2023-02-01', '2023-06-30', 'Medium', 50000.00, 2);
INSERT INTO projects (project_name, start_date, end_date, priority_level, budget_allocated, manager_id) VALUES ('Gamma', '2023-03-01', '2024-03-01', 'Low', 75000.00, 3);

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Design Phase', '2023-04-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Development Phase', '2023-08-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Initial Research', '2023-03-15');

INSERT INTO tasks (milestone_id, task_title, assigned_to, estimated_hours, status) VALUES (1, 'UI Design', 1, 40, 'In Progress');
INSERT INTO tasks (milestone_id, task_title, assigned_to, estimated_hours, status) VALUES (1, 'Database Schema', 2, 60, 'Completed');
INSERT INTO tasks (milestone_id, task_title, assigned_to, estimated_hours, status) VALUES (2, 'API Integration', 1, 80, 'Pending');
INSERT INTO tasks (milestone_id, task_title, assigned_to, estimated_hours, status) VALUES (3, 'Market Analysis', 3, 30, 'Completed');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Need more resources for UI', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Database is stable', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Analysis is complete', 3);

INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (1, 1, 'Manager', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (1, 2, 'Developer', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES (2, 3, 'Marketing Lead', '2023-02-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INT;
ALTER TABLE task_comments ADD COLUMN resolution_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN priority_value INT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INT;