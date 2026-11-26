DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS report_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_name VARCHAR(200),
    description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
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
    role VARCHAR(50),
    joined_at DATE
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role_name VARCHAR(20),
    last_login TIMESTAMP
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO admin_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;
GRANT SELECT ON TABLE departments TO report_user;
GRANT SELECT ON TABLE employees TO report_user;
GRANT SELECT ON TABLE projects TO report_user;
GRANT SELECT ON TABLE tasks TO report_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN moderation_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN email_address VARCHAR(100);
ALTER TABLE users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG-01');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (2, 'Marketing', 'Building B', 250000.00, 'MKT-01');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO projects (project_id, project_name, status, budget_allocated) VALUES (500, 'Migration Project', 'Active', 100000.00);
INSERT INTO tasks (task_id, project_id, task_name, description) VALUES (1000, 500, 'Database Schema Setup', 'Define tables and users');
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (5000, 1000, 'Started initial setup', 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role) VALUES (9000, 500, 101, 'Lead Developer');
INSERT INTO users (username, password_hash, role_name) VALUES ('admin_sys', 'hash_value_1', 'SUPERADMIN');
INSERT INTO users (username, password_hash, role_name) VALUES ('read_only', 'hash_value_2', 'VIEWER');
UPDATE departments SET budget = budget * 1.1 WHERE dept_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE emp_id = 101;
UPDATE projects SET status = 'Completed' WHERE project_id = 500;
UPDATE tasks SET completed = TRUE WHERE task_id = 1000;
UPDATE task_comments SET moderation_status = 'Approved' WHERE comment_id = 5000;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 9000;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_sys';
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_assignment_emp ON project_assignments(emp_id);
CREATE INDEX idx_dept_name ON departments(dept_name);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_user_role ON users(role_name);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_emp_email ON employees(email);