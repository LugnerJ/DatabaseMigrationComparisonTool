DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    deadline DATE,
    lead_emp_id INT REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    priority INT,
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    update_note TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role_description VARCHAR(255),
    allocated_hours INT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON task_logs TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT INSERT ON task_logs TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT manager_role TO app_user;
GRANT developer_role TO app_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building B', 250000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building C', 300000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, '2019-07-22', 75000);
INSERT INTO projects (project_name, status, deadline, lead_emp_id) VALUES ('Alpha System', 'Active', '2025-12-31', 1);
INSERT INTO projects (project_name, status, deadline, lead_emp_id) VALUES ('Beta UI', 'Planning', '2025-06-01', 3);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Database Schema', 'Design the new normalized structure', 1, 1);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'API Setup', 'Configure the REST endpoints', 2, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Logo Design', 'Create branding assets', 1, 3);
INSERT INTO task_logs (task_id, update_note) VALUES (1, 'Initial phase started');
INSERT INTO task_logs (task_id, update_note) VALUES (2, 'Framework selected');
INSERT INTO task_logs (task_id, update_note) VALUES (3, 'Sketches drafted');
INSERT INTO project_assignments (emp_id, project_id, role_description, allocated_hours) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO project_assignments (emp_id, project_id, role_description, allocated_hours) VALUES (2, 1, 'Full Stack Dev', 40);
INSERT INTO project_assignments (emp_id, project_id, role_description, allocated_hours) VALUES (3, 2, 'Lead Designer', 30);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_days INT DEFAULT 5;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_logs ADD COLUMN modified_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_logs ADD COLUMN log_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_of_dept_id INT REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate INT;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_logs ADD COLUMN resolution_time INTERVAL;
ALTER TABLE departments ADD COLUMN fiscal_year INT;
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE employees ADD COLUMN clearance_level INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_logs ADD COLUMN author_id INT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN performance_score INT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by INT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN sequence_number INT;
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN integration_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_level_agreement VARCHAR(50);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN effort_units VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE task_logs ADD COLUMN transaction_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN board_column VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE task_logs ADD COLUMN machine_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE task_logs ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE departments ADD COLUMN managed_by_id INT;
ALTER TABLE employees ADD COLUMN work_arrangement VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE task_logs ADD COLUMN client_ip VARCHAR(45)