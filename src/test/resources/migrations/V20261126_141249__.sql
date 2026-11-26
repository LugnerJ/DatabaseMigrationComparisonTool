DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_activities;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS lead_developer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    department VARCHAR(100),
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority INTEGER,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50),
    complexity_score INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_activities (
    activity_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    activity_desc TEXT,
    recorded_by INTEGER REFERENCES users(user_id),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER lead_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_activities TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;
GRANT SELECT ON users TO lead_developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO lead_developer;
GRANT SELECT, INSERT ON task_activities TO lead_developer;
GRANT SELECT, INSERT ON task_comments TO lead_developer;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN skills TEXT;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN employee_code VARCHAR(20);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN technical_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor VARCHAR(200);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN effort_estimate_days NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN actual_effort_days NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN release_version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN verification_link TEXT;
ALTER TABLE task_activities ADD COLUMN activity_category VARCHAR(50);
ALTER TABLE task_activities ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE task_activities ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_activities ADD COLUMN session_id VARCHAR(100);
ALTER TABLE task_activities ADD COLUMN user_agent TEXT;
ALTER TABLE task_activities ADD COLUMN audit_severity INTEGER;
ALTER TABLE task_activities ADD COLUMN related_entity_type VARCHAR(50);
ALTER TABLE task_activities ADD COLUMN related_entity_id INTEGER;
ALTER TABLE task_activities ADD COLUMN change_summary TEXT;
ALTER TABLE task_activities ADD COLUMN previous_value TEXT;
ALTER TABLE task_activities ADD COLUMN new_value TEXT;
ALTER TABLE task_activities ADD COLUMN diff_payload TEXT;
ALTER TABLE task_activities ADD COLUMN process_name VARCHAR(100);
ALTER TABLE task_activities ADD COLUMN application_version VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN is_thread BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN formatting_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN read_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN notify_subscribers BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;