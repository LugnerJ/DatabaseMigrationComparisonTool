DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS service_account;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    github_handle VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    progress_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name, location, budget, head_of_department) VALUES 
('Engineering', 'Building A', 500000.00, 'Alice Smith'),
('Marketing', 'Building B', 200000.00, 'Bob Jones'),
('Human Resources', 'Building C', 100000.00, 'Charlie Brown');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES
('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'active'),
('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, 'active'),
('Mike', 'Ross', 'mike.ross@corp.com', 2, '2022-06-10', 75000, 'active');

INSERT INTO projects (title, description, start_date, deadline, priority_level) VALUES
('Cloud Migration', 'Migrate all servers to AWS', '2023-01-01', '2024-01-01', 1),
('New Website', 'Launch responsive website', '2023-05-01', '2023-12-01', 2);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT SELECT ON projects TO service_account;
GRANT SELECT ON project_tasks TO service_account;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN read_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task INTEGER;
ALTER TABLE employees ADD COLUMN office_seat VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN office_key_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN probation_end DATE;
ALTER TABLE project_assignments ADD COLUMN project_role_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN skills_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN comment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE departments ADD COLUMN opening_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_contact_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN bank_account_last_four VARCHAR(4);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN;
ALTER TABLE projects ADD COLUMN public_display_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_contact_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN printer_ip VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN target_os VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN spam_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN coffee_machine_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN git_repo_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_from_home_allowance NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN hardware_requirements TEXT;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN annual_leave_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN hardware_access_rights BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_performance_rating NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE departments ADD COLUMN cleaning_crew_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_office_equipment_grant NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN project_specific_nda_signed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE task_comments ADD COLUMN tag_list TEXT[];
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE departments ADD COLUMN storage_limit_gb INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN training_requirements_met BOOLEAN;
ALTER TABLE task_comments ADD COLUMN deleted_by_user_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN deployment_frequency_per_month INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating_score INTEGER;
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_override_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN local_network_segment VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN error_log_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN auto_save_session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_part_of_program BOOLEAN;
ALTER TABLE departments ADD COLUMN physical_access_level INTEGER;
ALTER TABLE employees ADD COLUMN keycard_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN reference_link VARCHAR(500);