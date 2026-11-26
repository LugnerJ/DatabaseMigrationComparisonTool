DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_log;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS read_only_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    location_code INT
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INT,
    performance_rating INT,
    years_experience INT,
    certification_status VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    priority_level INT,
    budget_allocated INT,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_description TEXT,
    assigned_to_employee_id INT REFERENCES employee_profiles(id),
    due_date DATE,
    estimated_hours INT,
    actual_hours INT,
    task_priority INT,
    is_completed BOOLEAN
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employee_profiles(id),
    role_description VARCHAR(255),
    hours_per_week INT,
    start_date DATE,
    is_active BOOLEAN
);
CREATE TABLE employee_log (
    log_id SERIAL PRIMARY KEY,
    employee_id INT,
    log_event VARCHAR(255),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    event_severity INT
);
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_building_number INT;
ALTER TABLE employee_profiles ADD COLUMN security_clearance_level INT;
ALTER TABLE employee_profiles ADD COLUMN access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_id INT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN subtask_count INT;
ALTER TABLE project_tasks ADD COLUMN dependency_id INT;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_id INT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate INT;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN signoff_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_id INT;
ALTER TABLE employee_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employee_log ADD COLUMN device_id VARCHAR(255);
ALTER TABLE employee_log ADD COLUMN browser_info VARCHAR(255);
ALTER TABLE employee_log ADD COLUMN session_id VARCHAR(255);
ALTER TABLE employee_log ADD COLUMN error_code INT;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN suffix VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN mobile_phone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN validation_date DATE;
ALTER TABLE project_tasks ADD COLUMN approver_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN retest_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automated_test_run_id INT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INT;
ALTER TABLE project_assignments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employee_log ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE employee_log ADD COLUMN request_method VARCHAR(10);
ALTER TABLE employee_log ADD COLUMN http_status_code INT;
ALTER TABLE employee_log ADD COLUMN processing_time_ms INT;
ALTER TABLE employee_log ADD COLUMN server_id VARCHAR(50)