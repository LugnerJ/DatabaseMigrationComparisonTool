DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    manager_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(200)
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hired_date DATE,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    account_status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER DEFAULT 1,
    status_code VARCHAR(10),
    tags TEXT[],
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    participation_percentage INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(500),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity_level VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
INSERT INTO departments (name, budget, description, manager_name) VALUES ('Engineering', 500000.00, 'Core Development Team', 'Alice Smith');
INSERT INTO departments (name, budget, description, manager_name) VALUES ('Sales', 200000.00, 'Client Acquisition Team', 'Bob Jones');
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('asmith', 'asmith@example.com', 'Alice', 'Smith', 1);
INSERT INTO projects (title, department_id, status_code, priority_level) VALUES ('Database Migration', 1, 'IN_PROG', 5);
INSERT INTO project_members (project_id, user_id, role_name, is_lead) VALUES (1, 1, 'Lead Developer', TRUE);
INSERT INTO project_tasks (project_id, task_title, assigned_to, severity_level, estimated_hours) VALUES (1, 'Schema Creation', 1, 'High', 10);
INSERT INTO project_tasks (project_id, task_title, assigned_to, severity_level, estimated_hours) VALUES (1, 'User Setup', 2, 'Medium', 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to, severity_level, estimated_hours) VALUES (1, 'Permission Granting', 2, 'High', 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to, severity_level, estimated_hours) VALUES (1, 'Data Validation', 1, 'Low', 8);
INSERT INTO project_tasks (project_id, task_title, assigned_to, severity_level, estimated_hours) VALUES (1, 'Backup Preparation', 1, 'Critical', 12);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN availability_start_date DATE;
ALTER TABLE project_members ADD COLUMN availability_end_date DATE;
ALTER TABLE departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(5);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_flagged_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_department_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN methodology_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN modified_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_json TEXT;
ALTER TABLE project_members ADD COLUMN external_contractor_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE users ADD COLUMN salary_band_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_date_list TIMESTAMP[];
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN executive_sponsor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN performance_metrics_id INTEGER;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN final_deadline_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_recurrent_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN approved_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN custom_meta_data TEXT;
ALTER TABLE project_tasks ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_visibility_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archival_status_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN billing_rate_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN incident_reference_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN diagnostic_log_data TEXT;
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN retry_policy_config TEXT;
ALTER TABLE project_tasks ADD COLUMN health_check_passed BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_pipeline_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_automated_task BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN automation_script_ref TEXT;
ALTER TABLE project_tasks ADD COLUMN last_execution_time TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN next_scheduled_run TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN error_threshold_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN alert_threshold_met BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN escalation_contact_list TEXT;
ALTER TABLE project_tasks ADD COLUMN maintenance_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN geo_fencing_coordinates TEXT;
ALTER TABLE project_tasks ADD COLUMN hardware_requirement_spec TEXT;
ALTER TABLE project_tasks ADD COLUMN software_dependency_list TEXT;
ALTER TABLE project_tasks ADD COLUMN licensing_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN service_level_agreement_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN downtime_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN change_request_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN project_manager_approval_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN compliance_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN regulatory_body_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN replacement_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN migration_status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN source_node_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN destination_node_id VARCHAR(50)