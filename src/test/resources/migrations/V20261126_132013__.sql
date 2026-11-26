DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(12, 2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours NUMERIC(6, 2),
    status VARCHAR(20)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    role_description TEXT,
    assigned_date DATE
);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, 95000.00, '2020-01-15');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 1, 105000.00, '2019-03-22');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (50, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 102);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1001, 50, 'Database Schema Design', 40.50, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1002, 50, 'API Integration', 120.00, 'In Progress');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date) VALUES (500, 101, 1001, 'Lead Developer', '2023-06-02');
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Berlin', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Paris', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'IT', 'Tokyo', 400000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'Operations', 'Sydney', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (103, 'Alice', 'Brown', 'alice.b@example.com', 2, 75000.00, '2021-05-10');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (104, 'Bob', 'White', 'bob.w@example.com', 3, 65000.00, '2022-02-14');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (105, 'Charlie', 'Davis', 'charlie.d@example.com', 4, 85000.00, '2021-11-30');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (106, 'David', 'Miller', 'david.m@example.com', 5, 95000.00, '2020-08-20');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date) VALUES (107, 'Eve', 'Wilson', 'eve.w@example.com', 6, 70000.00, '2023-01-05');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (51, 'App Redesign', '2023-09-01', '2024-09-01', 2, 106);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (52, 'Security Audit', '2023-12-01', '2024-03-01', 1, 102);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, manager_id) VALUES (53, 'Marketing Expansion', '2024-01-01', '2024-12-31', 3, 103);
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1003, 51, 'UI Prototyping', 80.00, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1004, 51, 'User Testing', 60.00, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1005, 52, 'Vulnerability Scan', 20.00, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1006, 52, 'Patching', 30.00, 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1007, 53, 'Campaign Setup', 50.00, 'Pending');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date) VALUES (501, 103, 1007, 'Campaign Manager', '2024-01-05');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date) VALUES (502, 106, 1003, 'Lead Designer', '2023-09-10');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date) VALUES (503, 102, 1005, 'Lead Analyst', '2023-12-05');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE departments ADD COLUMN email_address VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN documentation_link TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN feedback_note TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN milestones_count INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_hq BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN work_history_summary TEXT;
ALTER TABLE employees ADD COLUMN skills_list VARCHAR(200);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(200);
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_required VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN review_date DATE;
ALTER TABLE project_assignments ADD COLUMN hours_spent NUMERIC(6, 2);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN tax_code VARCHAR(10);