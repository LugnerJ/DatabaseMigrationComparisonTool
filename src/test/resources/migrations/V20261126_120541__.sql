DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user_db;
CREATE USER application_user_db WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    department_code VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users_system(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_system(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status_code VARCHAR(20),
    complexity_score INTEGER,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users_system (username, email, profile_data) VALUES ('admin_user', 'admin@system.local', 'System Administrator');
INSERT INTO projects (project_name, description, budget) VALUES ('Alpha Project', 'Initial Development Phase', 50000.00);
INSERT INTO project_members (project_id, user_id, role_name) SELECT project_id, user_id, 'Manager' FROM projects, users_system WHERE project_name = 'Alpha Project' AND username = 'admin_user';
INSERT INTO project_tasks (project_id, task_name, complexity_score) SELECT project_id, 'Setup Database', 5 FROM projects WHERE project_name = 'Alpha Project';
INSERT INTO project_tasks (project_id, task_name, complexity_score) SELECT project_id, 'Configure Auth', 8 FROM projects WHERE project_name = 'Alpha Project';
INSERT INTO project_tasks (project_id, task_name, complexity_score) SELECT project_id, 'API Integration', 12 FROM projects WHERE project_name = 'Alpha Project';
INSERT INTO project_tasks (project_id, task_name, complexity_score) SELECT project_id, 'Documentation', 3 FROM projects WHERE project_name = 'Alpha Project';
INSERT INTO project_tasks (project_id, task_name, complexity_score) SELECT project_id, 'Deployment Scripts', 7 FROM projects WHERE project_name = 'Alpha Project';
INSERT INTO project_tasks (project_id, task_name, complexity_score) SELECT project_id, 'Testing Phase', 10 FROM projects WHERE project_name = 'Alpha Project';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_system TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user_db;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user_db;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category_id INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN preferences_json TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'NORMAL';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
INSERT INTO users_system (username, email) VALUES ('dev_one', 'dev1@system.local');
INSERT INTO users_system (username, email) VALUES ('dev_two', 'dev2@system.local');
INSERT INTO users_system (username, email) VALUES ('dev_three', 'dev3@system.local');
INSERT INTO users_system (username, email) VALUES ('qa_one', 'qa1@system.local');
INSERT INTO users_system (username, email) VALUES ('pm_one', 'pm1@system.local');
INSERT INTO projects (project_name, description) VALUES ('Beta Project', 'Migration Project');
INSERT INTO projects (project_name, description) VALUES ('Gamma Project', 'Refactoring Project');
INSERT INTO projects (project_name, description) VALUES ('Delta Project', 'Scaling Project');
INSERT INTO projects (project_name, description) VALUES ('Epsilon Project', 'Maintenance Project');
INSERT INTO projects (project_name, description) VALUES ('Zeta Project', 'Research Project');
INSERT INTO projects (project_name, description) VALUES ('Eta Project', 'Security Audit');
INSERT INTO projects (project_name, description) VALUES ('Theta Project', 'Cloud Migration');
INSERT INTO projects (project_name, description) VALUES ('Iota Project', 'Data Analytics');
INSERT INTO projects (project_name, description) VALUES ('Kappa Project', 'UX Refresh');
INSERT INTO project_members (project_id, user_id, role_name) SELECT p.project_id, u.user_id, 'Member' FROM projects p, users_system u WHERE p.project_name LIKE '%Project' AND u.username LIKE 'dev%';
UPDATE project_tasks SET status_code = 'PENDING' WHERE status_code IS NULL;
UPDATE project_tasks SET complexity_score = complexity_score + 1 WHERE complexity_score < 5;
UPDATE project_tasks SET notes = 'Initial cleanup required' WHERE task_name = 'Setup Database';
UPDATE users_system SET is_active = FALSE WHERE username = 'dev_three';
UPDATE projects SET is_public = TRUE WHERE budget > 10000;
UPDATE projects SET priority_level = 3 WHERE project_name = 'Alpha Project';
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
INSERT INTO project_tasks (project_id, task_name) SELECT project_id, 'Audit Log Entry' FROM projects;
INSERT INTO project_tasks (project_id, task_name) SELECT project_id, 'System Health Check' FROM projects;
INSERT INTO project_tasks (project_id, task_name) SELECT project_id, 'Backup Database' FROM projects;
INSERT INTO project_tasks (project_id, task_name) SELECT project_id, 'Flush Cache' FROM projects;
INSERT INTO project_tasks (project_id, task_name) SELECT project_id, 'Rotate Keys' FROM projects;
UPDATE project_tasks SET task_type = 'TECHNICAL' WHERE task_name LIKE 'Audit%';
UPDATE project_tasks SET task_type = 'MAINTENANCE' WHERE task_type IS NULL;
UPDATE projects SET department_code = 'IT-DEPT' WHERE project_id > 0;
UPDATE users_system SET office_location = 'HQ-NEWYORK' WHERE user_id > 0;
UPDATE project_members SET role_name = 'Senior' WHERE role_name = 'Manager';
ALTER TABLE users_system ADD COLUMN access_level VARCHAR(20) DEFAULT 'USER';
ALTER TABLE users_system ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_system ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
UPDATE users_system SET access_level = 'ADMIN' WHERE username = 'admin_user';
UPDATE users_system SET access_level = 'GUEST' WHERE username = 'qa_one';
UPDATE project_tasks SET reviewer_id = 1 WHERE reviewer_id IS NULL;
UPDATE projects SET owner_id = 1 WHERE owner_id IS NULL;
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Admin');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 3, 'Contributor');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (4, 4, 'Reviewer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (5, 5, 'Viewer');
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN sync_status VARCHAR(20);
UPDATE projects SET cost_center = 'CC-001' WHERE project_id = 1;
UPDATE projects SET cost_center = 'CC-002' WHERE project_id = 2;
UPDATE projects SET cost_center = 'CC-003' WHERE project_id = 3;
UPDATE projects SET cost_center = 'CC-004' WHERE project_id = 4;
UPDATE projects SET cost_center = 'CC-005' WHERE project_id = 5;
UPDATE projects SET internal_code = 'INT-A1' WHERE project_id = 1;
UPDATE projects SET internal_code = 'INT-A2' WHERE project_id = 2;
UPDATE projects SET internal_code = 'INT-A3' WHERE project_id = 3;
UPDATE projects SET internal_code = 'INT-A4' WHERE project_id = 4;
UPDATE projects SET internal_code = 'INT-A5' WHERE project_id = 5;
UPDATE projects SET sync_status = 'SYNCED' WHERE project_id > 0;
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE users_system ADD COLUMN theme_setting VARCHAR(10) DEFAULT 'light';
ALTER TABLE users_system ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
UPDATE users_system SET preferred_language = 'fr' WHERE username = 'dev_one';
UPDATE users_system SET theme_setting = 'dark' WHERE username = 'admin_user';
UPDATE project_tasks SET is_flagged = TRUE WHERE complexity_score > 10;
UPDATE project_tasks SET tag_list = 'urgent,high-priority' WHERE is_flagged = TRUE;
UPDATE project_tasks SET tag_list = 'minor' WHERE is_flagged = FALSE;
UPDATE projects SET budget = budget * 1.10 WHERE budget IS NOT NULL;
UPDATE projects SET description = 'Updated description for ' || project_name WHERE length(description) < 10;
UPDATE users_system SET profile_data = 'Bio updated' WHERE profile_data IS NULL;
UPDATE project_members SET is_lead = TRUE WHERE role_name = 'Admin';
UPDATE project_members SET is_lead = FALSE WHERE is_lead IS NULL;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN time_zone_offset INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
UPDATE projects SET region_code = 'US-E' WHERE project_id % 2 = 0;
UPDATE projects SET region_code = 'US-W' WHERE project_id % 2 != 0;
UPDATE projects SET maintenance_window = 'SUNDAY-0200' WHERE region_code = 'US-E';
UPDATE projects SET maintenance_window = 'SUNDAY-0500' WHERE region_code = 'US-W';
INSERT INTO users_system (username, email) VALUES ('support_user', 'support@system.local');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 6, 'Support');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Customer Inquiry Log');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'Helpdesk Request');
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Ticket Classification');
INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Escalation Flow');
INSERT INTO project_tasks (project_id, task_name) VALUES (5, 'User Training');
UPDATE project_tasks SET status_code = 'NEW' WHERE status_code IS NULL OR status_code = 'PENDING';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE complexity_score > 8;
UPDATE project_tasks SET priority_label = 'LOW' WHERE complexity_score <= 3;
UPDATE project_tasks SET estimated_hours = complexity_score * 2;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET is_visible = FALSE WHERE status_code = 'ARCHIVED';
UPDATE project_tasks SET milestone_date = due_date WHERE due_date IS NOT NULL;
ALTER TABLE project_members ADD COLUMN access_permission VARCHAR(20) DEFAULT 'READ';
UPDATE project_members SET access_permission = 'WRITE' WHERE role_name IN ('Admin', 'Manager', 'Contributor');
UPDATE project_members SET access_permission = 'READ' WHERE role_name = 'Viewer';