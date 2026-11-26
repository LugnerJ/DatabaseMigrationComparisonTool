DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    salary_grade INTEGER,
    office_phone VARCHAR(50),
    notes TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES employee_profiles(emp_id),
    total_budget NUMERIC(15, 2),
    description TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description VARCHAR(100),
    join_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER REFERENCES project_tasks(task_id),
    category VARCHAR(50),
    priority_level VARCHAR(20),
    comments TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);

INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 'Senior Engineer');
INSERT INTO employee_profiles (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 'Marketing Lead');

INSERT INTO projects (project_id, project_code, project_name, start_date, status, priority, owner_id, total_budget) VALUES (1001, 'PRJ-001', 'Cloud Migration', '2023-01-01', 'Active', 1, 101, 150000.00);
INSERT INTO projects (project_id, project_code, project_name, start_date, status, priority, owner_id, total_budget) VALUES (1002, 'PRJ-002', 'Brand Refresh', '2023-02-01', 'Planning', 2, 102, 75000.00);

INSERT INTO project_members (member_id, project_id, emp_id, role_description, join_date, is_lead, allocation_percentage) VALUES (1, 1001, 101, 'Architect', '2023-01-01', TRUE, 100);
INSERT INTO project_members (member_id, project_id, emp_id, role_description, join_date, is_lead, allocation_percentage) VALUES (2, 1002, 102, 'Coordinator', '2023-02-01', TRUE, 50);

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, category, priority_level) VALUES (5001, 1001, 'Setup DB', 101, '2023-02-15', FALSE, 40, 'Dev', 'High');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, is_completed, estimated_hours, category, priority_level) VALUES (5002, 1002, 'Design Logo', 102, '2023-03-01', FALSE, 20, 'Design', 'Medium');

ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN internal_extension_number INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_approval_id INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contact_name VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN annual_audit_scheduled_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN emergency_contact_info VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_lifecycle_stage VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN dietary_restrictions_info TEXT;
ALTER TABLE departments ADD COLUMN tax_reporting_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automated_test_status VARCHAR(30);
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_billing_type VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_code_iso VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN validation_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN internal_login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_data_classification VARCHAR(30);
ALTER TABLE employee_profiles ADD COLUMN digital_signature_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_ledger_account VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archival_status_code INTEGER;
ALTER TABLE project_members ADD COLUMN badge_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_objective_text TEXT;
ALTER TABLE employee_profiles ADD COLUMN background_check_status VARCHAR(30);
ALTER TABLE departments ADD COLUMN secondary_ledger_account VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN regression_suite_link VARCHAR(500);
ALTER TABLE project_members ADD COLUMN project_workspace_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year_alignment INTEGER;
ALTER TABLE employee_profiles ADD COLUMN corporate_card_limit NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN payroll_batch_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN escalation_contact_id INTEGER;
ALTER TABLE project_members ADD COLUMN task_notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_language_code CHAR(2);
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_members ADD COLUMN role_description_legacy TEXT;
ALTER TABLE projects ADD COLUMN market_segment_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN workstation_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_item_origin_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN current_shift_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_assessment_rating VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN health_insurance_plan_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN branch_office_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN manual_intervention_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN performance_rating_score INTEGER;
ALTER TABLE projects ADD COLUMN project_management_methodology VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN security_clearance_expiry_date DATE;
ALTER TABLE departments ADD COLUMN iso_standard_certification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN project_contribution_category VARCHAR(30);
ALTER TABLE projects ADD COLUMN external_partner_id VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN hardware_provisioning_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_period_start_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN technical_debt_note TEXT;
ALTER TABLE project_members ADD COLUMN team_roster_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_funding_source_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN employee_status_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN unit_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(50);
ALTER TABLE project_members ADD COLUMN session_token_expiry_duration INTERVAL;
ALTER TABLE projects ADD COLUMN project_vision_statement TEXT;
ALTER TABLE employee_profiles ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN inventory_location_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN story_point_value INTEGER;
ALTER TABLE project_members ADD COLUMN last_access_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN resource_planning_category VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN unit_test_coverage_percentage NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN workstation_location_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_governance_tier VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN onboarding_completed_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN management_committee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN business_value_score INTEGER;
ALTER TABLE project_members ADD COLUMN skill_set_tag_list VARCHAR(255);
ALTER TABLE projects ADD COLUMN public_facing_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_profiles ADD COLUMN career_path_indicator VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_capacity_threshold INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_approval_timestamp TIMESTAMP;
ALTER TABLE project_members ADD COLUMN certification_status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE employee_profiles ADD COLUMN last_promotion_date DATE;
ALTER TABLE departments ADD COLUMN regional_regulatory_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_template_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN supervisor_approval_timestamp TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_satisfaction_target_score INTEGER;
ALTER TABLE employee_profiles ADD COLUMN social_security_id_hash VARCHAR(64);
ALTER TABLE departments ADD COLUMN audit_trail_log_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN production_deploy_scheduled_date DATE;
ALTER TABLE project_members ADD COLUMN internal_project_role_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type_descriptor VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN time_zone_offset_value VARCHAR(10);
ALTER TABLE departments ADD COLUMN division_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_rule_set_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_rights_policy_id VARCHAR(20)