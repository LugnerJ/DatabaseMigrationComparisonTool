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
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP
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
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);
CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN utilization_percentage INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN milestone_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN segment_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurring_task_id INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN tax_jurisdiction VARCHAR(100);
ALTER TABLE tasks ADD COLUMN notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE projects ADD COLUMN market_sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN automation_id INTEGER;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN work_visa_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(255);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE tasks ADD COLUMN label_tags TEXT;
ALTER TABLE projects ADD COLUMN launch_region VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);
ALTER TABLE tasks ADD COLUMN log_entry_id INTEGER;
ALTER TABLE projects ADD COLUMN primary_goal TEXT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN utility_subscription_id INTEGER;
ALTER TABLE tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE projects ADD COLUMN governance_policy_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN zone_id INTEGER;
ALTER TABLE tasks ADD COLUMN completion_verification_user_id INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_cycle_days INTEGER;
ALTER TABLE employees ADD COLUMN profile_photo_url VARCHAR(512);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN success_metric_target NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN education_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE tasks ADD COLUMN temporary_access_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_contact_info TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN environmental_impact_score INTEGER;
ALTER TABLE employees ADD COLUMN commute_distance_miles NUMERIC(5, 1);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN source_code_reference_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(255);
ALTER TABLE employees ADD COLUMN medical_clearance_date DATE;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE tasks ADD COLUMN error_count INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_date DATE;
ALTER TABLE employees ADD COLUMN disciplinary_record_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_plan_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_attempt_count INTEGER;
ALTER TABLE projects ADD COLUMN feedback_loop_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN performance_rating_score INTEGER;
ALTER TABLE departments ADD COLUMN tenant_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN execution_environment VARCHAR(50)