DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category_name VARCHAR(50),
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(emp_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation VARCHAR(10),
    performed_by VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO manager_user;
GRANT SELECT ON employees TO manager_user;

INSERT INTO departments (dept_name, dept_code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Finance', 'FIN', 'Building D');
INSERT INTO departments (dept_name, dept_code, location) VALUES ('Sales', 'SLS', 'Building E');

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Charlie', 'Davis', 'charlie@company.com', 65000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Diana', 'Evans', 'diana@company.com', 95000, 4);

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 500000, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('AI Research', 750000, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Market Expansion', 300000, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'Database Schema Design', 1, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (1, 'API Development', 2, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority) VALUES (2, 'Data Cleaning', 1, 1);

INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, emp_id, role) VALUES (2, 1, 'Research Lead');

INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Design looks good.', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (2, 'Needs more testing.', 2);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (3, 'Pending data source.', 1);

INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, operation, performed_by) VALUES ('project_tasks', 'INSERT', 'admin');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;