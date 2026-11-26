DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT,
    status VARCHAR(50),
    budget_allocated INT,
    description TEXT
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    progress_percentage INT,
    estimated_hours INT,
    actual_hours INT,
    category VARCHAR(100),
    priority_level INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    author_id INT REFERENCES employees(emp_id),
    comment_text TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_on TIMESTAMP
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
GRANT SELECT ON task_comments TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 150000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'John', 'Doe', 'john@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Jane', 'Smith', 'jane@company.com', 1, 98000, 'Tech Lead');
INSERT INTO projects (project_id, project_name, status, budget_allocated) VALUES (500, 'Cloud Migration', 'IN_PROGRESS', 250000);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, progress_percentage) VALUES (1001, 500, 101, 'Database Refactoring', 45);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, progress_percentage) VALUES (1002, 500, 102, 'API Integration', 10);
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text, created_at) VALUES (5001, 1001, 102, 'Code review complete.', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_on) VALUES (9001, 500, 101, 'Lead Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, assigned_on) VALUES (9002, 500, 102, 'System Architect', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level INT;
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE tasks ADD COLUMN last_modified_by INT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN department_head_id INT REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN department_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN billing_rate INT;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN sub_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_impact INT;
ALTER TABLE projects ADD COLUMN compliance_req_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN testing_notes TEXT;
ALTER TABLE tasks ADD COLUMN documentation_url VARCHAR(500);