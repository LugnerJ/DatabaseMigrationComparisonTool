DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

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
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Marketing', 'London', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Tokyo', 400000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Berlin', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (101, 'Alice', 'Smith', 'alice@corp.com', '2020-01-15', 1, 'Manager', 120000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (102, 'Bob', 'Jones', 'bob@corp.com', '2021-03-22', 1, 'Developer', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@corp.com', '2019-11-05', 2, 'HR Specialist', 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (104, 'David', 'Miller', 'david@corp.com', '2022-07-10', 3, 'Analyst', 80000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, job_title, salary) VALUES (105, 'Eve', 'Davis', 'eve@corp.com', '2023-01-20', 4, 'Sales Rep', 85000);

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (501, 'Cloud Migration', '2024-01-01', '2024-12-31', 'Active', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (502, 'Website Overhaul', '2024-02-01', '2024-06-01', 'Active', 101, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (503, 'Global Sales Campaign', '2024-03-01', '2024-09-01', 'Pending', 104, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (504, 'HR Portal Upgrade', '2024-04-01', '2024-08-01', 'Active', 103, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, priority_level) VALUES (505, 'Customer Retention', '2024-05-01', '2024-11-01', 'Planning', 105, 1);

INSERT INTO tasks (task_id, project_id, title, assigned_to, deadline, is_completed, estimated_hours) VALUES (1001, 501, 'Assess AWS environment', 102, '2024-02-15 17:00:00', TRUE, 40);
INSERT INTO tasks (task_id, project_id, title, assigned_to, deadline, is_completed, estimated_hours) VALUES (1002, 501, 'Implement Terraform scripts', 102, '2024-03-30 17:00:00', FALSE, 80);
INSERT INTO tasks (task_id, project_id, title, assigned_to, deadline, is_completed, estimated_hours) VALUES (1003, 502, 'Design new UI components', 102, '2024-03-15 17:00:00', TRUE, 20);
INSERT INTO tasks (task_id, project_id, title, assigned_to, deadline, is_completed, estimated_hours) VALUES (1004, 504, 'Migrate existing profiles', 103, '2024-05-15 17:00:00', FALSE, 60);
INSERT INTO tasks (task_id, project_id, title, assigned_to, deadline, is_completed, estimated_hours) VALUES (1005, 505, 'Analyze churn data', 104, '2024-06-01 17:00:00', FALSE, 50);

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1001, 102, 'Completed with zero downtime');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1002, 101, 'Ensure security groups are locked down');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 1003, 102, 'Waiting for design review');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (4, 1004, 103, 'Mapping process is complex');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5, 1005, 104, 'Working on the visualization');

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (1, 501, 101, 'Lead Architect', 200);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (2, 501, 102, 'Senior Developer', 400);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (3, 502, 102, 'Full Stack Dev', 150);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (4, 504, 103, 'HR Liaison', 100);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_allocated) VALUES (5, 505, 104, 'Lead Data Analyst', 300);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_vendor VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN accounting_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_of_contract_date DATE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_list VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN mail_station VARCHAR(20);
ALTER TABLE tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reactions_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN project_summary TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN quality_assurance_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(10);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE employees ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window_id INTEGER;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_flag VARCHAR(10);
ALTER TABLE employees ADD COLUMN retirement_date DATE;
ALTER TABLE projects ADD COLUMN audit_trail_log BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list VARCHAR(255);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN original_content_snapshot TEXT;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN development_methodology VARCHAR(20);
ALTER TABLE departments ADD COLUMN furniture_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_bonus NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(100);
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN climate_control_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN testing_environment_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN desk_layout_pattern VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN holiday_credit_hours INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN plant_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN last_viewed_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN billing_client_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN window_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN log_entry_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN travel_allowance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN source_code_repository VARCHAR(255);
ALTER TABLE departments ADD COLUMN fire_safety_tier INTEGER;
ALTER TABLE tasks ADD COLUMN hardware_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN priority_marker VARCHAR(10);
ALTER TABLE employees ADD COLUMN vaccination_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internet_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN error_log_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN project_phase_id INTEGER;
ALTER TABLE employees ADD COLUMN bio_signature_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN elevator_access_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_exists_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN active_directory_guid VARCHAR(50)