DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences VARCHAR(500)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
INSERT INTO users (username, email, preferences) VALUES ('admin_user', 'admin@corp.local', 'theme:dark');
INSERT INTO projects (name, description, budget, owner_id) VALUES ('Core Migration', 'Infrastructure setup', 50000.00, 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'lead');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initialize Database', 10);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Configure Networking', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Audit', 9);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backups', 8);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Tuning', 7);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Monitoring', 6);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment Script', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Training', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Logging System', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Clean Up', 1);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'todo';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN language_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_members ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(100);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_members ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE users ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN emergency_info TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE users ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN checklist_data TEXT;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE users ADD COLUMN exit_date DATE;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE project_members ADD COLUMN contract_end_date DATE;
ALTER TABLE users ADD COLUMN salary_grade VARCHAR(20);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE users ADD COLUMN salary_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN source_branch VARCHAR(100);
ALTER TABLE project_members ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN account_expiry_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating VARCHAR(10);
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN error_threshold INTEGER;
ALTER TABLE project_members ADD COLUMN special_notes TEXT;
ALTER TABLE users ADD COLUMN profile_complete BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN target_release VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50)