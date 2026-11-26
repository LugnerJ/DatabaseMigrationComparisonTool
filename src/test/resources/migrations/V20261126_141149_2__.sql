DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO projects (project_name, budget, status, manager_id) VALUES ('Alpha', 50000.00, 'active', 1);
INSERT INTO projects (project_name, budget, status, manager_id) VALUES ('Beta', 75000.00, 'planning', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Support');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 1, 2, 10);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (1, 'Create UI', 2, 3, 20);
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (2, 'Design Docs', 1, 2, 5);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN modified_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE users ADD COLUMN location VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN office_address TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN retention_policy VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_user_id INTEGER;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE users ADD COLUMN security_answer TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN roadmap_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN automated_test_url TEXT;
ALTER TABLE project_tasks ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN employee_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN downtime_scheduled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN logs_retention_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20)