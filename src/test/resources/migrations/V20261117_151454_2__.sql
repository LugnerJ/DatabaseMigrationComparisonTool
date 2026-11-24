DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    user_metadata TEXT,
    profile_bio TEXT,
    department VARCHAR(100),
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    location_code VARCHAR(10),
    is_internal BOOLEAN,
    estimated_hours INTEGER,
    client_name VARCHAR(255)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    complexity_score INTEGER,
    effort_estimate INTEGER,
    actual_hours INTEGER,
    progress_percentage INTEGER,
    category VARCHAR(100),
    notes TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500),
    revision_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255),
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER,
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE users ADD COLUMN office_address TEXT;
ALTER TABLE users ADD COLUMN social_security_id VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN secondary_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN contingency_fund NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_template_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN testing_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_window_start TIMESTAMP;
ALTER TABLE tasks ADD COLUMN deployment_window_end TIMESTAMP;
ALTER TABLE tasks ADD COLUMN jira_ticket_reference VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE task_comments ADD COLUMN signature_hash VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN message_format VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set_used TEXT;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN overtime_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level VARCHAR(50)