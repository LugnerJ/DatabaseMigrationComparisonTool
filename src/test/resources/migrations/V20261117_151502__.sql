DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS intern_user;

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
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE,
    performance_score INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    deadline DATE,
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON projects TO intern_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Berlin', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Paris', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'IT', 'Tokyo', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_score) VALUES (101, 'John', 'Doe', 'john@example.com', 1, 80000, '2020-01-15', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_score) VALUES (102, 'Jane', 'Smith', 'jane@example.com', 1, 85000, '2019-03-22', 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_score) VALUES (103, 'Bob', 'Brown', 'bob@example.com', 2, 60000, '2021-06-10', 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_score) VALUES (104, 'Alice', 'White', 'alice@example.com', 3, 55000, '2022-02-01', 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, hire_date, performance_score) VALUES (105, 'Charlie', 'Black', 'charlie@example.com', 4, 70000, '2021-11-11', 4);

INSERT INTO projects (project_id, project_name, deadline, priority, dept_id) VALUES (501, 'Cloud Migration', '2024-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, deadline, priority, dept_id) VALUES (502, 'Web Redesign', '2024-06-30', 2, 2);
INSERT INTO projects (project_id, project_name, deadline, priority, dept_id) VALUES (503, 'Security Audit', '2024-09-15', 1, 5);

INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1001, 501, 'Design architecture', 40, 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1002, 501, 'Data migration', 120, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, estimated_hours, status) VALUES (1003, 502, 'UI drafting', 30, 'Pending');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (1, 101, 1001, '2023-01-01');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (2, 102, 1002, '2023-02-01');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, assigned_date) VALUES (3, 103, 1003, '2023-03-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN assigned_by_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN policy_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN completion_percent INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;
ALTER TABLE departments ADD COLUMN server_id INTEGER;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN contract_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE project_assignments ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE departments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_date DATE;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN dietary_restriction TEXT;
ALTER TABLE projects ADD COLUMN storage_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_id INTEGER;
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_fund_id INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_note TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN hobby_list TEXT;
ALTER TABLE projects ADD COLUMN public_view BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN auto_close_date DATE;
ALTER TABLE project_assignments ADD COLUMN final_report_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN license_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_filter VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_order INTEGER;
ALTER TABLE departments ADD COLUMN zone_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN commute_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN reference_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_schedule_id INTEGER;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN color_theme VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN attachment_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN signature_id INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_id INTEGER;
ALTER TABLE employees ADD COLUMN internal_extension INTEGER;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN cache_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN export_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20)