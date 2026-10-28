DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255)
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100),
    office_phone VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    estimated_hours INTEGER,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    points_effort INTEGER,
    category VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    hours_allocated INTEGER,
    role_in_project VARCHAR(100),
    start_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score REAL;
ALTER TABLE project_assignments ADD COLUMN secondary_role VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (1, 'Engineering', 'Building A', 500000.00, 'Alice');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (2, 'Human Resources', 'Building B', 100000.00, 'Bob');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, role_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Senior Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, role_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 95000, 'Team Lead');
INSERT INTO projects (project_id, project_name, status, priority_level, lead_emp_id) VALUES (1, 'Migration Alpha', 'In Progress', 1, 102);
INSERT INTO tasks (task_id, project_id, title, assigned_to, points_effort) VALUES (5001, 1, 'Database Schema Setup', 101, 5);
INSERT INTO task_comments (comment_id, task_id, emp_id, content) VALUES (9001, 5001, 101, 'Schema is ready for review.');
UPDATE employees SET salary = salary + 5000 WHERE role_title = 'Senior Dev';
UPDATE projects SET status = 'Completed' WHERE project_name = 'Migration Alpha' AND status != 'Completed';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 5001;
ALTER TABLE departments ADD COLUMN extension_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN linkedin_url TEXT;
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN requires_nda BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN expected_roi NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO departments (dept_id, dept_name, location, budget, manager_name) VALUES (3, 'Marketing', 'Building C', 250000.00, 'Charlie');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, role_title) VALUES (201, 'Eve', 'Brown', 'eve.brown@corp.com', 3, '2022-06-01', 70000, 'Analyst');
UPDATE employees SET is_active = FALSE WHERE emp_id = 201;
DELETE FROM task_comments WHERE comment_id = 9001;
DELETE FROM tasks WHERE task_id = 5001;
DELETE FROM projects WHERE project_id = 1;
DELETE FROM employees WHERE emp_id = 101;
DELETE FROM employees WHERE emp_id = 102;
DELETE FROM employees WHERE emp_id = 201;
DELETE FROM departments WHERE dept_id = 1;
DELETE FROM departments WHERE dept_id = 2;
DELETE FROM departments WHERE dept_id = 3