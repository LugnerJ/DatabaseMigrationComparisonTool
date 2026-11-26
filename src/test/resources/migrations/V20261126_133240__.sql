DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    role_level INTEGER DEFAULT 1,
    preferences TEXT
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    address TEXT,
    phone_number VARCHAR(20),
    bio TEXT,
    avatar_url VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    department VARCHAR(100),
    priority_score INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    task_status VARCHAR(50),
    complexity_index INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    assigned_since TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@sys.local', 10);
INSERT INTO users (username, email, role_level) VALUES ('staff_member', 'staff@sys.local', 5);

INSERT INTO projects (project_name, status, priority_score) VALUES ('Project Alpha', 'IN_PROGRESS', 9);
INSERT INTO projects (project_name, status, priority_score) VALUES ('Project Beta', 'PLANNING', 5);

INSERT INTO project_tasks (task_name, project_id, task_status, complexity_index) VALUES ('Setup database', 1, 'DONE', 3);
INSERT INTO project_tasks (task_name, project_id, task_status, complexity_index) VALUES ('Write migration', 1, 'IN_PROGRESS', 8);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Migration is 50 percent complete.');

INSERT INTO project_assignments (project_id, user_id, assignment_role, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocation_percentage) VALUES (2, 2, 'Developer', 50);

ALTER TABLE users ADD COLUMN phone_work VARCHAR(30);
ALTER TABLE users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_rating INTEGER;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_mask INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN dependencies INTEGER[];
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN vacation_overlap BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN signature_hash VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN kpi_target INTEGER;
ALTER TABLE users ADD COLUMN api_token_hash VARCHAR(128);
ALTER TABLE user_profiles ADD COLUMN skills TEXT[];
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN reply_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN performance_review_date DATE;
ALTER TABLE users ADD COLUMN login_ip_history TEXT;
ALTER TABLE user_profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN regression_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN exit_interview_notes TEXT;
ALTER TABLE users ADD COLUMN lockout_time TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(32);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE users ADD COLUMN password_change_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN health_info_secure TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_log_ref VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_mask INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);