DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS auditor_user;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences_data TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_type VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(500),
    task_description TEXT,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    comment_author INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT,
    created_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    allocated_resource_name VARCHAR(200),
    allocation_percentage REAL
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_svc;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_svc;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@enterprise.com');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@enterprise.com');
INSERT INTO system_users (username, email) VALUES ('audit_bot', 'audit@enterprise.com');

INSERT INTO projects (project_name, budget, start_date, end_date, priority_level) VALUES ('Alpha Migration', 50000.00, '2023-01-01', '2024-12-31', 5);
INSERT INTO projects (project_name, budget, start_date, end_date, priority_level) VALUES ('Beta Refactoring', 25000.00, '2023-06-01', '2024-06-01', 3);
INSERT INTO projects (project_name, budget, start_date, end_date, priority_level) VALUES ('Gamma Security', 75000.00, '2023-09-01', '2025-09-01', 10);

INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Initialize Database', 'Setup main schemas', 20);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (1, 'Migrate Data', 'Move legacy records', 40);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (2, 'Review Code', 'Peer review on legacy code', 15);
INSERT INTO project_tasks (project_id, task_title, task_description, estimated_hours) VALUES (3, 'Patch Vulnerabilities', 'Fix identified injection points', 100);

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'John', 'Doe', 'Primary System Admin');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Jane', 'Smith', 'Lead Developer');

INSERT INTO project_members (project_id, user_id, role_type, joined_at) VALUES (1, 1, 'Manager', '2023-01-05');
INSERT INTO project_members (project_id, user_id, role_type, joined_at) VALUES (1, 2, 'Contributor', '2023-01-10');
INSERT INTO project_members (project_id, user_id, role_type, joined_at) VALUES (2, 2, 'Lead', '2023-06-05');

INSERT INTO task_comments (task_id, comment_author, comment_text) VALUES (1, 1, 'Initial task assigned');
INSERT INTO task_comments (task_id, comment_author, comment_text) VALUES (1, 2, 'Work in progress started');
INSERT INTO task_comments (task_id, comment_author, comment_text) VALUES (4, 1, 'Critical patch required immediately');

INSERT INTO project_assignments (project_id, task_id, allocated_resource_name, allocation_percentage) VALUES (1, 1, 'Internal DB Server', 100.0);
INSERT INTO project_assignments (project_id, task_id, allocated_resource_name, allocation_percentage) VALUES (3, 4, 'Cloud Security Gateway', 85.5);

ALTER TABLE system_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100) DEFAULT 'TBD';
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(50) DEFAULT 'Engineering';
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(10) DEFAULT 'PENDING';

UPDATE system_users SET is_verified = TRUE WHERE username = 'admin_user';
UPDATE projects SET project_lead = 'John Doe' WHERE project_name = 'Alpha Migration';
UPDATE projects SET project_lead = 'Jane Smith' WHERE project_name = 'Beta Refactoring';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_id = 4;
UPDATE project_members SET security_clearance_level = 5 WHERE role_type = 'Manager';
UPDATE user_profiles SET department = 'IT Ops' WHERE user_id = 1;
UPDATE task_comments SET is_deleted = FALSE WHERE comment_id > 0;
UPDATE project_assignments SET status_code = 'ACTIVE' WHERE assignment_id = 1;

CREATE INDEX idx_project_id ON project_tasks(project_id);
CREATE INDEX idx_user_username ON system_users(username);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_member_role ON project_members(role_type);
CREATE INDEX idx_project_budget ON projects(budget);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_status ON project_assignments(status_code);
CREATE INDEX idx_profile_user ON user_profiles(user_id);
CREATE INDEX idx_project_is_active ON projects(is_active);
CREATE INDEX idx_task_completed ON project_tasks(is_completed);

SELECT * FROM system_users;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_members;
SELECT * FROM user_profiles;
SELECT * FROM task_comments;
SELECT * FROM project_assignments;