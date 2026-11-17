DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user_app;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_bio TEXT,
    login_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10),
    priority_level INTEGER
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    deadline TIMESTAMP,
    estimated_duration INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER,
    feedback_notes TEXT
);
CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE project_members_membership_id_seq TO service_user_app;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO service_user_app;
INSERT INTO users (username, email, profile_bio) VALUES ('admin_root', 'root@company.local', 'System Root Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Project Alpha', 'Database architectural migration', 50000.00, 'in_progress');
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (1, 1, 'Manager', 40);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_duration) VALUES (1, 1, 'Schema Creation', 120);
INSERT INTO users (username, email, profile_bio) VALUES ('dev_user', 'dev@company.local', 'Lead Developer');
INSERT INTO projects (name, description, budget, status) VALUES ('Security Audit', 'Reviewing system access', 12000.00, 'pending');
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (2, 2, 'Engineer', 20);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_duration) VALUES (2, 2, 'Permission Review', 80);
INSERT INTO users (username, email, profile_bio) VALUES ('qa_tester', 'qa@company.local', 'QA Engineer');
INSERT INTO projects (name, description, budget, status) VALUES ('Interface Refresh', 'Frontend UI overhaul', 25000.00, 'planning');
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (3, 3, 'Tester', 30);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_duration) VALUES (3, 3, 'Manual Test Suite', 60);
INSERT INTO users (username, email, profile_bio) VALUES ('manager_hr', 'hr@company.local', 'Human Resources Manager');
INSERT INTO projects (name, description, budget, status) VALUES ('Employee Onboarding', 'Streamlining process', 15000.00, 'active');
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (4, 4, 'Manager', 10);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_duration) VALUES (4, 4, 'Workflow Draft', 40);
INSERT INTO users (username, email, profile_bio) VALUES ('intern_user', 'intern@company.local', 'Junior Developer');
INSERT INTO projects (name, description, budget, status) VALUES ('Documentation', 'Updating technical manuals', 5000.00, 'active');
INSERT INTO project_members (project_id, user_id, role, hours_allocated) VALUES (5, 5, 'Assistant', 100);
INSERT INTO project_tasks (project_id, assigned_user_id, title, estimated_duration) VALUES (5, 5, 'Write README', 20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_audit TIMESTAMP;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_members ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN certification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_members ADD COLUMN vacation_balance INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_name VARCHAR(50);
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_members ADD COLUMN contract_expiry DATE;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);