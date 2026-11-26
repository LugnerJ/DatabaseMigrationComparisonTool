DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS users_roles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_worker;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_roles (
    role_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(50) NOT NULL,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    internal_code VARCHAR(20) UNIQUE NOT NULL,
    classification_level VARCHAR(20),
    last_audit TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    metadata_id INTEGER UNIQUE NOT NULL REFERENCES project_metadata(metadata_id),
    project_name VARCHAR(100) NOT NULL,
    budget_allocated DECIMAL(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    detail_id INTEGER NOT NULL REFERENCES project_details(detail_id),
    task_description TEXT,
    priority_score INTEGER DEFAULT 0,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON users_roles TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_admin;

GRANT SELECT ON system_users TO app_user_worker;
GRANT SELECT ON project_metadata TO app_user_worker;
GRANT SELECT ON project_details TO app_user_worker;
GRANT SELECT, UPDATE ON project_tasks TO app_user_worker;
GRANT SELECT, INSERT ON project_assignments TO app_user_worker;

INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@internal.corp');
INSERT INTO system_users (username, email) VALUES ('worker_base', 'worker@internal.corp');

INSERT INTO users_roles (user_id, role_name, role_level) 
SELECT user_id, 'administrator', 10 FROM system_users WHERE username = 'admin_root';
INSERT INTO users_roles (user_id, role_name, role_level) 
SELECT user_id, 'worker', 1 FROM system_users WHERE username = 'worker_base';

INSERT INTO project_metadata (internal_code, classification_level) VALUES ('PRJ-001', 'PUBLIC');
INSERT INTO project_metadata (internal_code, classification_level) VALUES ('PRJ-002', 'PRIVATE');

INSERT INTO project_details (metadata_id, project_name, budget_allocated, start_date) 
VALUES ((SELECT metadata_id FROM project_metadata WHERE internal_code = 'PRJ-001'), 'Core Infrastructure', 50000.00, '2023-01-01');
INSERT INTO project_details (metadata_id, project_name, budget_allocated, start_date) 
VALUES ((SELECT metadata_id FROM project_metadata WHERE internal_code = 'PRJ-002'), 'Data Security', 75000.00, '2023-06-01');

INSERT INTO project_tasks (detail_id, task_description, priority_score, estimated_hours) VALUES ((SELECT detail_id FROM project_details WHERE project_name = 'Core Infrastructure'), 'Setup Servers', 5, 20);
INSERT INTO project_tasks (detail_id, task_description, priority_score, estimated_hours) VALUES ((SELECT detail_id FROM project_details WHERE project_name = 'Core Infrastructure'), 'Configure Load Balancers', 8, 15);
INSERT INTO project_tasks (detail_id, task_description, priority_score, estimated_hours) VALUES ((SELECT detail_id FROM project_details WHERE project_name = 'Data Security'), 'Encryption Setup', 10, 40);
INSERT INTO project_tasks (detail_id, task_description, priority_score, estimated_hours) VALUES ((SELECT detail_id FROM project_details WHERE project_name = 'Data Security'), 'Audit Logs', 7, 10);

INSERT INTO project_assignments (task_id, user_id) 
VALUES ((SELECT task_id FROM project_tasks WHERE task_description = 'Setup Servers'), (SELECT user_id FROM system_users WHERE username = 'worker_base'));

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE project_details ADD COLUMN owner_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_details ADD COLUMN region VARCHAR(50);
ALTER TABLE system_users ADD COLUMN department VARCHAR(50);
ALTER TABLE users_roles ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_metadata ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN remarks TEXT;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_details ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_details ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN reviewer_id INTEGER;
ALTER TABLE system_users ADD COLUMN address TEXT;
ALTER TABLE project_metadata ADD COLUMN encrypted_storage BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(10);
ALTER TABLE project_details ADD COLUMN sub_unit_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_metadata ADD COLUMN migration_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_complexity INTEGER;
ALTER TABLE project_details ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE system_users ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_details ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN clock_in_time TIMESTAMP;
ALTER TABLE system_users ADD COLUMN access_key VARCHAR(64);
ALTER TABLE project_metadata ADD COLUMN policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN resource_cost_rate DECIMAL(10,2);
ALTER TABLE system_users ADD COLUMN manager_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN data_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_details ADD COLUMN documentation_url TEXT;
ALTER TABLE project_assignments ADD COLUMN task_note_history TEXT;
ALTER TABLE system_users ADD COLUMN two_factor_secret VARCHAR(32);
ALTER TABLE project_metadata ADD COLUMN compliance_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_details ADD COLUMN risk_assessment_date DATE;
ALTER TABLE project_assignments ADD COLUMN equipment_used TEXT;
ALTER TABLE system_users ADD COLUMN last_password_reset TIMESTAMP;
ALTER TABLE project_metadata ADD COLUMN is_deprecated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN bug_count INTEGER DEFAULT 0;
ALTER TABLE project_details ADD COLUMN project_logo_path TEXT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN temporary_access_until TIMESTAMP;
ALTER TABLE project_metadata ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN next_action_date DATE;
ALTER TABLE project_details ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_factor DECIMAL(5,2);
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_details ADD COLUMN stakeholder_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE system_users ADD COLUMN internal_id_guid VARCHAR(36);
ALTER TABLE project_metadata ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_start_date DATE;
ALTER TABLE project_details ADD COLUMN budget_currency_code VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN overtime_hours DECIMAL(5,2);
ALTER TABLE system_users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE project_metadata ADD COLUMN encryption_algorithm VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN final_deadline DATE;
ALTER TABLE project_details ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN work_location_id INTEGER;
ALTER TABLE system_users ADD COLUMN identity_provider VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN storage_bucket_url TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type_id INTEGER;
ALTER TABLE project_details ADD COLUMN is_confidential BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE system_users ADD COLUMN default_app_settings TEXT;
ALTER TABLE project_metadata ADD COLUMN disaster_recovery_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_details ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN time_off_taken DECIMAL(5,2);
ALTER TABLE system_users ADD COLUMN subscription_level VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN last_snapshot_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE project_details ADD COLUMN impact_area VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE project_metadata ADD COLUMN database_schema_version VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_details ADD COLUMN project_manager_uid INTEGER;
ALTER TABLE project_assignments ADD COLUMN handover_details TEXT;
ALTER TABLE system_users ADD COLUMN email_notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_metadata ADD COLUMN cloud_provider VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN critical_path_index INTEGER;
ALTER TABLE project_details ADD COLUMN lifecycle_stage VARCHAR(30);
ALTER TABLE project_assignments ADD COLUMN skill_set_requirements TEXT;
ALTER TABLE system_users ADD COLUMN login_attempts_counter INTEGER DEFAULT 0