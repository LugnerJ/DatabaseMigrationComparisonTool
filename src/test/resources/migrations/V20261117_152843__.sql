DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES departments(id),
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    manager_id INT REFERENCES employees(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    lead_id INT REFERENCES employees(id),
    priority_level INT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(id),
    status VARCHAR(50),
    estimated_hours INT,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contractual_value NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE departments ADD COLUMN parent_department_id INT REFERENCES departments(id);
ALTER TABLE employees ADD COLUMN profile_bio TEXT;
ALTER TABLE projects ADD COLUMN budget_utilization_ratio NUMERIC(5, 4);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT REFERENCES tasks(id);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN manager_id INT REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE projects ADD COLUMN security_clearance_level INT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(4, 2);
ALTER TABLE tasks ADD COLUMN effort_variance NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE tasks ADD COLUMN technical_debt_index INT;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN innovation_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN phase_identifier VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN facility_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN remote_office_id INT;
ALTER TABLE projects ADD COLUMN sustainability_goal_id INT;
ALTER TABLE tasks ADD COLUMN regression_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN compliance_officer_id INT REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN clearance_date DATE;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(512);
ALTER TABLE tasks ADD COLUMN automated_test_suite_id INT;
ALTER TABLE task_comments ADD COLUMN edit_history_log TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_eligibility_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN governance_policy_id INT;
ALTER TABLE tasks ADD COLUMN stakeholder_notified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN strategic_importance INT;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_compliance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN sentiment_analysis_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN vacation_entitlement_days INT;
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN intellectual_property_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN background_check_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN last_modified_by INT REFERENCES employees(id);
ALTER TABLE task_comments ADD COLUMN file_attachment_id INT;
ALTER TABLE project_assignments ADD COLUMN contract_renewal_date DATE;
ALTER TABLE employees ADD COLUMN mentorship_focus_area VARCHAR(100);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id INT;
ALTER TABLE tasks ADD COLUMN performance_impact_rating INT;
ALTER TABLE departments ADD COLUMN head_count_quota INT;
ALTER TABLE employees ADD COLUMN previous_employer_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN external_collaboration_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_reason_text TEXT;
ALTER TABLE task_comments ADD COLUMN flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_revocation_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_plan_id INT;
ALTER TABLE projects ADD COLUMN research_and_development_category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN internal_audit_score NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_privacy_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN ticket_category_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN original_content_backup TEXT;
ALTER TABLE project_assignments ADD COLUMN laptop_asset_tag VARCHAR(50);
ALTER TABLE employees ADD COLUMN training_credits_balance INT;
ALTER TABLE projects ADD COLUMN architectural_blueprint_path VARCHAR(512);
ALTER TABLE tasks ADD COLUMN critical_path_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_access_level INT;
ALTER TABLE employees ADD COLUMN emergency_evacuation_route VARCHAR(100);
ALTER TABLE projects ADD COLUMN environmental_impact_rating INT;
ALTER TABLE tasks ADD COLUMN user_acceptance_testing_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN encryption_signature_hash VARCHAR(256);
ALTER TABLE project_assignments ADD COLUMN security_training_completion_date DATE;
ALTER TABLE employees ADD COLUMN dental_plan_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN marketing_campaign_id INT;
ALTER TABLE tasks ADD COLUMN devops_pipeline_id INT;
ALTER TABLE departments ADD COLUMN public_relations_contact_id INT REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN performance_improvement_plan_active BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN geo_fencing_coordinates VARCHAR(512);
ALTER TABLE tasks ADD COLUMN bug_severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN voice_transcription_text TEXT;
ALTER TABLE project_assignments ADD COLUMN payroll_override_amount NUMERIC(12, 2)