DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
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
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(50),
    user_name VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT ON project_tasks TO staff_member;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Human Resources', 'Chicago', 150000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (4, 'Sales', 'Austin', 300000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (5, 'Support', 'Remote', 100000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 72000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Diana', 'Prince', 'diana@company.com', 4, '2022-06-10', 82000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Edward', 'Norton', 'edward@company.com', 5, '2023-01-20', 65000.00);

INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, status) VALUES (5001, 'Cloud Migration', '2023-05-01', '2024-05-01', 101, 'In Progress');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, status) VALUES (5002, 'Brand Refresh', '2023-06-01', '2023-12-31', 103, 'Planned');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, manager_id, status) VALUES (5003, 'New Hire Portal', '2023-08-15', '2024-02-28', 101, 'In Progress');

INSERT INTO project_tasks (task_id, proj_id, title, priority, assigned_to, deadline) VALUES (9001, 5001, 'Setup AWS environment', 1, 102, '2023-09-30 17:00:00');
INSERT INTO project_tasks (task_id, proj_id, title, priority, assigned_to, deadline) VALUES (9002, 5001, 'Data Migration', 2, 101, '2023-10-15 17:00:00');
INSERT INTO project_tasks (task_id, proj_id, title, priority, assigned_to, deadline) VALUES (9003, 5002, 'Logo Design', 3, 103, '2023-09-01 17:00:00');

INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role, joined_at) VALUES (10001, 101, 5001, 'Lead Architect', '2023-05-01');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role, joined_at) VALUES (10002, 102, 5001, 'DevOps Engineer', '2023-05-05');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role, joined_at) VALUES (10003, 103, 5002, 'Marketing Lead', '2023-06-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN manager_emp_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE audit_logs ADD COLUMN extra_info TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN host_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN office_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN subtasks_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN process_id INTEGER;
ALTER TABLE departments ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN performance_score INTEGER;
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN app_version VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_numbers TEXT;
ALTER TABLE projects ADD COLUMN next_review_date DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_amount NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(5, 1);
ALTER TABLE departments ADD COLUMN safety_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE audit_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE departments ADD COLUMN storage_capacity INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE departments ADD COLUMN equipment_list TEXT;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN vacation_days_taken INTEGER;
ALTER TABLE departments ADD COLUMN floor_access_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN auto_close_days INTEGER;
ALTER TABLE employees ADD COLUMN gender_identity VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE audit_logs ADD COLUMN request_uri TEXT;
ALTER TABLE departments ADD COLUMN network_subnet VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN clearance_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN access_card_prefix VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN visual_color_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN response_code INTEGER;
ALTER TABLE departments ADD COLUMN visitor_policy TEXT;
ALTER TABLE projects ADD COLUMN project_logo_blob_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN cache_key VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE projects ADD COLUMN retention_policy_id INTEGER;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_ping_time TIMESTAMP;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE departments ADD COLUMN hvac_zone_id INTEGER;
ALTER TABLE projects ADD COLUMN client_id_ext VARCHAR(50);