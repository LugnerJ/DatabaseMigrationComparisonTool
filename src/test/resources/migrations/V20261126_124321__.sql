DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS application_service;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_service;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_service;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Alpha', 50000.00, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Beta', 75000.00, 'planning');
INSERT INTO projects (project_name, budget, status) VALUES ('Project Gamma', 120000.00, 'completed');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Initialize Database', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Design Schema', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (2, 'API Documentation', 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration started successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Tables created with correct indexing.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Designing architecture.');

ALTER TABLE application_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;

INSERT INTO application_users (username, email) VALUES ('dev_one', 'dev1@system.local');
INSERT INTO application_users (username, email) VALUES ('dev_two', 'dev2@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Developer', 'Two');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Support');

INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (1, 'Refactor Base Class', 3, 20);
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (2, 'Security Audit', 1, 40);

INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged) VALUES (3, 2, 'Starting refactoring.', FALSE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged) VALUES (4, 3, 'High priority audit.', TRUE);

INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (1, 2, 100);
INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (2, 3, 50);

ALTER TABLE projects ADD COLUMN department_code CHAR(4);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;

UPDATE projects SET department_code = 'ENG1' WHERE project_id = 1;
UPDATE projects SET department_code = 'OPS1' WHERE project_id = 2;
UPDATE projects SET department_code = 'RND1' WHERE project_id = 3;

INSERT INTO application_users (username, email) VALUES ('hr_manager', 'hr@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name, office_location) VALUES (4, 'Human', 'Resources', 'Floor 5');

INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (3, 'Closeout Report', 2, 10);
INSERT INTO task_comments (task_id, user_id, comment_text, reaction_code) VALUES (5, 4, 'Final documentation approved.', 1);

UPDATE project_assignments SET completion_percentage = 90 WHERE task_id = 2;
UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;

ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;

UPDATE projects SET internal_notes = 'High complexity project' WHERE project_id = 1;
UPDATE projects SET internal_notes = 'Standard timeline' WHERE project_id = 2;
UPDATE projects SET internal_notes = 'Final archiving stage' WHERE project_id = 3;

INSERT INTO application_users (username, email) VALUES ('tester_one', 'test1@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Quality', 'Assurance');

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'Reviewer');
INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (3, 5, 20);

INSERT INTO task_comments (task_id, user_id, comment_text, reaction_code, edit_count) VALUES (5, 5, 'Testing reporting module.', 2, 1);
INSERT INTO task_comments (task_id, user_id, comment_text, reaction_code, edit_count) VALUES (4, 5, 'Security scans passing.', 3, 0);

UPDATE project_tasks SET is_archived = TRUE WHERE task_id = 5;
UPDATE projects SET status = 'closed' WHERE project_id = 3;

ALTER TABLE application_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100)[];
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

UPDATE application_users SET preferred_language = 'en_US' WHERE user_id IN (1, 2, 3, 4, 5);
UPDATE project_tasks SET labels = ARRAY['backend', 'critical'] WHERE task_id = 1;
UPDATE project_tasks SET labels = ARRAY['frontend', 'ux'] WHERE task_id = 2;

