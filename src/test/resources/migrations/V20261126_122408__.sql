DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    content TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 1000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'London', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Tokyo', 750000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', 2, '2019-11-05', 60000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (501, 'Migration V1', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (502, 'Cloud Transition', '2024-02-01', '2024-08-01', 'PLANNING', 102);

INSERT INTO tasks (task_id, project_id, title, description, priority, due_date, assigned_to) VALUES (1001, 501, 'Define Schema', 'Create primary tables', 1, '2023-02-01', 101);
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date, assigned_to) VALUES (1002, 501, 'Index Optimization', 'Tune performance', 2, '2023-03-01', 102);
INSERT INTO tasks (task_id, project_id, title, description, priority, due_date, assigned_to) VALUES (1003, 502, 'Data Audit', 'Review data consistency', 1, '2024-03-01', 101);

INSERT INTO task_comments (comment_id, task_id, emp_id, content) VALUES (9001, 1001, 101, 'Drafting initial schema.');
INSERT INTO task_comments (comment_id, task_id, emp_id, content) VALUES (9002, 1001, 102, 'Looks good.');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (8001, 501, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (8002, 501, 102, 'Database Engineer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (8003, 502, 101, 'Project Manager');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;