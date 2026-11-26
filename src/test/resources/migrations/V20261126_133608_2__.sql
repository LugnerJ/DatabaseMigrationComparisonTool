DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority SMALLINT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'pending',
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (name, budget, owner_id) VALUES ('Alpha', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 1);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level SMALLINT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN state VARCHAR(50);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating SMALLINT;
ALTER TABLE users ADD COLUMN identity_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_policy VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE users ADD COLUMN terms_accepted BOOLEAN;
ALTER TABLE users ADD COLUMN terms_accepted_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_method VARCHAR(100);
ALTER TABLE project_members ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN language_code VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN storage_bucket_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN decommission_date DATE;
ALTER TABLE project_tasks ADD COLUMN automated_test_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_members ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER;
ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(255);
ALTER TABLE project_members ADD COLUMN availability_start_time TIME;
ALTER TABLE project_members ADD COLUMN availability_end_time TIME;
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE users ADD COLUMN notification_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN feedback_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_members ADD COLUMN remote_work_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN confluence_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_members ADD COLUMN timezone_offset INTEGER;
ALTER TABLE users ADD COLUMN linked_in_profile VARCHAR(500);
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN support_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN flag_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN flag_reason TEXT;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN home_office_location VARCHAR(255);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE projects ADD COLUMN kpi_threshold NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contract_expiry_date DATE;
ALTER TABLE users ADD COLUMN certification_list TEXT;
ALTER TABLE users ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE projects ADD COLUMN financial_model VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);