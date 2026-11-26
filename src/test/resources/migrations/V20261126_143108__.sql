DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS application_user;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    password_hash VARCHAR(512) NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_auth(user_id),
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    meta_data TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    tags TEXT[],
    review_notes TEXT,
    version_number INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER DEFAULT 1,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_auth TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;

INSERT INTO users_auth (username, email, password_hash) VALUES ('admin', 'admin@example.com', 'placeholder_hash');
INSERT INTO projects (name, description, budget, status) VALUES ('Initial Project', 'Migration Project', 10000.00, 'OPEN');

CREATE INDEX idx_user_email ON users_auth(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS created_by INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_ref_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_trail TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_provider VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS milestone_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automated_test_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS deployment_target VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS rollback_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(512);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS support_contact_id INTEGER;

ALTER TABLE project_members ADD COLUMN IF NOT EXISTS updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS certifications TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS hourly_rate NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS weekly_hours INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS feedback_summary TEXT;

ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS department VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(50);
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS profile_bio TEXT;
ALTER TABLE users_auth ADD COLUMN IF NOT EXISTS birthday DATE;

INSERT INTO users_auth (username, email, password_hash) VALUES ('manager_user', 'mgr@example.com', 'pass');
INSERT INTO users_auth (username, email, password_hash) VALUES ('dev_user', 'dev@example.com', 'pass');

UPDATE projects SET status = 'IN_PROGRESS' WHERE name = 'Initial Project';
UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Cleanup';
UPDATE project_members SET role = 'Lead' WHERE project_id = 1;

VACUUM ANALYZE users_auth;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE project_members;