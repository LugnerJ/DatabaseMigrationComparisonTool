DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code INTEGER,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    effort_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assignment_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 101, 500000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 102, 250000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Human Resources', 103, 100000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Sales', 104, 300000.00);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Operations', 105, 400000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 2);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Diana', 'Evans', 'diana@company.com', '2022-07-12', 3);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id) VALUES ('Edward', 'Franklin', 'edward@company.com', '2023-01-30', 4);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Migration V1', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Infra', '2023-06-01', '2024-06-01', 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Marketing Campaign', '2023-09-01', '2023-12-01', 3, 'Active');

INSERT INTO tasks (project_id, task_title, assigned_to, due_date, effort_hours) VALUES (1, 'Design Schema', 1, '2023-02-01', 40);
INSERT INTO tasks (project_id, task_title, assigned_to, due_date, effort_hours) VALUES (1, 'Implement Migration', 2, '2023-03-01', 80);
INSERT INTO tasks (project_id, task_title, assigned_to, due_date, effort_hours) VALUES (2, 'Setup VPC', 2, '2023-07-01', 20);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial phase complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Ready for code review.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Dependencies updated.');

INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 1, 'Lead Architect', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (1, 2, 'Backend Dev', '2023-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_date) VALUES (2, 2, 'DevOps', '2023-06-01');

ALTER TABLE employees ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN last_name TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN task_title TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE task_comments ALTER COLUMN comment_text SET DEFAULT 'No comment provided';