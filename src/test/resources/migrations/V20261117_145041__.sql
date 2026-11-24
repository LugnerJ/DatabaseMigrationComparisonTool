DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_viewer;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date DATE,
    status VARCHAR(50),
    description TEXT
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO app_user_admin;
GRANT employee_role TO app_user_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO employee_role;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'London', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 2, 85000.00);
INSERT INTO projects (proj_id, proj_name, status, dept_id) VALUES (501, 'Cloud Migration', 'Active', 1);
INSERT INTO tasks (task_id, proj_id, title, priority) VALUES (1001, 501, 'Database Schema Setup', 1);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (1, 1001, 101, 'Starting the migration process.');
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE proj_id = 501 AND status = 'Active';
UPDATE tasks SET status = 'In Progress' WHERE task_id = 1001;
UPDATE task_comments SET comment_text = 'Migration in progress' WHERE comment_id = 1;
UPDATE project_assignments SET role_name = 'Lead' WHERE assignment_id = 1;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Paris', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Alice', 'Brown', 'abrown@example.com', 3, 70000.00);
INSERT INTO projects (proj_id, proj_name, status, dept_id) VALUES (502, 'Onboarding Portal', 'Pending', 3);
INSERT INTO tasks (task_id, proj_id, title, priority) VALUES (1002, 502, 'Design Phase', 2);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (2, 1002, 103, 'Needs approval.');
UPDATE departments SET budget = 210000.00 WHERE dept_id = 3;
UPDATE employees SET salary = 72000.00 WHERE emp_id = 103;
UPDATE projects SET status = 'Active' WHERE proj_id = 502;
UPDATE tasks SET status = 'Review' WHERE task_id = 1002;
UPDATE task_comments SET comment_text = 'Design approved' WHERE comment_id = 2;
UPDATE project_assignments SET role_name = 'Contributor' WHERE assignment_id = 2;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Tokyo', 400000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Bob', 'White', 'bwhite@example.com', 4, 75000.00);
INSERT INTO projects (proj_id, proj_name, status, dept_id) VALUES (503, 'Brand Campaign', 'Active', 4);
INSERT INTO tasks (task_id, proj_id, title, priority) VALUES (1003, 503, 'Logo Redesign', 1);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (3, 1003, 104, 'Drafting initial sketches.');
UPDATE departments SET budget = 450000.00 WHERE dept_id = 4;
UPDATE employees SET salary = 78000.00 WHERE emp_id = 104;
UPDATE projects SET status = 'Planning' WHERE proj_id = 503;
UPDATE tasks SET status = 'Backlog' WHERE task_id = 1003;
UPDATE task_comments SET comment_text = 'Sketches updated' WHERE comment_id = 3;
UPDATE project_assignments SET role_name = 'Support' WHERE assignment_id = 3;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Berlin', 150000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (105, 'Charlie', 'Green', 'cgreen@example.com', 5, 65000.00);
INSERT INTO projects (proj_id, proj_name, status, dept_id) VALUES (504, 'Ticket System', 'Active', 5);
INSERT INTO tasks (task_id, proj_id, title, priority) VALUES (1004, 504, 'UI Update', 3);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (4, 1004, 105, 'Feedback received.');
UPDATE departments SET budget = 160000.00 WHERE dept_id = 5;
UPDATE employees SET salary = 68000.00 WHERE emp_id = 105;
UPDATE projects SET status = 'Maintenance' WHERE proj_id = 504;
UPDATE tasks SET status = 'Closed' WHERE task_id = 1004;
UPDATE task_comments SET comment_text = 'Feedback incorporated' WHERE comment_id = 4;
UPDATE project_assignments SET role_name = 'Analyst' WHERE assignment_id = 4;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN start_time TIME;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN complexity INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0