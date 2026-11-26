DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_service_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio_text TEXT,
    date_of_birth DATE,
    department_code VARCHAR(50)
);

CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(150) NOT NULL,
    team_lead_id INTEGER REFERENCES application_users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES project_teams(team_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority_level INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status_code VARCHAR(50) DEFAULT 'OPEN'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES application_users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON application_users TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON project_teams TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_service_user;

INSERT INTO application_users (username, email_address) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO application_users (username, email_address) VALUES ('worker_one', 'worker1@internal.corp');

INSERT INTO project_teams (team_name, team_lead_id) VALUES ('Engineering', 1);
INSERT INTO project_tasks (team_id, task_title, task_description) VALUES (1, 'Database Migration', 'Perform complex schema migration');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting migration process');

ALTER TABLE application_users ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE user_profiles ADD COLUMN internal_rating INTEGER DEFAULT 0;
ALTER TABLE project_teams ADD COLUMN budget_limit DECIMAL(15, 2) DEFAULT 0.00;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);

CREATE INDEX idx_user_email ON application_users(email_address);
CREATE INDEX idx_task_team ON project_tasks(team_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_profile_user ON user_profiles(user_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);

UPDATE application_users SET last_login_at = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE project_tasks SET estimated_hours = 40.50 WHERE task_title = 'Database Migration';
UPDATE user_profiles SET internal_rating = 5 WHERE first_name IS NULL;
UPDATE project_teams SET budget_limit = 50000.00 WHERE team_name = 'Engineering';
UPDATE task_comments SET visibility_level = 2 WHERE comment_body LIKE '%Starting%';

ALTER TABLE application_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_teams ADD COLUMN office_location VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;

INSERT INTO application_users (username, email_address) VALUES ('monitor_bot', 'bot@internal.corp');
INSERT INTO project_teams (team_name, team_lead_id) VALUES ('DevOps', 1);
INSERT INTO project_tasks (team_id, task_title, task_description) VALUES (2, 'Infrastructure Setup', 'Automated environment setup');

UPDATE project_tasks SET completion_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE task_title = 'Infrastructure Setup';
UPDATE user_profiles SET emergency_contact = 'None' WHERE profile_id > 0;
UPDATE project_teams SET office_location = 'HQ-Alpha' WHERE team_name = 'Engineering';
UPDATE task_comments SET is_flagged = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET role_description = 'Lead Developer' WHERE assignment_id = 1;

ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 3;
ALTER TABLE user_profiles ADD COLUMN personal_url VARCHAR(500);
ALTER TABLE project_teams ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN status_updated_at TIMESTAMP WITH TIME ZONE;

UPDATE application_users SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE project_tasks SET difficulty_score = 5 WHERE task_title = 'Database Migration';
UPDATE user_profiles SET personal_url = 'https://profile.example.com' WHERE profile_id = 1;
UPDATE project_teams SET active_status = TRUE WHERE team_name = 'DevOps';
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 1;
UPDATE project_assignments SET status_updated_at = CURRENT_TIMESTAMP WHERE assignment_id = 1;

ALTER TABLE application_users ADD COLUMN preference_theme VARCHAR(20) DEFAULT 'LIGHT';
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(10) DEFAULT 'en';
ALTER TABLE project_teams ADD COLUMN category_id INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN system_log BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20) DEFAULT 'PENDING';

UPDATE application_users SET preference_theme = 'DARK' WHERE username = 'admin_user';
UPDATE project_tasks SET archive_flag = FALSE WHERE task_title = 'Database Migration';
UPDATE user_profiles SET language_code = 'en-US' WHERE profile_id = 1;
UPDATE project_teams SET category_id = 101 WHERE team_name = 'Engineering';
UPDATE task_comments SET system_log = TRUE WHERE comment_id = 1;
UPDATE project_assignments SET approval_status = 'APPROVED' WHERE assignment_id = 1;

ALTER TABLE application_users ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN category_type VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN skill_tags TEXT;
ALTER TABLE project_teams ADD COLUMN description_text TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE project_assignments ADD COLUMN secondary_lead_id INTEGER;

UPDATE application_users SET region_code = 'US-EAST' WHERE username = 'admin_user';
UPDATE project_tasks SET category_type = 'TECHNICAL' WHERE task_title = 'Database Migration';
UPDATE user_profiles SET skill_tags = 'SQL,PostgreSQL,Migration' WHERE profile_id = 1;
UPDATE project_teams SET description_text = 'Core backend engineering team' WHERE team_name = 'Engineering';
UPDATE task_comments SET attachment_path = '/storage/logs/migration.log' WHERE comment_id = 1;
UPDATE project_assignments SET secondary_lead_id = 1 WHERE assignment_id = 1;

ALTER TABLE application_users ADD COLUMN social_handle VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE project_teams ADD COLUMN established_date DATE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);

UPDATE application_users SET social_handle = '@admin' WHERE username = 'admin_user';
UPDATE project_tasks SET milestone_id = 10 WHERE task_title = 'Database Migration';
UPDATE user_profiles SET avatar_url = 'https://avatars.example.com/1' WHERE profile_id = 1;
UPDATE project_teams SET established_date = '2020-01-01' WHERE team_name = 'Engineering';
UPDATE task_comments SET reaction_count = 10 WHERE comment_id = 1;
UPDATE project_assignments SET shift_pattern = '9-5' WHERE assignment_id = 1;

ALTER TABLE application_users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE project_teams ADD COLUMN slack_channel VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN encrypted_content BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER DEFAULT 100;

UPDATE application_users SET notification_preference = TRUE WHERE username = 'admin_user';
UPDATE project_tasks SET dependency_task_id = 2 WHERE task_title = 'Database Migration';
UPDATE user_profiles SET timezone_offset = '+00:00' WHERE profile_id = 1;
UPDATE project_teams SET slack_channel = '#eng-team' WHERE team_name = 'Engineering';
UPDATE task_comments SET encrypted_content = FALSE WHERE comment_id = 1;
UPDATE project_assignments SET capacity_percentage = 80 WHERE assignment_id = 1;

ALTER TABLE application_users ADD COLUMN last_updated_by VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN display_name VARCHAR(255);
ALTER TABLE project_teams ADD COLUMN tag_list TEXT;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;

UPDATE application_users SET last_updated_by = 'system_migrator' WHERE username = 'admin_user';
UPDATE project_tasks SET review_needed = TRUE WHERE task_title = 'Database Migration';
UPDATE user_profiles SET display_name = 'Administrator' WHERE profile_id = 1;
UPDATE project_teams SET tag_list = 'critical,core' WHERE team_name = 'Engineering';
UPDATE task_comments SET thread_root_id = 1 WHERE comment_id = 1;
UPDATE project_assignments SET override_flag = FALSE WHERE assignment_id = 1;

VACUUM ANALYZE application_users;
VACUUM ANALYZE project_tasks;
VACUUM ANALYZE task_comments;
VACUUM ANALYZE project_teams;
VACUUM ANALYZE user_profiles;
VACUUM ANALYZE project_assignments