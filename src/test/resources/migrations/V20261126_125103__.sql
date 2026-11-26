DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Chicago', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'San Francisco', 300000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Austin', 150000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Boston', 400000);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, 75000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('David', 'Wilson', 'david@company.com', 3, 80000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Eve', 'Davis', 'eve@company.com', 4, 70000, 'HR Manager');

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-06-30', 1, 'active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Ad Campaign', '2024-02-01', '2024-05-01', 2, 'active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Internal Portal', '2024-03-01', '2024-09-01', 1, 'planned');

INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Setup AWS environment', 1, 40);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Migrate databases', 1, 80);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Design ad creatives', 2, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Setup social ads', 2, 30);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Gather requirements', 3, 10);

INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (3, 1, 'Developer');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (2, 2, 'Coordinator');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (4, 2, 'Support');
INSERT INTO project_assignments (emp_id, project_id, role_in_project) VALUES (3, 3, 'Developer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_assignments ADD COLUMN hours_logged INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN skills TEXT[];
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN anniversary DATE;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_leader_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE departments ADD COLUMN accounting_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders TEXT[];
ALTER TABLE project_tasks ADD COLUMN related_url TEXT;
ALTER TABLE departments ADD COLUMN business_unit VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_start DATE;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;