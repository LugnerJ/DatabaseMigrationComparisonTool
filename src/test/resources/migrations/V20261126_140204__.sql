DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INTEGER REFERENCES users_auth(user_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_id INTEGER UNIQUE REFERENCES projects(project_id),
    department_code VARCHAR(10),
    compliance_level VARCHAR(50),
    is_audited BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    assigned_user_id INTEGER REFERENCES users_auth(user_id),
    status VARCHAR(20) DEFAULT 'todo',
    deadline TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER DEFAULT 0,
    tags TEXT[]
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_auth(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_name VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO users_auth (username, email_address) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (project_name, owner_id, start_date) VALUES ('Core Migration', 1, '2023-01-01');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Setup DB');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN storage_path TEXT;
ALTER TABLE projects ADD COLUMN migration_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_id INTEGER;
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN modified_by VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cluster_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours REAL;
ALTER TABLE project_tasks ADD COLUMN actual_hours REAL;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_hash VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN external_ref VARCHAR(100);

ALTER TABLE users_auth ADD COLUMN full_name VARCHAR(150);
ALTER TABLE users_auth ADD COLUMN department_id INTEGER;
ALTER TABLE users_auth ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users_auth ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users_auth ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN bio TEXT;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sensitivity_mark VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN read_by_ids INTEGER[];
ALTER TABLE task_comments ADD COLUMN mention_list TEXT[];
ALTER TABLE task_comments ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN client_agent TEXT;

ALTER TABLE project_metadata ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN retention_policy VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN server_cluster VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN backup_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_metadata ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN schema_version VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN source_repository VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN auto_scale_config TEXT;
ALTER TABLE project_metadata ADD COLUMN monitoring_tags TEXT[];

ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN allocation_pct REAL DEFAULT 100.0;
ALTER TABLE project_assignments ADD COLUMN report_to_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN last_reviewed_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN currency VARCHAR(3);
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN department_assignment_id INTEGER;

ALTER TABLE projects ADD COLUMN dummy_col_1 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_2 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_3 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_4 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_5 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_6 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_7 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_8 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_9 INTEGER;
ALTER TABLE projects ADD COLUMN dummy_col_10 INTEGER