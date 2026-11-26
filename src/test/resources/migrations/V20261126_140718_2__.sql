DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    department VARCHAR(100),
    job_title VARCHAR(100),
    office_location VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    security_clearance_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 3,
    description TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_to_user_id INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_priority VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description VARCHAR(255),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('System Integration', '2023-02-15', 75000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Database Refactor', '2023-03-10', 25000.00);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE system_users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER DEFAULT 0;

INSERT INTO project_milestones (project_id, milestone_name, deadline) VALUES (1, 'Phase 1 Init', '2023-06-01 09:00:00');
INSERT INTO project_tasks (task_title, status) VALUES ('Initial Setup', 'completed');
INSERT INTO task_comments (comment_body) VALUES ('First system comment');

ALTER TABLE projects RENAME COLUMN budget TO allocated_funds;
ALTER TABLE project_tasks RENAME COLUMN status TO workflow_status;
ALTER TABLE system_users RENAME COLUMN last_login TO last_active_session;
ALTER TABLE users_metadata RENAME COLUMN job_title TO designation;
ALTER TABLE project_assignments RENAME COLUMN role_description TO responsibilities;

INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO system_users (username, email) VALUES ('qa_user', 'qa@example.com');
INSERT INTO system_users (username, email) VALUES ('manager_user', 'mgr@example.com');

UPDATE projects SET internal_code = 'MIG-001' WHERE project_name = 'Migration Alpha';
UPDATE projects SET internal_code = 'INT-001' WHERE project_name = 'System Integration';
UPDATE projects SET internal_code = 'REF-001' WHERE project_name = 'Database Refactor';

ALTER TABLE project_milestones ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by VARCHAR(100) DEFAULT 'system';
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users_metadata ADD COLUMN contact_number VARCHAR(20);