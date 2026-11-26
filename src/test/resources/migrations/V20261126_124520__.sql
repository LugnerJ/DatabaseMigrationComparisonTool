DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    performance_rating SMALLINT,
    manager_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score SMALLINT,
    task_category VARCHAR(100)
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO admin_user;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN participation_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN qc_check_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN facility_manager_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN steering_committee_members TEXT;
ALTER TABLE project_members ADD COLUMN sub_team_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN archival_date DATE;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE employee_details ADD COLUMN passport_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_members ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_feedback TEXT;
ALTER TABLE departments ADD COLUMN energy_efficiency_score INTEGER;
ALTER TABLE employee_details ADD COLUMN favorite_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN training_completed_date DATE;
ALTER TABLE project_tasks ADD COLUMN bug_ticket_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_level_required INTEGER;
ALTER TABLE employee_details ADD COLUMN vacation_days_accrued NUMERIC(5, 1);
ALTER TABLE projects ADD COLUMN governance_board_approval BOOLEAN;
ALTER TABLE project_members ADD COLUMN shift_assignment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_capacity INTEGER;
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN environmental_impact_rating VARCHAR(20);
ALTER TABLE project_members ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_details ADD COLUMN home_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_members ADD COLUMN performance_bonus_eligible BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN janitorial_service_provider VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE projects ADD COLUMN strategic_alignment_score INTEGER;
ALTER TABLE project_members ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN testing_cycle_id INTEGER;
ALTER TABLE departments ADD COLUMN utility_meter_id VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN vendor_agreement_expiry DATE;
ALTER TABLE project_members ADD COLUMN equipment_issued_ids TEXT;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE departments ADD COLUMN signage_template_id INTEGER;
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN confidentiality_agreement_signed BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_history_log TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE departments ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_goals_achieved BOOLEAN;
ALTER TABLE project_members ADD COLUMN project_specific_role_description TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_time_estimate_hours INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employee_details ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_requirements_specs TEXT;
ALTER TABLE project_members ADD COLUMN communication_preference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_logic_version VARCHAR(20)