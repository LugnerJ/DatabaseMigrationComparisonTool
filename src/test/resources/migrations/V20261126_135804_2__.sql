DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    email_address VARCHAR(255) NOT NULL,
    account_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    phone_number VARCHAR(20),
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    budget_amount NUMERIC(15, 2),
    status_code VARCHAR(20),
    client_name VARCHAR(150),
    priority_rank INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to_user_id INTEGER,
    status VARCHAR(50),
    estimated_hours NUMERIC(5, 1),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    comment_body TEXT NOT NULL,
    written_by_user_id INTEGER,
    written_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage NUMERIC(5, 2)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO users (username, full_name, email_address, department_code) VALUES ('admin_user', 'System Admin', 'admin@corp.com', 'MGMT');
INSERT INTO projects (project_name, start_date, budget_amount, status_code) VALUES ('Core Infrastructure Upgrade', '2023-01-01', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (project_id, task_title, status, estimated_hours) VALUES (1, 'Database Migration Strategy', 'OPEN', 40.5);
INSERT INTO task_comments (task_id, comment_body, written_by_user_id) VALUES (1, 'Initial migration plan defined', 1);
INSERT INTO project_assignments (project_id, user_id, role_description, allocation_percentage) VALUES (1, 1, 'Lead Architect', 100.00);

ALTER TABLE users ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN notification_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN offboarding_date DATE;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;

COMMENT ON TABLE users IS 'Master table for all system users';
COMMENT ON TABLE projects IS 'Tracks all ongoing company projects';
COMMENT ON COLUMN users.email_address IS 'Corporate email for identity verification';
COMMENT ON COLUMN projects.budget_amount IS 'Total allocated funds for project';
COMMENT ON COLUMN tasks.estimated_hours IS 'Man-hours required for completion';

INSERT INTO users (username, full_name, email_address, department_code) VALUES ('dev_lead', 'Lead Developer', 'dev@corp.com', 'IT');
INSERT INTO projects (project_name, start_date, budget_amount, status_code) VALUES ('Mobile App Redesign', '2023-06-01', 120000.00, 'PLANNING');
INSERT INTO tasks (project_id, task_title, status, estimated_hours) VALUES (2, 'UI Layout Prototyping', 'OPEN', 80.0);
INSERT INTO task_comments (task_id, comment_body, written_by_user_id) VALUES (2, 'Review the figma designs first', 2);
INSERT INTO project_assignments (project_id, user_id, role_description, allocation_percentage) VALUES (2, 2, 'Project Lead', 50.00);

ALTER TABLE users ALTER COLUMN email_address SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_body SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN user_id SET NOT NULL;

INSERT INTO users (username, full_name, email_address, department_code) VALUES ('tester_one', 'Test User', 'test@corp.com', 'QA');
INSERT INTO projects (project_name, start_date, budget_amount, status_code) VALUES ('Legacy Data Archive', '2023-09-01', 25000.00, 'OPEN');
INSERT INTO tasks (project_id, task_title, status, estimated_hours) VALUES (3, 'Backup Database', 'OPEN', 10.0);
INSERT INTO task_comments (task_id, comment_body, written_by_user_id) VALUES (3, 'Ensure offsite storage', 3);
INSERT INTO project_assignments (project_id, user_id, role_description, allocation_percentage) VALUES (3, 3, 'QA Engineer', 25.00);

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(60);
ALTER TABLE projects ALTER COLUMN client_name SET DATA TYPE VARCHAR(200);
ALTER TABLE tasks ALTER COLUMN status SET DATA TYPE VARCHAR(60);
ALTER TABLE task_comments ALTER COLUMN comment_body SET DATA TYPE TEXT;
ALTER TABLE project_assignments ALTER COLUMN role_description SET DATA TYPE VARCHAR(150);

INSERT INTO users (username, full_name, email_address, department_code) VALUES ('intern_dev', 'Intern Developer', 'intern@corp.com', 'DEV');
INSERT INTO tasks (project_id, task_title, status, estimated_hours) VALUES (1, 'Documentation Updates', 'IN_PROGRESS', 5.0);
INSERT INTO task_comments (task_id, comment_body, written_by_user_id) VALUES (1, 'Updating README', 4);
INSERT INTO project_assignments (project_id, user_id, role_description, allocation_percentage) VALUES (1, 4, 'Intern', 100.00);