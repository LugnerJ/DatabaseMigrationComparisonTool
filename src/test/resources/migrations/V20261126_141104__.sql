DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    dept_code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(20),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    ssn_hash VARCHAR(64),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER,
    budget_allocated INTEGER,
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_details(emp_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    priority VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_details(emp_id),
    role_description TEXT,
    assigned_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (1, 'Engineering', 'Building A', 5000000, 'ENG');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (2, 'HR', 'Building B', 1000000, 'HR');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (3, 'Marketing', 'Building C', 2500000, 'MKT');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (4, 'Sales', 'Building D', 3000000, 'SAL');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (5, 'Finance', 'Building A', 2000000, 'FIN');
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@example.com', 1, 95000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@example.com', 1, 105000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Alice', 'Johnson', 'ajohnson@example.com', 2, 75000);
INSERT INTO employee_details (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Bob', 'Brown', 'bbrown@example.com', 3, 80000);
INSERT INTO projects (project_id, project_name, status, dept_id, priority_level) VALUES (501, 'System Migration', 'In Progress', 1, 1);
INSERT INTO projects (project_id, project_name, status, dept_id, priority_level) VALUES (502, 'Q4 Marketing', 'Planned', 3, 2);
INSERT INTO projects (project_id, project_name, status, dept_id, priority_level) VALUES (503, 'Budget Audit', 'Active', 5, 1);
INSERT INTO projects (project_id, project_name, status, dept_id, priority_level) VALUES (504, 'New HR Portal', 'Planning', 2, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority) VALUES (1001, 501, 'Database Schema Update', 101, 'High');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority) VALUES (1002, 501, 'API Integration', 102, 'High');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority) VALUES (1003, 502, 'Ad Campaign Draft', 104, 'Medium');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority) VALUES (1004, 503, 'Audit Documentation', 103, 'High');
ALTER TABLE departments ADD COLUMN internal_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN active_flag INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN migration_ref VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE employee_details ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employee_details ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'PENDING';
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
UPDATE departments SET description = 'Core engineering teams' WHERE dept_id = 1;
UPDATE departments SET description = 'Human Resources and recruitment' WHERE dept_id = 2;
UPDATE departments SET description = 'Marketing and branding' WHERE dept_id = 3;
UPDATE departments SET description = 'Sales and account management' WHERE dept_id = 4;
UPDATE departments SET description = 'Financial oversight and reporting' WHERE dept_id = 5;
UPDATE projects SET notes = 'Critical path item' WHERE project_id = 501;
UPDATE projects SET notes = 'Subject to change' WHERE project_id = 502;
UPDATE projects SET notes = 'Strict deadline' WHERE project_id = 503;
UPDATE projects SET notes = 'HR internal initiative' WHERE project_id = 504;
UPDATE project_tasks SET completion_percentage = 50 WHERE task_id = 1001;
UPDATE project_tasks SET completion_percentage = 25 WHERE task_id = 1002;
UPDATE project_tasks SET completion_percentage = 0 WHERE task_id = 1003;
UPDATE project_tasks SET completion_percentage = 80 WHERE task_id = 1004;
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, is_lead) VALUES (9001, 501, 101, 'Lead Dev', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, is_lead) VALUES (9002, 501, 102, 'Senior Dev', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, is_lead) VALUES (9003, 502, 104, 'Campaign Lead', TRUE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, is_lead) VALUES (9004, 503, 103, 'Finance Liaison', FALSE);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, is_lead) VALUES (9005, 504, 103, 'HR Coordinator', TRUE)