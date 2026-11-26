DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS auditor_svc;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login_attempt TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description_text TEXT,
    budget_amount NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES users_system(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    priority_level INTEGER,
    assigned_to_user_id INTEGER REFERENCES users_system(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_code VARCHAR(20),
    allocation_percentage NUMERIC(5, 2),
    resource_notes TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_system TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_svc;

GRANT SELECT ON TABLE users_system TO auditor_svc;
GRANT SELECT ON TABLE projects TO auditor_svc;
GRANT SELECT ON TABLE project_members TO auditor_svc;
GRANT SELECT ON TABLE project_tasks TO auditor_svc;
GRANT SELECT ON TABLE task_comments TO auditor_svc;
GRANT SELECT ON TABLE project_assignments TO auditor_svc;

INSERT INTO users_system (username, email_address) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (project_id, project_name, budget_amount) VALUES (1, 'Alpha Infrastructure', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Initialize Database', 1);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE projects ADD COLUMN internal_reference_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE projects ADD COLUMN encrypted_configuration_key VARCHAR(255);
ALTER TABLE projects ADD COLUMN feature_flags_json TEXT;
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE projects ADD COLUMN compliance_tag VARCHAR(100);

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_system ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN profile_summary TEXT;
ALTER TABLE users_system ADD COLUMN department_id INTEGER;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_system ADD COLUMN security_level INTEGER;
ALTER TABLE users_system ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users_system ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE users_system ADD COLUMN bio_data TEXT;

ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN signature_hash VARCHAR(256);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN context_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN source_ip_address VARCHAR(45);

ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN target_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_assessment_level VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_category VARCHAR(50);

ALTER TABLE project_members ADD COLUMN authorization_scope VARCHAR(255);
ALTER TABLE project_members ADD COLUMN expiration_date TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE project_members ADD COLUMN manager_approval_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN temporary_access_key VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN system_access_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hardware_provision_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN software_access_list TEXT;
ALTER TABLE project_members ADD COLUMN training_completion_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN audit_log_id VARCHAR(100)