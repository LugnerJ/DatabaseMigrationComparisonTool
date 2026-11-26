DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS report_viewer;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    login_retry_count INTEGER DEFAULT 0,
    two_factor_enabled BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(200),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    hourly_rate NUMERIC(10, 2),
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assignee_id INTEGER REFERENCES system_users(user_id),
    status VARCHAR(50),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    reaction_count INTEGER DEFAULT 0,
    attachment_path VARCHAR(500),
    visibility_mode VARCHAR(20) DEFAULT 'public'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE,
    work_category VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    approval_status VARCHAR(20) DEFAULT 'pending',
    manager_id INTEGER REFERENCES system_users(user_id),
    internal_ref_id VARCHAR(50)
);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN created_by_user INTEGER;
ALTER TABLE system_users ADD COLUMN profile_bio TEXT;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description_summary VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN created_by_user INTEGER;
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_svc;

INSERT INTO system_users (username, email, account_status, is_admin) VALUES ('admin_user', 'admin@internal.com', 'active', TRUE);
INSERT INTO projects (project_name, budget, client_name) VALUES ('Alpha Infrastructure', 500000.00, 'Global Corp');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initial Setup', 'in-progress');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting the infrastructure migration');
INSERT INTO project_assignments (task_id, user_id, work_category) VALUES (1, 1, 'Infrastructure');

UPDATE system_users SET profile_bio = 'Primary System Administrator for infrastructure' WHERE username = 'admin_user';
UPDATE projects SET department_code = 'IT-01' WHERE project_name = 'Alpha Infrastructure';
UPDATE project_tasks SET severity_rank = 5 WHERE task_name = 'Initial Setup';
UPDATE task_comments SET reaction_count = 1 WHERE comment_text = 'Starting the infrastructure migration';
UPDATE project_assignments SET is_billable = FALSE WHERE work_category = 'Infrastructure';

INSERT INTO system_users (username, email) VALUES ('user_dev_01', 'dev01@company.com');
INSERT INTO projects (project_name, budget) VALUES ('Legacy Cleanup', 25000.00);
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Identify Unused Nodes');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Searching for deprecated nodes');
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 2);

UPDATE system_users SET office_location = 'New York' WHERE username = 'user_dev_01';
UPDATE projects SET is_public = FALSE WHERE project_name = 'Legacy Cleanup';
UPDATE project_tasks SET is_blocked = FALSE WHERE task_name = 'Identify Unused Nodes';
UPDATE task_comments SET is_edited = TRUE WHERE author_id = 2;
UPDATE project_assignments SET approval_status = 'approved' WHERE assignment_id = 2;

INSERT INTO system_users (username, email) VALUES ('audit_viewer', 'audit@company.com');
INSERT INTO projects (project_name, budget) VALUES ('Quarterly Audit', 10000.00);
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Compliance Check');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Checking compliance logs');
INSERT INTO project_assignments (task_id, user_id) VALUES (3, 3);

UPDATE system_users SET account_status = 'locked' WHERE username = 'audit_viewer';
UPDATE projects SET priority_level = 3 WHERE project_name = 'Quarterly Audit';
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Compliance Check';
UPDATE task_comments SET visibility_mode = 'internal' WHERE comment_id = 3;
UPDATE project_assignments SET work_category = 'Audit' WHERE assignment_id = 3;