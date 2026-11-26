DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name TEXT,
    last_name TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO reporting_user;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@example.com', 'System', 'Admin');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev1', 'dev1@example.com', 'Dev', 'One');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev2', 'dev2@example.com', 'Dev', 'Two');

INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Project Alpha', 'Main Alpha Development', 1, 50000.00, 'active');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Project Beta', 'Experimental Beta', 1, 25000.00, 'planned');

INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'Setup DB', 'Initialize schema', 1, 2);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'API Auth', 'Implement JWT', 2, 3);
INSERT INTO tasks (project_id, title, description, priority, assigned_to) VALUES (2, 'Research', 'Market analysis', 3, 2);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Developer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN theme_preference TEXT;
ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE projects ADD COLUMN metadata_json TEXT;
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE tasks ADD COLUMN labels TEXT[];
ALTER TABLE tasks ADD COLUMN blocked_by INTEGER;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name TEXT,
    operation_type TEXT,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name TEXT,
    record_id INTEGER
);

ALTER TABLE audit_logs ADD COLUMN change_summary TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN affected_column TEXT;
ALTER TABLE audit_logs ADD COLUMN old_value TEXT;
ALTER TABLE audit_logs ADD COLUMN new_value TEXT;

CREATE TABLE settings (
    config_key TEXT PRIMARY KEY,
    config_value TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE settings ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE settings ADD COLUMN description TEXT;
ALTER TABLE settings ADD COLUMN group_name TEXT;
ALTER TABLE settings ADD COLUMN environment TEXT;
ALTER TABLE settings ADD COLUMN validator_expression TEXT;

CREATE TABLE notifications (
    notification_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    message TEXT,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE notifications ADD COLUMN priority_level INTEGER;
ALTER TABLE notifications ADD COLUMN category TEXT;
ALTER TABLE notifications ADD COLUMN delivery_status TEXT;
ALTER TABLE notifications ADD COLUMN retry_count INTEGER;
ALTER TABLE notifications ADD COLUMN context_id INTEGER;

CREATE TABLE inventory (
    item_id SERIAL PRIMARY KEY,
    item_name TEXT,
    quantity INTEGER,
    last_updated TIMESTAMP
);

ALTER TABLE inventory ADD COLUMN warehouse_location TEXT;
ALTER TABLE inventory ADD COLUMN supplier_id INTEGER;
ALTER TABLE inventory ADD COLUMN reorder_level INTEGER;
ALTER TABLE inventory ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory ADD COLUMN notes TEXT;

CREATE TABLE system_events (
    event_id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_payload TEXT,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE system_events ADD COLUMN server_id TEXT;
ALTER TABLE system_events ADD COLUMN process_id INTEGER;
ALTER TABLE system_events ADD COLUMN thread_id INTEGER;
ALTER TABLE system_events ADD COLUMN duration_ms INTEGER;
ALTER TABLE system_events ADD COLUMN success_status BOOLEAN;

CREATE TABLE feedback (
    feedback_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    rating INTEGER,
    comment TEXT,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE feedback ADD COLUMN survey_id INTEGER;
ALTER TABLE feedback ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE feedback ADD COLUMN response_required BOOLEAN;
ALTER TABLE feedback ADD COLUMN attachment_path TEXT;
ALTER TABLE feedback ADD COLUMN internal_review_status TEXT;

CREATE TABLE access_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    token_hash TEXT,
    expires_at TIMESTAMP
);

ALTER TABLE access_tokens ADD COLUMN scope TEXT;
ALTER TABLE access_tokens ADD COLUMN last_used TIMESTAMP;
ALTER TABLE access_tokens ADD COLUMN issuer TEXT;
ALTER TABLE access_tokens ADD COLUMN is_revoked BOOLEAN DEFAULT FALSE;
ALTER TABLE access_tokens ADD COLUMN device_info TEXT;

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    biography TEXT,
    website_url TEXT
);

ALTER TABLE user_profiles ADD COLUMN social_handle TEXT;
ALTER TABLE user_profiles ADD COLUMN public_email TEXT;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE user_profiles ADD COLUMN timezone TEXT;
ALTER TABLE user_profiles ADD COLUMN language_code TEXT;

CREATE TABLE session_data (
    session_id TEXT PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    data_content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE session_data ADD COLUMN last_accessed TIMESTAMP;
ALTER TABLE session_data ADD COLUMN ip_address TEXT;
ALTER TABLE session_data ADD COLUMN browser_agent TEXT;
ALTER TABLE session_data ADD COLUMN is_persistent BOOLEAN;
ALTER TABLE session_data ADD COLUMN region_code TEXT;