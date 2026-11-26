DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary NUMERIC(15, 2),
    hire_date DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(20, 2),
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assignment_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (1, 'Engineering', 'ENG', 'Building A');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (2, 'Finance', 'FIN', 'Building B');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (3, 'HR', 'HRD', 'Building C');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (4, 'Sales', 'SLS', 'Building D');
INSERT INTO departments (dept_id, dept_name, dept_code, location) VALUES (5, 'Marketing', 'MKT', 'Building E');

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Lead Dev');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, 75000.00, 'Accountant');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (104, 'David', 'Davis', 'david@company.com', 4, 65000.00, 'Sales Rep');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, job_title) VALUES (105, 'Eve', 'Evans', 'eve@company.com', 5, 70000.00, 'Designer');

INSERT INTO projects (project_id, project_name, status, budget, manager_id) VALUES (1001, 'Cloud Migration', 'In Progress', 500000.00, 101);
INSERT INTO projects (project_id, project_name, status, budget, manager_id) VALUES (1002, 'Budget Audit', 'Planning', 200000.00, 103);
INSERT INTO projects (project_id, project_name, status, budget, manager_id) VALUES (1003, 'Q4 Campaign', 'Planning', 150000.00, 105);

INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (5001, 1001, 'Setup Servers', 1, 101);
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (5002, 1001, 'Configure Networking', 2, 102);
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (5003, 1002, 'Validate Ledgers', 1, 103);
INSERT INTO tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (5004, 1003, 'Social Media Ads', 3, 105);

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 5001, 'Started server provisioning', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9002, 5003, 'Auditing entries now', 103);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN work_email VARCHAR(150);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(150);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(emp_id);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN internal_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN primary_role BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN automation_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN power_usage_kwh NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE tasks ADD COLUMN related_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN cleaning_schedule_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE employees ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN server_room_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restriction TEXT;
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN log_file_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(100);
ALTER TABLE departments ADD COLUMN noise_level_index INTEGER;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN callback_uri VARCHAR(500);
ALTER TABLE employees ADD COLUMN retirement_fund_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN ventilation_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE tasks ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN peer_review_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE projects ADD COLUMN strategic_importance_index INTEGER;
ALTER TABLE tasks ADD COLUMN regression_suite_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN mail_drop_zone_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE employees ADD COLUMN entry_date DATE;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500)