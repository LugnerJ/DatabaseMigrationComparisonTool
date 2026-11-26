DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login_date DATE,
    department_code VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES system_users(user_id),
    priority_rank INTEGER DEFAULT 0,
    project_status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    access_role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_title VARCHAR(500) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    task_description TEXT,
    created_by INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    workload_weight INTEGER DEFAULT 1
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO system_users (username, email, role_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO system_users (username, email, role_level) VALUES ('dev_user', 'dev@example.com', 5);

INSERT INTO projects (project_name, start_date, budget, project_status) VALUES ('Alpha Infrastructure', '2023-01-01', 50000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, start_date, budget, project_status) VALUES ('Beta Integration', '2023-06-15', 75000.00, 'PLANNING');

INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'Database Schema Design', 20);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (1, 'User Authentication Logic', 40);
INSERT INTO project_tasks (project_id, task_title, estimated_hours) VALUES (2, 'API Endpoint Creation', 30);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Design approved.');

INSERT INTO project_assignments (task_id, user_id, workload_weight) VALUES (1, 2, 5);
INSERT INTO project_assignments (task_id, user_id, workload_weight) VALUES (2, 2, 8);

ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN status_update VARCHAR(100);
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_requirement_id INTEGER;
ALTER TABLE system_users ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN governance_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN compliance_check_passed BOOLEAN;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN last_updated_by INTEGER;
ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_coverage NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN probation_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN overtime_hours NUMERIC(5,2);
ALTER TABLE system_users ADD COLUMN linkedin_url VARCHAR(1000);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN cost_allocation_percentage NUMERIC(5,2);
ALTER TABLE system_users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE system_users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN marketing_campaign_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN architecture_diagram_url VARCHAR(1000);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2);
ALTER TABLE system_users ADD COLUMN work_anniversary DATE;
ALTER TABLE projects ADD COLUMN regulatory_body_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN performance_metric_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE system_users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(4,2);
ALTER TABLE project_tasks ADD COLUMN storage_bucket_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN sub_project_code VARCHAR(50);
ALTER TABLE system_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_provider_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN pin_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_pipeline_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN allocation_priority INTEGER;
ALTER TABLE system_users ADD COLUMN internal_messenger_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN carbon_footprint_units NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN audit_log_reference VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN urgency_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN capacity_plan_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN dietary_restriction VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN key_access_card_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN daily_standup_status VARCHAR(50);
ALTER TABLE system_users ADD COLUMN tax_id_encrypted VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_bill_rate NUMERIC(10,2);
ALTER TABLE system_users ADD COLUMN login_attempts_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN stakeholder_contact_list TEXT;
ALTER TABLE project_tasks ADD COLUMN qos_class VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hardware_assignment_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN two_factor_secret VARCHAR(255);
ALTER TABLE projects ADD COLUMN executive_summary_text TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count_limit INTEGER;
ALTER TABLE task_comments ADD COLUMN signature_block TEXT;
ALTER TABLE project_assignments ADD COLUMN project_phase_code VARCHAR(50);
ALTER TABLE system_users ADD COLUMN last_password_change_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN error_threshold_value NUMERIC(10,4);
ALTER TABLE project_members ADD COLUMN mentor_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN primary_responsibility_desc TEXT;
ALTER TABLE system_users ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_visibility_flag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN caching_strategy_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN certificate_expiry_date DATE;
ALTER TABLE projects ADD COLUMN legal_hold_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN network_zone_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_verified_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE