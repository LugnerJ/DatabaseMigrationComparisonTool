DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
DROP USER IF EXISTS reporter_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_mask INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'open',
    priority INTEGER DEFAULT 0,
    estimated_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;

GRANT SELECT ON users TO reporter_user;
GRANT SELECT ON projects TO reporter_user;
GRANT SELECT ON project_members TO reporter_user;
GRANT SELECT ON project_tasks TO reporter_user;

INSERT INTO users (username, email, role_level) VALUES ('admin_user', 'admin@example.com', 10);
INSERT INTO users (username, email, role_level) VALUES ('dev_one', 'dev1@example.com', 5);
INSERT INTO users (username, email, role_level) VALUES ('dev_two', 'dev2@example.com', 5);

INSERT INTO projects (name, description, budget, start_date, manager_id) 
VALUES ('Migration Project', 'Infrastructure update', 50000.00, '2023-01-01', 1);

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours, assigned_to) 
VALUES (1, 'Setup DB', 'done', 10, 20.00, 2);

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours, assigned_to) 
VALUES (1, 'Configure Roles', 'in_progress', 8, 15.50, 3);

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours, assigned_to) 
VALUES (1, 'Write Migrations', 'pending', 9, 40.00, 2);

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours, assigned_to) 
VALUES (1, 'Test Connectivity', 'pending', 7, 10.00, 3);

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours, assigned_to) 
VALUES (1, 'Update Docs', 'pending', 3, 5.00, 3);

INSERT INTO project_members (project_id, user_id, permission_mask) VALUES (1, 2, 7);
INSERT INTO project_members (project_id, user_id, permission_mask) VALUES (1, 3, 3);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN vacation_days INTEGER DEFAULT 20;

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN region_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;

ALTER TABLE project_members ADD COLUMN role_description VARCHAR(255);
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_members ADD COLUMN status_flag VARCHAR(20);
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, role_level, bio) VALUES ('temp_user', 'temp@example.com', 1, 'Temporary staff member');
INSERT INTO projects (name, description, budget, start_date, manager_id, client_name) VALUES ('Test Project', 'Sandbox', 0.00, '2023-05-01', 1, 'Internal');
INSERT INTO project_tasks (project_id, title, status, priority, complexity_score) VALUES (2, 'Initial commit', 'pending', 1, 1);
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 4, 'Consultant');

ALTER TABLE users ADD COLUMN metadata_info VARCHAR(255);
ALTER TABLE users ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN currency_type VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;

ALTER TABLE project_tasks ADD COLUMN bug_severity INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;

ALTER TABLE project_members ADD COLUMN project_lead_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN weekly_hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN notes_field TEXT;
ALTER TABLE project_members ADD COLUMN external_id VARCHAR(50);

INSERT INTO users (username, email, role_level) VALUES ('final_user', 'final@example.com', 2);
INSERT INTO projects (name, description, budget, start_date, manager_id) VALUES ('Final Cleanup', 'Closing tasks', 100.00, '2023-12-01', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (2, 'Finalize all records', 'pending', 5);
INSERT INTO project_members (project_id, user_id) VALUES (2, 5);