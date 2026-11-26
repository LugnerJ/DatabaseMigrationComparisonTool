DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_worker;
DROP USER IF EXISTS reporter_service;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget_allocated NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    assignment_notes TEXT
);

CREATE USER application_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users TO application_worker;
GRANT SELECT, INSERT, UPDATE ON projects TO application_worker;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_worker;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_worker;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_worker;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_worker;

GRANT SELECT ON system_users TO reporter_service;
GRANT SELECT ON projects TO reporter_service;
GRANT SELECT ON project_tasks TO reporter_service;
GRANT SELECT ON task_comments TO reporter_service;

ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE system_users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN technical_stack VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_per_week NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN vacation_days_taken INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN certificate_list VARCHAR(500);
ALTER TABLE project_members ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN allocation_date DATE;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN manager_feedback TEXT;
ALTER TABLE project_assignments ADD COLUMN legacy_system_id VARCHAR(50);

INSERT INTO system_users (username, email) VALUES ('admin_root', 'admin@enterprise.local');
INSERT INTO projects (project_name, budget_allocated) VALUES ('Migration_Alpha', 50000.00);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Initialize Database Schemas');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration setup complete');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');