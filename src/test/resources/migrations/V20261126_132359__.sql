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
    manager_name VARCHAR(100)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    total_hours INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    priority_level INTEGER,
    estimated_effort INTEGER,
    completed_at TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (1, 'Engineering', 'New York', 500000.00, 'Alice');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (2, 'Marketing', 'Chicago', 250000.00, 'Bob');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, job_title) VALUES (101, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1, 'Active', 'Senior Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-10', 92000, 1, 'Active', 'Lead Engineer');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, total_hours, description) VALUES (1, 'Data Migration', '2023-01-01', '2023-12-31', 1, 1200, 'Moving legacy data to Postgres 16');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, total_hours, description) VALUES (2, 'Website Redesign', '2023-06-01', '2024-06-01', 2, 800, 'Modernizing the front end');
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level, estimated_effort) VALUES (5001, 1, 'Schema Design', 101, '2023-02-01', 1, 40);
INSERT INTO tasks (task_id, project_id, task_name, assigned_to, due_date, priority_level, estimated_effort) VALUES (5002, 1, 'Query Optimization', 102, '2023-03-01', 1, 60);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9001, 5001, 101, 'The schema design is nearly complete.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9002, 5002, 102, 'Focusing on indexing strategy.');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (1, 1, 101, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name) VALUES (2, 1, 102, 'Architect');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN importance_rating INTEGER;