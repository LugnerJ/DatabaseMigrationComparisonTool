DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    dept_code VARCHAR(10) UNIQUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    manager_emp_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG01');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (2, 'Human Resources', 'Building B', 150000.00, 'HR01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_title) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 1, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, role_title) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 75000.00, 1, 'Junior Dev');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, manager_emp_id, priority_level) VALUES (501, 'Cloud Migration', '2023-06-01', '2024-06-01', 200000.00, 'Active', 101, 1);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed) VALUES (1001, 501, 'Setup Database Clusters', 101, '2023-12-31', 40, 35, TRUE);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, is_completed) VALUES (1002, 501, 'Migrate User Tables', 102, '2024-01-15', 60, 0, FALSE);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 1001, 'Completed initial setup successfully.', 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (2001, 501, 101, 'Project Lead', '2023-06-01');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_date) VALUES (2002, 501, 102, 'Developer', '2023-06-05');

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_project_manager ON projects(manager_emp_id);
CREATE INDEX idx_dept_code ON departments(dept_code);
CREATE INDEX idx_emp_email ON employees(email);

ANALYZE departments;
ANALYZE employees;
ANALYZE projects;
ANALYZE tasks;
ANALYZE task_comments;
ANALYZE project_assignments;