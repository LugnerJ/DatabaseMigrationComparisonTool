DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated INTEGER
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 5000000);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 2000000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, 95000, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, 105000, 'Architect');
INSERT INTO projects (project_id, project_name, status, budget_allocated) VALUES (50, 'Cloud Migration', 'Active', 100000);
INSERT INTO projects (project_id, project_name, status, budget_allocated) VALUES (51, 'Data Warehouse', 'Planned', 250000);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1001, 50, 'Database Schema Design', 102);
INSERT INTO tasks (task_id, project_id, title, assigned_to) VALUES (1002, 50, 'API Integration', 101);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, hours_allocated) VALUES (1, 50, 101, 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, hours_allocated) VALUES (2, 50, 102, 80);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN accounting_unit VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocked_by INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_assignments_emp ON project_assignments(emp_id);
CREATE INDEX idx_dept_name ON departments(name);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_tasks_due ON tasks(due_date);
CREATE INDEX idx_assignments_proj ON project_assignments(project_id)