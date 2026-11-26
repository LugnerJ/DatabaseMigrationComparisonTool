DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data VARCHAR(1000),
    department VARCHAR(100),
    employee_level INTEGER,
    access_code VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    notes VARCHAR(2000),
    manager_name VARCHAR(255),
    region_code VARCHAR(10),
    is_public BOOLEAN
);
CREATE TABLE task_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_name VARCHAR(255) NOT NULL,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(20),
    description VARCHAR(4000),
    complexity_score INTEGER,
    dependency_task_id INTEGER
);
CREATE TABLE user_sessions (
    session_id VARCHAR(100) PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    created_at TIMESTAMP,
    expires_at TIMESTAMP,
    is_persistent BOOLEAN,
    session_token VARCHAR(500),
    auth_provider VARCHAR(50),
    client_version VARCHAR(20)
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    user_id INTEGER,
    table_affected VARCHAR(100),
    record_id INTEGER,
    action_performed VARCHAR(20),
    timestamp TIMESTAMP,
    query_fragment VARCHAR(1000),
    severity_level INTEGER,
    error_message VARCHAR(1000),
    session_id VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO application_user;
GRANT SELECT, INSERT ON audit_logs TO application_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_resource_id VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN assigned_at TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN review_status VARCHAR(50);
ALTER TABLE task_assignments ADD COLUMN feedback_notes VARCHAR(1000);
ALTER TABLE task_assignments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE user_sessions ADD COLUMN device_name VARCHAR(255);
ALTER TABLE user_sessions ADD COLUMN os_version VARCHAR(100);
ALTER TABLE user_sessions ADD COLUMN location_latitude NUMERIC(10, 8);
ALTER TABLE user_sessions ADD COLUMN location_longitude NUMERIC(11, 8);
ALTER TABLE user_sessions ADD COLUMN is_mfa_verified BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN transaction_id BIGINT;
ALTER TABLE audit_logs ADD COLUMN remote_host VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN span_id VARCHAR(100)