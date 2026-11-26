DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(200),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    budget_allocated INTEGER,
    priority_rank INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_role VARCHAR(50),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    complexity_score INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

INSERT INTO departments (dept_id, name, budget, location) VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments (dept_id, name, budget, location) VALUES (2, 'Marketing', 250000, 'Building B');
INSERT INTO departments (dept_id, name, budget, location) VALUES (3, 'HR', 150000, 'Building C');
INSERT INTO departments (dept_id, name, budget, location) VALUES (4, 'Sales', 300000, 'Building D');
INSERT INTO departments (dept_id, name, budget, location) VALUES (5, 'Finance', 200000, 'Building E');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (101, 1, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000, 'FullTime');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (102, 1, 'Jane', 'Smith', 'j.smith@company.com', '2021-03-22', 92000, 'FullTime');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (103, 2, 'Alice', 'Brown', 'a.brown@company.com', '2019-11-10', 78000, 'PartTime');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (104, 3, 'Bob', 'Wilson', 'b.wilson@company.com', '2022-05-01', 65000, 'Contract');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, status) VALUES (105, 4, 'Charlie', 'Davis', 'c.davis@company.com', '2023-02-10', 70000, 'FullTime');

INSERT INTO projects (proj_id, name, description, start_date, end_date, manager_id) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2024-01-01', '2024-12-31', 101);
INSERT INTO projects (proj_id, name, description, start_date, end_date, manager_id) VALUES (2, 'Product Rebrand', 'New marketing strategy', '2024-02-01', '2024-08-01', 103);

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE departments ADD COLUMN region_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE employees ADD COLUMN office_seat_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN access_token_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN direct_report_id INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_crew_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_log_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_group_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN certification_date DATE;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_link_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_card_prefix VARCHAR(5);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employees ADD COLUMN pension_plan_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE projects ADD COLUMN downtime_expected BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_batch_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN heating_system_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE employees ADD COLUMN library_card_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN lighting_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN floor_material VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN social_security_id_stub VARCHAR(10);
ALTER TABLE departments ADD COLUMN entrance_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN locker_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN data_retention_period INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN gym_membership_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN window_count INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_comments TEXT;
ALTER TABLE employees ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN internet_service_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_clearance_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE departments ADD COLUMN ceiling_height_meters NUMERIC(4,2);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN career_path_label VARCHAR(50);
ALTER TABLE departments ADD COLUMN alarm_zone_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN reporting_frequency VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(64);
ALTER TABLE departments ADD COLUMN wall_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN executive_summary_text TEXT;
ALTER TABLE project_tasks ADD COLUMN notification_preference VARCHAR(20)