DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(id),
    bio TEXT,
    skills TEXT[],
    linkedin_url VARCHAR(500),
    emergency_contact VARCHAR(200)
);
CREATE TABLE department_assets (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    asset_name VARCHAR(255),
    serial_number VARCHAR(100),
    purchase_date DATE,
    warranty_expiry DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    owner_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    priority_level INTEGER,
    notes TEXT,
    category VARCHAR(50),
    tag_list TEXT[],
    complexity_score INTEGER,
    reviewer_id INTEGER REFERENCES employees(id),
    archived BOOLEAN DEFAULT FALSE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT ON department_assets TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS progress_percentage INTEGER;
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS custodian_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS head_of_department INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS status_label VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS certification_date DATE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blockers TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS meeting_room_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS performance_rating DECIMAL(3,2);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS maintenance_log TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS tax_id_number VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_modified_by INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS tax_residency VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS portal_url VARCHAR(500);
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS purchase_order_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS github_username VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS site_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS time_spent_total INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS fiscal_year_start INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS urgency_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS public_view_enabled BOOLEAN;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE department_assets ADD COLUMN IF NOT EXISTS location_building VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_assurance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS primary_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS preferred_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS group_identifier UUID;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resource_requirement_level INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_status BOOLEAN;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS language_proficiency_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS manager_approval_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_audience VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS business_unit_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS color_coding_hex VARCHAR(7);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS operational_hours_range VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies_resolved BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS funding_source VARCHAR(255);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS nationality VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS facility_manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS issue_tracker_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_phase VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS salary_currency VARCHAR(10);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS climate_control_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS work_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS vendor_id INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS work_permit_status VARCHAR(100);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_map_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS feedback_received TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_level_required INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS direct_supervisor_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS maintenance_schedule_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_log_json TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS training_completed_status BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_sequence_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS deployment_target_env VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS pension_contribution_percentage NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS safety_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS insurance_policy_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_override BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_dates_array TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS clearance_expiration_date DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS utility_provider_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_achieved_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS strategy_alignment_score INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS onboarding_phase_id INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS cleaning_service_contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS related_ticket_ids TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_tracking_url VARCHAR(500);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS skill_certification_expiry DATE;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS visitor_policy_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_assignment_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS reporting_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN IF NOT EXISTS network_segment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_path_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS roadmap_priority_index INTEGER;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS social_security_number_hash VARCHAR(256)