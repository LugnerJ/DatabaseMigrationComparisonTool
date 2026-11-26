DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    salary NUMERIC(12, 2),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_description TEXT,
    priority INT,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'Building C', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (101, 'Alice', 'Smith', 1, 'alice@company.com', 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (102, 'Bob', 'Jones', 1, 'bob@company.com', 92000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (103, 'Charlie', 'Brown', 2, 'charlie@company.com', 60000.00);
INSERT INTO employees (emp_id, first_name, last_name, dept_id, email, salary) VALUES (104, 'David', 'Wilson', 3, 'david@company.com', 75000.00);

INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status) VALUES (1, 'Cloud Migration', 1, '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status) VALUES (2, 'AI Research', 1, '2023-06-01', '2024-06-01', 'planned');
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, status) VALUES (3, 'New Brand Campaign', 3, '2023-09-01', '2023-11-01', 'active');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (1, 1, 101, 'Refactor Database', 1, '2023-05-01');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (2, 1, 102, 'Setup Kubernetes', 1, '2023-06-01');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (3, 3, 104, 'Design Social Assets', 2, '2023-10-01');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, due_date) VALUES (4, 1, 101, 'Final Audit', 3, '2023-12-01');

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_cap NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INT;
ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN objective_description TEXT;
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_access_token VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN access_key VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INT;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE projects ADD COLUMN resource_group_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INT;
ALTER TABLE departments ADD COLUMN owner_id INT;
ALTER TABLE employees ADD COLUMN supervisor_id INT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_pass BOOLEAN;
ALTER TABLE departments ADD COLUMN facility_manager_id INT;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INT;