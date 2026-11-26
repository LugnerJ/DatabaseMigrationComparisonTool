DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50)
);
CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    owner_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    affected_table VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_performed VARCHAR(50);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 200000);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'john.doe@corp.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 92000, 1);
INSERT INTO projects (proj_name, status, owner_id) VALUES ('Migration Alpha', 'In Progress', 1);
INSERT INTO project_tasks (proj_id, task_description, priority) VALUES (1, 'Setup Database', 1);
INSERT INTO audit_logs (event_type, affected_table, details) VALUES ('CREATE', 'employees', 'Added new employee John Doe');
INSERT INTO audit_logs (event_type, affected_table, details) VALUES ('CREATE', 'projects', 'Initialized Migration Alpha');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Started migration steps', 1);
INSERT INTO project_members (proj_id, emp_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (proj_id, emp_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'White', 'bob.w@corp.com', 72000, 2);
INSERT INTO projects (proj_name, status, owner_id) VALUES ('HR Portal Update', 'Pending', 2);
INSERT INTO project_tasks (proj_id, task_description, priority) VALUES (2, 'Review policies', 2);
INSERT INTO audit_logs (event_type, affected_table, details) VALUES ('CREATE', 'departments', 'Added HR department');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Initial review', 2);
INSERT INTO project_members (proj_id, emp_id, role_name) VALUES (2, 3, 'HR Specialist');
INSERT INTO project_members (proj_id, emp_id, role_name) VALUES (2, 4, 'Consultant');
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Paris', 300000);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Green', 'c.green@corp.com', 65000, 3);
INSERT INTO projects (proj_name, status, owner_id) VALUES ('Campaign 2024', 'Planning', 3);
INSERT INTO project_tasks (proj_id, task_description, priority) VALUES (3, 'Define segments', 3);
INSERT INTO audit_logs (event_type, affected_table, details) VALUES ('CREATE', 'projects', 'Added Campaign 2024');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Brainstorming session', 3);
INSERT INTO project_members (proj_id, emp_id, role_name) VALUES (3, 5, 'Manager');
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('David', 'Blue', 'd.blue@corp.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Eve', 'Black', 'e.black@corp.com', 88000, 1);
INSERT INTO projects (proj_name, status, owner_id) VALUES ('Backend refactor', 'Active', 6);
INSERT INTO project_tasks (proj_id, task_description, priority) VALUES (4, 'Optimize queries', 1);
INSERT INTO audit_logs (event_type, affected_table, details) VALUES ('CREATE', 'employees', 'Added David Blue');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Ready to optimize', 6);
INSERT INTO project_members (proj_id, emp_id, role_name) VALUES (4, 6, 'Architect');
INSERT INTO project_members (proj_id, emp_id, role_name) VALUES (4, 7, 'Developer');