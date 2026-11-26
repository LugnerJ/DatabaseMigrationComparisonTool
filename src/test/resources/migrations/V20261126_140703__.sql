DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user_prod;
CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user_prod WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    lead_id INTEGER REFERENCES employee_profiles(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    project_code VARCHAR(50) UNIQUE,
    budget_allocated INTEGER,
    objectives TEXT,
    notes TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employee_profiles(id),
    role_in_project VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employee_profiles(id),
    due_date DATE,
    status VARCHAR(50),
    difficulty_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_by INTEGER,
    updated_by INTEGER
);
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employee_profiles TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_members TO employee_role;
GRANT SELECT, UPDATE(status, actual_hours) ON project_tasks TO employee_role;
GRANT manager_role TO app_user_prod;
INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Software development team');
INSERT INTO departments (name, code, description) VALUES ('Human Resources', 'HR', 'People and Culture');
INSERT INTO departments (name, code, description) VALUES ('Sales', 'SLS', 'Revenue generation');
INSERT INTO departments (name, code, description) VALUES ('Marketing', 'MKT', 'Brand and outreach');
INSERT INTO departments (name, code, description) VALUES ('Operations', 'OPS', 'Day to day business');
INSERT INTO employee_profiles (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 'Lead Developer');
INSERT INTO employee_profiles (first_name, last_name, email, department_id, hire_date, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-15', 'QA Engineer');
INSERT INTO projects (name, status, priority, project_code) VALUES ('Website Redesign', 'IN_PROGRESS', 1, 'PRJ-001');
INSERT INTO project_members (project_id, employee_id, role_in_project, is_lead) VALUES (1, 1, 'Project Manager', TRUE);
INSERT INTO project_members (project_id, employee_id, role_in_project, is_lead) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'UI Design', 'DONE', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'API Integration', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Testing', 'BACKLOG', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Documentation', 'BACKLOG', 1);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Deployment Prep', 'BACKLOG', 1);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Security Audit', 'BACKLOG', 2);
INSERT INTO project_tasks (project_id, title, status, assigned_to) VALUES (1, 'Performance Tuning', 'BACKLOG', 1);
ALTER TABLE departments ADD COLUMN internal_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE employee_profiles ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN sprint_length_weeks INTEGER;
ALTER TABLE project_tasks ADD COLUMN component_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN storage_capacity_gb INTEGER;
ALTER TABLE employee_profiles ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN remote_work_agreement_date DATE;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN visibility_setting VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE employee_profiles ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours_end TIME;
ALTER TABLE employee_profiles ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_level_id INTEGER;
ALTER TABLE departments ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN language_proficiency_level INTEGER;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE departments ADD COLUMN access_code_required BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE employee_profiles ADD COLUMN preferred_work_days VARCHAR(50);
ALTER TABLE projects ADD COLUMN customer_support_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE departments ADD COLUMN management_level_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN education_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN integration_key VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN certification_id INTEGER;
ALTER TABLE projects ADD COLUMN reporting_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_metadata_json VARCHAR(1000);
ALTER TABLE departments ADD COLUMN is_public BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN previous_salary_adjustment_date DATE;
ALTER TABLE projects ADD COLUMN auto_close_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE departments ADD COLUMN owner_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN lifecycle_stage_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE departments ADD COLUMN fallback_contact_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN training_status_id INTEGER;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN escalation_path_id INTEGER;
ALTER TABLE departments ADD COLUMN priority_rank INTEGER;
ALTER TABLE employee_profiles ADD COLUMN employee_type_id INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN template_id INTEGER;
ALTER TABLE departments ADD COLUMN web_url VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN work_anniversary_date DATE;
ALTER TABLE projects ADD COLUMN dependency_graph_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automation_script_id INTEGER;
ALTER TABLE departments ADD COLUMN is_archived BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN portal_access_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN environment_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN bonus_tier_id INTEGER;
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_details TEXT;
ALTER TABLE departments ADD COLUMN geo_region_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN active_directory_guid VARCHAR(50);
ALTER TABLE projects ADD COLUMN feature_flag_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_backlog_index INTEGER;
ALTER TABLE departments ADD COLUMN service_sla_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN tax_residency_id INTEGER;
ALTER TABLE projects ADD COLUMN business_unit_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_org_unit_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN access_level_id INTEGER;
ALTER TABLE projects ADD COLUMN governance_model_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_id INTEGER;
ALTER TABLE departments ADD COLUMN sync_with_external_system BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN employee_status_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER;
ALTER TABLE departments ADD COLUMN branding_template_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN salary_review_cycle_id INTEGER;
ALTER TABLE projects ADD COLUMN security_assessment_date DATE;
ALTER TABLE project_tasks ADD COLUMN urgency_level INTEGER;
ALTER TABLE departments ADD COLUMN report_distribution_list VARCHAR(500);
ALTER TABLE employee_profiles ADD COLUMN performance_review_last_date DATE;
ALTER TABLE projects ADD COLUMN deployment_frequency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE departments ADD COLUMN language_code VARCHAR(5);
ALTER TABLE employee_profiles ADD COLUMN leave_balance_days INTEGER;
ALTER TABLE projects ADD COLUMN budget_currency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_commitment_id INTEGER;
ALTER TABLE departments ADD COLUMN automated_email_footer TEXT;
ALTER TABLE employee_profiles ADD COLUMN health_insurance_plan_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_goal_alignment_score INTEGER