DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_level INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER,
    estimated_cost DECIMAL(15, 2)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_name VARCHAR(50),
    hours_allocated INTEGER,
    start_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN utilization_rate DECIMAL(5, 2);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier DECIMAL(4, 2);
ALTER TABLE employees ADD COLUMN address_line_1 VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_trail_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN tax_id_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN security_clearance_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_policy_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN team_lead_emp_id INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_body_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_completed_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN intranet_url TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE employees ADD COLUMN performance_rating DECIMAL(3, 1);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN innovation_index INTEGER;
ALTER TABLE tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE departments ADD COLUMN energy_efficiency_rating VARCHAR(5);
ALTER TABLE projects ADD COLUMN carbon_offset_value DECIMAL(10, 2);
ALTER TABLE tasks ADD COLUMN remediation_steps TEXT;
ALTER TABLE project_assignments ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE employees ADD COLUMN union_member_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN evacuation_floor_id INTEGER;
ALTER TABLE projects ADD COLUMN patent_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_token_key VARCHAR(100);
ALTER TABLE employees ADD COLUMN internal_messenger_handle VARCHAR(50);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(50);
ALTER TABLE projects ADD COLUMN commercial_secret_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN rollback_script_path TEXT;
ALTER TABLE project_assignments ADD COLUMN vpn_profile_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN payroll_bank_id VARCHAR(30);
ALTER TABLE departments ADD COLUMN parking_spot_count INTEGER;
ALTER TABLE projects ADD COLUMN lead_investor_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN automation_script_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN badge_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN sabbatical_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN lounge_access_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN investment_round VARCHAR(20);
ALTER TABLE tasks ADD COLUMN data_migration_batch_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN system_role_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN salary_review_date DATE;
ALTER TABLE departments ADD COLUMN security_camera_count INTEGER;
ALTER TABLE projects ADD COLUMN branding_guideline_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN incident_priority VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN desk_location_code VARCHAR(20)