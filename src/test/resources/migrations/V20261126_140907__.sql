DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS application_service;
DROP USER IF EXISTS report_viewer;
CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    preferred_language TEXT DEFAULT 'en'
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES user_accounts(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    birth_date DATE,
    department TEXT,
    office_location TEXT,
    phone_number TEXT,
    avatar_url TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES user_accounts(user_id),
    priority_level INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    project_code TEXT UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES user_accounts(user_id),
    status TEXT DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    tags TEXT[],
    complexity_score INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE,
    allocation_percentage INTEGER DEFAULT 100
);
GRANT SELECT, INSERT, UPDATE, DELETE ON user_accounts TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_service;
GRANT SELECT ON user_accounts TO report_viewer;
GRANT SELECT ON users_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO user_accounts (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (project_name, project_code, budget) VALUES ('Migration Alpha', 'MIG-001', 50000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('Data Sync Beta', 'DSB-002', 25000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('Cloud Infrastructure', 'INF-003', 100000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('Security Audit', 'SEC-004', 75000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('User Portal', 'UP-005', 45000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('Mobile App Refactor', 'MAR-006', 60000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('Database Optimization', 'DBO-007', 30000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('Network Upgrade', 'NET-008', 80000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('DevOps Automation', 'DOA-009', 55000.00);
INSERT INTO projects (project_name, project_code, budget) VALUES ('Legacy Cleanup', 'LEG-010', 20000.00);
ALTER TABLE user_accounts ADD COLUMN bio_summary TEXT;
ALTER TABLE user_accounts ADD COLUMN theme_preference TEXT;
ALTER TABLE user_accounts ADD COLUMN timezone TEXT;
ALTER TABLE user_accounts ADD COLUMN notification_enabled BOOLEAN;
ALTER TABLE user_accounts ADD COLUMN login_attempts INTEGER;
ALTER TABLE user_accounts ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE user_accounts ADD COLUMN security_question TEXT;
ALTER TABLE user_accounts ADD COLUMN backup_email TEXT;
ALTER TABLE user_accounts ADD COLUMN account_type TEXT;
ALTER TABLE user_accounts ADD COLUMN internal_role TEXT;
ALTER TABLE projects ADD COLUMN project_manager_notes TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE projects ADD COLUMN resource_requirements TEXT;
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN external_links TEXT;
ALTER TABLE projects ADD COLUMN project_phase TEXT;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_details TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_name TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_start_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN actual_end_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_data TEXT;
ALTER TABLE task_comments ADD COLUMN attachments_present BOOLEAN;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reference_link TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER;
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5,2);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_comments ADD COLUMN urgency_label TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_set_utilized TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN contract_id TEXT;
ALTER TABLE project_assignments ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_expiry_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN training_requirements TEXT;
ALTER TABLE project_assignments ADD COLUMN work_shift TEXT;
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;