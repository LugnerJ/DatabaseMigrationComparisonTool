DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'open',
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.com');
INSERT INTO users (username, email) VALUES ('manager', 'manager@system.com');
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Alpha', 50000.00, 1);
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Beta', 75000.00, 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (1, 'Requirement Analysis', 5, 'in-progress');
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (1, 'Database Design', 4, 'open');
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (2, 'Frontend Mockups', 3, 'open');
INSERT INTO project_tasks (project_id, task_description, priority, status) VALUES (2, 'API Integration', 5, 'open');
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE project_members ADD COLUMN access_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
INSERT INTO users (username, email, department) VALUES ('user_3', 'u3@corp.com', 'Dev');
INSERT INTO users (username, email, department) VALUES ('user_4', 'u4@corp.com', 'QA');
INSERT INTO projects (project_name, budget, manager_id, category) VALUES ('Gamma', 120000.00, 1, 'Cloud');
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (3, 'Architecture Review', 5, 'new', 40);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (3, 'Infrastructure Setup', 4, 'new', 20);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO service_app;
UPDATE project_tasks SET priority = 10 WHERE priority > 5;
UPDATE projects SET is_archived = TRUE WHERE budget < 10000;
UPDATE users SET is_active = FALSE WHERE email LIKE '%inactive%';
INSERT INTO users (username, email, department) VALUES ('ghost', 'ghost@system.com', 'N/A');
INSERT INTO projects (project_name, budget, manager_id) VALUES ('Void', 0.00, 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (4, 'Cleanup', 1);
DELETE FROM project_tasks WHERE task_description = 'Cleanup';
DELETE FROM projects WHERE project_name = 'Void';
DELETE FROM users WHERE username = 'ghost';
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN project_role_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN currency SET DEFAULT 'USD';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'backlog';
ALTER TABLE project_members ADD COLUMN assignment_date DATE;
ALTER TABLE users ADD COLUMN authentication_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE users ADD COLUMN work_hours_start TIME;
ALTER TABLE users ADD COLUMN work_hours_end TIME;
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_members ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE users ADD COLUMN primary_skillset VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_members ADD COLUMN reporting_manager VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE users ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN legal_clearance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN deployment_window_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN deployment_window_end TIMESTAMP;
ALTER TABLE users ADD COLUMN internal_ip_range VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_color_hex VARCHAR(7);
ALTER TABLE project_tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_log_ref INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN governance_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN issue_reference_id VARCHAR(50)