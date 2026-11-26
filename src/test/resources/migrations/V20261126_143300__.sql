DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_location VARCHAR(100),
    established_date DATE,
    budget_allocation NUMERIC(15, 2),
    head_of_dept VARCHAR(100),
    office_floor INTEGER,
    has_remote_policy BOOLEAN,
    internal_phone_ext VARCHAR(10),
    meta_description TEXT
);

CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    email_address VARCHAR(150),
    is_active BOOLEAN,
    employment_type VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    years_of_experience INTEGER,
    preferred_language VARCHAR(20),
    home_address TEXT
);

CREATE TABLE project_data (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200),
    start_date DATE,
    deadline_date DATE,
    priority_level VARCHAR(10),
    client_name VARCHAR(200),
    is_public BOOLEAN,
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    status_code VARCHAR(20),
    manager_id INTEGER REFERENCES employee_records(emp_id),
    notes TEXT,
    category_tag VARCHAR(50),
    risk_factor FLOAT,
    external_reference_id VARCHAR(50)
);

CREATE TABLE employee_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES project_data(proj_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    task_description TEXT,
    assigned_date DATE,
    due_date DATE,
    completion_percentage INTEGER,
    is_urgent BOOLEAN,
    effort_hours_planned FLOAT,
    effort_hours_actual FLOAT,
    quality_score INTEGER,
    feedback_notes TEXT,
    review_date DATE,
    assigned_by_manager_id INTEGER,
    task_type VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES project_data(proj_id),
    emp_id INTEGER REFERENCES employee_records(emp_id),
    assignment_role VARCHAR(50),
    role_start_date DATE,
    role_end_date DATE,
    hours_allocated_weekly FLOAT,
    is_primary_assignment BOOLEAN,
    security_clearance_level INTEGER,
    team_grouping VARCHAR(50),
    reporting_line_id INTEGER,
    assignment_status VARCHAR(20),
    last_modified_timestamp TIMESTAMP,
    comments TEXT,
    approval_status VARCHAR(20)
);

GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON employee_records TO data_analyst_user;
GRANT SELECT ON project_data TO data_analyst_user;
GRANT SELECT ON employee_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_data TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO project_manager_user;

ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE company_departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(150);
ALTER TABLE company_departments ADD COLUMN is_operational BOOLEAN;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN security_level INTEGER;
ALTER TABLE company_departments ADD COLUMN maintenance_schedule_day VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_square_footage INTEGER;
ALTER TABLE company_departments ADD COLUMN total_desk_count INTEGER;
ALTER TABLE company_departments ADD COLUMN active_project_count INTEGER;
ALTER TABLE company_departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN region_manager_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN is_auxiliary BOOLEAN;
ALTER TABLE company_departments ADD COLUMN capacity_percentage FLOAT;
ALTER TABLE company_departments ADD COLUMN energy_efficiency_rating VARCHAR(5);
ALTER TABLE company_departments ADD COLUMN last_audit_date DATE;
ALTER TABLE company_departments ADD COLUMN audit_result_summary TEXT;
ALTER TABLE company_departments ADD COLUMN department_head_office_id INTEGER;
ALTER TABLE company_departments ADD COLUMN secondary_contact_person VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN suffix VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN birth_date DATE;
ALTER TABLE employee_records ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN education_level VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN university_name VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN graduation_year INTEGER;
ALTER TABLE employee_records ADD COLUMN current_manager_id INTEGER;
ALTER TABLE employee_records ADD COLUMN direct_report_count INTEGER;
ALTER TABLE employee_records ADD COLUMN is_remote_worker BOOLEAN;
ALTER TABLE employee_records ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE employee_records ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN language_proficiency VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE employee_records ADD COLUMN contract_expiry_date DATE;
ALTER TABLE employee_records ADD COLUMN last_promotion_date DATE;
ALTER TABLE project_data ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_data ADD COLUMN project_charter_url TEXT;
ALTER TABLE project_data ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_data ADD COLUMN internal_rate_of_return FLOAT;
ALTER TABLE project_data ADD COLUMN net_present_value FLOAT;
ALTER TABLE project_data ADD COLUMN steering_committee_name VARCHAR(100);
ALTER TABLE project_data ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE project_data ADD COLUMN stakeholder_count INTEGER;
ALTER TABLE project_data ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_data ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_data ADD COLUMN project_methodology VARCHAR(50);
ALTER TABLE project_data ADD COLUMN board_approval_date DATE;
ALTER TABLE project_data ADD COLUMN project_color_code VARCHAR(10);
ALTER TABLE project_data ADD COLUMN milestone_date_1 DATE;
ALTER TABLE project_data ADD COLUMN milestone_date_2 DATE;
ALTER TABLE project_data ADD COLUMN milestone_date_3 DATE;
ALTER TABLE project_data ADD COLUMN completion_date DATE;
ALTER TABLE project_data ADD COLUMN last_status_update_date DATE;
ALTER TABLE project_data ADD COLUMN project_owner_email VARCHAR(150);
ALTER TABLE project_data ADD COLUMN technical_debt_indicator FLOAT;
ALTER TABLE employee_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE employee_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN is_billed BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN billing_rate_multiplier FLOAT;
ALTER TABLE employee_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE employee_tasks ADD COLUMN estimated_complexity_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN actual_complexity_score INTEGER;
ALTER TABLE employee_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE employee_tasks ADD COLUMN approval_date DATE;
ALTER TABLE employee_tasks ADD COLUMN approver_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN archive_status BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN task_summary_text TEXT;
ALTER TABLE employee_tasks ADD COLUMN milestone_task_flag BOOLEAN;
ALTER TABLE employee_tasks ADD COLUMN related_jira_ticket_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN external_contributor_name VARCHAR(100);
ALTER TABLE employee_tasks ADD COLUMN task_documentation_url TEXT;
ALTER TABLE employee_tasks ADD COLUMN time_tracking_enabled BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_set_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN performance_rating FLOAT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_required_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN resource_cost_center VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN vacation_overlap_alert BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_specific_alias VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_agreement_signed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hardware_provision_date DATE;
ALTER TABLE project_assignments ADD COLUMN access_rights_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_feedback_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shadow_assignment_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN cross_departmental_indicator BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN weekly_reporting_day VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN remote_access_enabled BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN software_license_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN primary_work_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_notes_text TEXT;
ALTER TABLE project_assignments ADD COLUMN termination_reason VARCHAR(100)