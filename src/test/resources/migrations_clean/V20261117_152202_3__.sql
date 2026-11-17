DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_user;

CREATE ROLE manager_role;
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department VARCHAR(100),
    last_login_date DATE,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_system(user_id),
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    client_name VARCHAR(255),
    contract_number VARCHAR(100),
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_type VARCHAR(50),
    complexity_score INTEGER,
    milestone_name VARCHAR(255),
    dependencies_ids INTEGER[]
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT TRUE,
    reply_to_comment_id INTEGER,
    attachment_ref VARCHAR(255),
    edit_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);

GRANT SELECT, INSERT, UPDATE ON users_system TO staff_user;
GRANT SELECT, INSERT, UPDATE ON projects TO staff_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO staff_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO staff_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO staff_user;

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS social_security_token VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(255);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS emergency_contact_phone VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS hardware_asset_tag VARCHAR(50);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS salary_grade INTEGER;
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS tenure_years INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS regional_hub VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_standard VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS fund_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quarterly_review_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approval_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS secondary_manager_id INTEGER;

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS qa_analyst_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS effort_estimate_days DECIMAL(10,2);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS backlog_priority INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tech_debt_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS linked_ticket_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS root_cause_category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS flag_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS last_modified_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score DECIMAL(5,2);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS version_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_scope VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS mention_list TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS source_tool VARCHAR(50);