DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    department VARCHAR(100),
    employee_id INTEGER,
    office_location VARCHAR(100),
    manager_id INTEGER,
    hired_date DATE,
    termination_date DATE,
    salary_grade INTEGER,
    access_level INTEGER DEFAULT 1,
    preferences_theme VARCHAR(50),
    notification_enabled BOOLEAN DEFAULT TRUE,
    failed_login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority VARCHAR(20),
    owner_id INTEGER REFERENCES users(user_id),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    tags VARCHAR(255),
    metadata_info TEXT,
    created_by INTEGER,
    updated_at TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    phase VARCHAR(50),
    archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    created_by INTEGER REFERENCES users(user_id),
    priority VARCHAR(20),
    complexity_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    story_points INTEGER,
    category VARCHAR(100),
    version_label VARCHAR(50),
    dependencies_ids INTEGER[],
    external_reference VARCHAR(255),
    is_recurring BOOLEAN DEFAULT FALSE,
    recurrence_rule TEXT,
    last_modified_by INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500),
    sentiment_score NUMERIC(5, 2),
    is_pinned BOOLEAN DEFAULT FALSE,
    reply_to_comment_id INTEGER,
    edit_count INTEGER DEFAULT 0,
    language_code VARCHAR(10),
    is_deleted BOOLEAN DEFAULT FALSE,
    reaction_emoji VARCHAR(10),
    ip_address VARCHAR(45),
    user_agent TEXT,
    client_version VARCHAR(50),
    sync_status VARCHAR(20),
    is_flagged BOOLEAN DEFAULT FALSE,
    moderator_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(12, 2),
    contract_type VARCHAR(50),
    currency VARCHAR(10),
    approval_status VARCHAR(50),
    assigned_at TIMESTAMP,
    requested_by INTEGER,
    is_subcontractor BOOLEAN DEFAULT FALSE,
    project_specific_id VARCHAR(100),
    department_cost_center VARCHAR(100),
    working_hours_weekly INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
ALTER TABLE users ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN security_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN external_id VARCHAR(100);
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@sys.local', 'admin');
INSERT INTO projects (project_name, status) VALUES ('Migration Project', 'Active');
INSERT INTO tasks (title, status) VALUES ('Initial Migration', 'Open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration script initialized');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');