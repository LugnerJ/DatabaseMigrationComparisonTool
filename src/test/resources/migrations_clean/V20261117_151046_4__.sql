DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category VARCHAR(50),
    tags TEXT[],
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (project_name, description, budget, start_date, owner_id) VALUES ('Alpha Project', 'Core architecture', 50000.00, '2023-01-01', 1);
INSERT INTO project_metadata (project_id, category, tags, priority) VALUES (1, 'IT', ARRAY['backend', 'cloud'], 5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup DB', 'completed', 10);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_metadata TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE users TO team_lead;
GRANT SELECT ON TABLE projects TO team_lead;
GRANT SELECT ON TABLE project_tasks TO team_lead;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_metadata ADD COLUMN internal_notes TEXT;
ALTER TABLE project_metadata ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN joined_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER DEFAULT 1;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_metadata ALTER COLUMN category SET DEFAULT 'General';
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'Contributor';
ALTER TABLE projects ADD COLUMN last_modified_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN review_cycle_days INTEGER DEFAULT 30;
ALTER TABLE project_metadata ADD COLUMN auditor_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN governance_policy TEXT;
ALTER TABLE project_metadata ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN export_permitted BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN proxy_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN location_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN facility_id INTEGER;
ALTER TABLE project_metadata ADD COLUMN retention_policy_years INTEGER DEFAULT 5;
ALTER TABLE project_metadata ADD COLUMN archive_location VARCHAR(255);
ALTER TABLE project_members ADD COLUMN workspace_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_key_hash VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automated_deployment BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE users ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN backup_frequency_hours INTEGER DEFAULT 24;
ALTER TABLE project_metadata ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN jira_ticket_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(100);
ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN roadmap_url VARCHAR(500);
ALTER TABLE project_metadata ADD COLUMN regulatory_body VARCHAR(200);
ALTER TABLE project_metadata ADD COLUMN license_type VARCHAR(100);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_user_id INTEGER;
COMMIT;