INSERT INTO application_users (username, email) VALUES ('intern_zero', 'intern@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (6, 'Junior', 'Intern');

INSERT INTO project_assignments (task_id, user_id, completion_percentage) VALUES (4, 6, 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 6, 'First task assigned.');

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_members SET is_remote = TRUE WHERE user_id = 2;
UPDATE user_profiles SET office_location = 'Home Office' WHERE user_id = 2;

ALTER TABLE project_tasks ADD COLUMN difficulty_score FLOAT;
ALTER TABLE user_profiles ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;

UPDATE project_tasks SET difficulty_score = 4.5 WHERE task_id = 1;
UPDATE project_tasks SET difficulty_score = 3.2 WHERE task_id = 2;
UPDATE project_tasks SET difficulty_score = 2.0 WHERE task_id = 3;

INSERT INTO application_users (username, email) VALUES ('manager_pro', 'manager@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (7, 'Senior', 'Manager');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 7, 'Owner');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 7, 'Great work team.');

UPDATE project_assignments SET completion_percentage = 100 WHERE assignment_id = 1;
UPDATE project_tasks SET is_archived = TRUE WHERE task_id = 1;

ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT DEFAULT 0.0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);

UPDATE projects SET risk_level = 'LOW' WHERE project_id = 1;
UPDATE projects SET risk_level = 'MEDIUM' WHERE project_id = 2;
UPDATE projects SET risk_level = 'HIGH' WHERE project_id = 3;

INSERT INTO application_users (username, email) VALUES ('guest_user', 'guest@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (8, 'System', 'Guest');

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 8, 'Viewer');
INSERT INTO task_comments (task_id, user_id, comment_text, sentiment_score) VALUES (3, 8, 'Read only access confirmed.', 0.5);

UPDATE projects SET public_facing = TRUE WHERE project_id = 2;
UPDATE user_profiles SET bio = 'Guest account for review purposes' WHERE user_id = 8;

ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

UPDATE project_members SET hourly_rate = 150.00 WHERE user_id = 1;
UPDATE project_members SET hourly_rate = 120.00 WHERE user_id = 2;

INSERT INTO application_users (username, email) VALUES ('analyst_one', 'analyst@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (9, 'Data', 'Analyst');

INSERT INTO project_members (project_id, user_id, role, hourly_rate) VALUES (3, 9, 'Auditor', 100.00);
INSERT INTO task_comments (task_id, user_id, comment_text, sentiment_score) VALUES (5, 9, 'Auditing completed.', 0.8);

UPDATE project_tasks SET dependency_task_id = 1 WHERE task_id = 2;
UPDATE projects SET status = 'maintenance' WHERE project_id = 2;

ALTER TABLE application_users ADD COLUMN avatar_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN status_log TEXT;

UPDATE application_users SET avatar_path = '/assets/default.png' WHERE user_id > 0;
UPDATE project_assignments SET status_log = 'Task assigned to user' WHERE assignment_id > 0;

INSERT INTO application_users (username, email) VALUES ('support_one', 'support@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (10, 'Support', 'Agent');

INSERT INTO project_members (project_id, user_id, role, hourly_rate) VALUES (1, 10, 'Helpdesk', 80.00);
INSERT INTO task_comments (task_id, user_id, comment_text, sentiment_score) VALUES (1, 10, 'Closing issue.', 0.9);

UPDATE project_tasks SET is_archived = TRUE WHERE task_id = 2;
UPDATE projects SET status = 'archived' WHERE project_id = 1;

ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;

UPDATE projects SET legacy_system_id = 'LEG-001' WHERE project_id = 1;
UPDATE projects SET legacy_system_id = 'LEG-002' WHERE project_id = 2;

INSERT INTO application_users (username, email) VALUES ('external_con', 'external@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (11, 'External', 'Contractor');

INSERT INTO project_members (project_id, user_id, role, hourly_rate) VALUES (2, 11, 'Consultant', 250.00);
INSERT INTO task_comments (task_id, user_id, comment_text, thread_id) VALUES (4, 11, 'Consultation feedback provided.', 4);

UPDATE task_comments SET thread_id = 4 WHERE comment_id = 6;
UPDATE projects SET public_facing = FALSE WHERE project_id = 2;

ALTER TABLE project_tasks ADD COLUMN execution_order INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN certifications TEXT[];

UPDATE project_tasks SET execution_order = 1 WHERE task_id = 1;
UPDATE project_tasks SET execution_order = 2 WHERE task_id = 2;
UPDATE project_tasks SET execution_order = 3 WHERE task_id = 3;

INSERT INTO application_users (username, email) VALUES ('trainee_one', 'trainee@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name, certifications) VALUES (12, 'Trainee', 'User', ARRAY['Basic SQL', 'Networking']);

INSERT INTO project_members (project_id, user_id, role, hourly_rate) VALUES (1, 12, 'Intern', 40.00);
INSERT INTO task_comments (task_id, user_id, comment_text, thread_id) VALUES (1, 12, 'Learning phase.', 1);

UPDATE projects SET status = 'on-hold' WHERE project_id = 2;
UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 12;

ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN auto_close_date DATE;

UPDATE application_users SET mfa_enabled = TRUE WHERE user_id = 1;
UPDATE projects SET auto_close_date = '2025-12-31' WHERE project_id = 2;

INSERT INTO application_users (username, email) VALUES ('bot_service', 'bot@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (13, 'Automated', 'Bot');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 13, 'System');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 13, 'Auto-cleanup trigger fired.');

UPDATE project_assignments SET completion_percentage = 100 WHERE task_id = 4;
UPDATE project_tasks SET is_archived = TRUE WHERE task_id = 4;

ALTER TABLE user_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN tag_list TEXT[];

UPDATE user_profiles SET github_username = 'gh_admin' WHERE user_id = 1;
UPDATE projects SET tag_list = ARRAY['infra', 'cloud'] WHERE project_id = 1;

INSERT INTO application_users (username, email) VALUES ('security_lead', 'sec@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (14, 'Security', 'Lead');

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 14, 'Officer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 14, 'Access log cleared.');

UPDATE project_tasks SET difficulty_score = 5.0 WHERE task_id = 3;
UPDATE projects SET risk_level = 'LOW' WHERE project_id = 3;

ALTER TABLE project_members ADD COLUMN team_alias VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'public';

UPDATE project_members SET team_alias = 'ALPHA_TEAM' WHERE project_id = 1;
UPDATE project_members SET team_alias = 'BETA_TEAM' WHERE project_id = 2;

INSERT INTO application_users (username, email) VALUES ('project_coord', 'coord@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (15, 'Project', 'Coordinator');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 15, 'Manager');
INSERT INTO task_comments (task_id, user_id, comment_text, visibility_mode) VALUES (5, 15, 'Internal sync.', 'private');

UPDATE project_assignments SET status_log = 'Marked as completed' WHERE completion_percentage = 100;
UPDATE projects SET status = 'finalized' WHERE project_id = 3;

ALTER TABLE application_users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;

UPDATE application_users SET theme_preference = 'dark' WHERE user_id = 1;
UPDATE projects SET priority_rank = 1 WHERE project_id = 1;
UPDATE projects SET priority_rank = 2 WHERE project_id = 2;
UPDATE projects SET priority_rank = 3 WHERE project_id = 3;

INSERT INTO application_users (username, email) VALUES ('external_auditor', 'auditor@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (16, 'External', 'Auditor');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 16, 'Auditor');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 16, 'Compliance audit started.');

UPDATE project_tasks SET execution_order = 10 WHERE task_id = 5;
UPDATE projects SET status = 'done' WHERE project_id = 1;

ALTER TABLE user_profiles ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE projects ADD COLUMN base_directory VARCHAR(255);

UPDATE user_profiles SET linkedin_profile = 'linkedin.com/in/admin' WHERE user_id = 1;
UPDATE projects SET base_directory = '/var/www/proj1' WHERE project_id = 1;

INSERT INTO application_users (username, email) VALUES ('db_backup', 'db@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (17, 'Database', 'Backup');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 17, 'Maintenance');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 17, 'Backup initiated.');

UPDATE project_assignments SET completion_percentage = 95 WHERE task_id = 3;
UPDATE projects SET status = 'archived' WHERE project_id = 2;

ALTER TABLE task_comments ADD COLUMN urgency_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;

UPDATE task_comments SET urgency_level = 3 WHERE comment_id = 5;
UPDATE projects SET owner_id = 1 WHERE project_id = 1;

INSERT INTO application_users (username, email) VALUES ('temp_user', 'temp@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (18, 'Temporary', 'Access');

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 18, 'Guest');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 18, 'Limited access review.');

UPDATE project_tasks SET difficulty_score = 1.0 WHERE task_id = 4;
UPDATE projects SET status = 'inactive' WHERE project_id = 2;

ALTER TABLE application_users ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;

UPDATE application_users SET notification_preference = 'email' WHERE user_id > 0;
UPDATE projects SET is_locked = TRUE WHERE project_id = 1;

INSERT INTO application_users (username, email) VALUES ('legal_dept', 'legal@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (19, 'Legal', 'Review');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 19, 'Compliance');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 19, 'Contract review finalized.');

UPDATE project_assignments SET status_log = 'Final review phase' WHERE task_id = 5;
UPDATE projects SET status = 'complete' WHERE project_id = 3;

ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';

UPDATE task_comments SET reaction_count = 5 WHERE comment_id = 1;
UPDATE projects SET budget_currency = 'EUR' WHERE project_id = 3;

INSERT INTO application_users (username, email) VALUES ('node_one', 'node1@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (20, 'Node', 'System');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 20, 'Automation');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 20, 'Heartbeat signal.');

UPDATE project_tasks SET difficulty_score = 0.5 WHERE task_id = 5;
UPDATE projects SET is_locked = FALSE WHERE project_id = 3;

ALTER TABLE application_users ADD COLUMN session_timeout INTEGER DEFAULT 3600;
ALTER TABLE project_members ADD COLUMN joined_from_ip VARCHAR(45);

UPDATE application_users SET session_timeout = 7200 WHERE user_id = 1;
UPDATE project_members SET joined_from_ip = '127.0.0.1' WHERE member_id = 1;

INSERT INTO application_users (username, email) VALUES ('node_two', 'node2@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (21, 'Node', 'Secondary');

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 21, 'Automation');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 21, 'Secondary node check.');

UPDATE project_assignments SET status_log = 'Cleanup initiated' WHERE task_id = 3;
UPDATE projects SET is_locked = TRUE WHERE project_id = 2;

ALTER TABLE task_comments ADD COLUMN editor_id INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;

UPDATE task_comments SET editor_id = 1 WHERE comment_id = 1;
UPDATE projects SET last_audit_date = CURRENT_DATE WHERE project_id = 1;

INSERT INTO application_users (username, email) VALUES ('audit_bot', 'audit@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (22, 'Auditor', 'Bot');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 22, 'Bot');
INSERT INTO task_comments (task_id, user_id, comment_text, editor_id) VALUES (5, 22, 'Automated audit log.', 22);

UPDATE project_tasks SET execution_order = 11 WHERE task_id = 5;
UPDATE projects SET is_locked = FALSE WHERE project_id = 2;

ALTER TABLE application_users ADD COLUMN mfa_method VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_on_leave BOOLEAN DEFAULT FALSE;

UPDATE application_users SET mfa_method = 'totp' WHERE mfa_enabled = TRUE;
UPDATE project_members SET is_on_leave = FALSE WHERE member_id = 1;

INSERT INTO application_users (username, email) VALUES ('archive_bot', 'archive@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (23, 'Archive', 'Processor');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 23, 'Archiver');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 23, 'Auto-archive task started.');

UPDATE project_assignments SET status_log = 'Archived' WHERE task_id = 1;
UPDATE projects SET status = 'archived' WHERE project_id = 1;

ALTER TABLE projects ADD COLUMN retention_days INTEGER DEFAULT 365;
ALTER TABLE user_profiles ADD COLUMN organization VARCHAR(100);

UPDATE projects SET retention_days = 730 WHERE project_id = 1;
UPDATE user_profiles SET organization = 'Company HQ' WHERE user_id = 1;

INSERT INTO application_users (username, email) VALUES ('final_user', 'final@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (24, 'Final', 'User');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 24, 'Guest');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 24, 'Final check.');

UPDATE project_tasks SET execution_order = 99 WHERE task_id = 5;
UPDATE projects SET status = 'finalized' WHERE project_id = 3;