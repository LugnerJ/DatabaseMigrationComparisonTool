DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_title VARCHAR(50),
    assigned_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(200),
    priority INT,
    status VARCHAR(20),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    hours_allocated INT,
    is_completed BOOLEAN
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON users TO developer_user;
INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO projects (project_name, description, budget) VALUES ('Alpha Project', 'Core architecture migration', 50000.00);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Initialize Database', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Refactor Models', 2, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Security Audit', 1, 'TODO');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started initial schema design');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Waiting for architecture approval');
INSERT INTO project_assignments (task_id, user_id, hours_allocated, is_completed) VALUES (1, 1, 40, FALSE);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, is_completed) VALUES (2, 1, 20, FALSE);
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Lead Architect');
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@corp.local', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev_two', 'dev2@corp.local', 'Developer Two');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 3, 'Frontend Developer');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'UI Component Library', 3, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'API Integration', 2, 'TODO');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Need to update icons');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 2, 'Auth flow is ready');
INSERT INTO project_assignments (task_id, user_id, hours_allocated, is_completed) VALUES (3, 3, 30, FALSE);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, is_completed) VALUES (4, 2, 25, FALSE);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Unit Testing', 1, 'TODO');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Documentation', 4, 'TODO');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 2, 'Need better coverage');
INSERT INTO task_comments (task_id, user_id, content) VALUES (6, 3, 'Will start next week');
INSERT INTO project_assignments (task_id, user_id, hours_allocated, is_completed) VALUES (5, 2, 15, FALSE);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, is_completed) VALUES (6, 3, 10, FALSE);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Final Build', 1, 'TODO');
INSERT INTO task_comments (task_id, user_id, content) VALUES (7, 1, 'Release 1.0.0 planned');
INSERT INTO project_assignments (task_id, user_id, hours_allocated, is_completed) VALUES (7, 1, 5, FALSE);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Compliance Check', 2, 'TODO');
INSERT INTO task_comments (task_id, user_id, content) VALUES (8, 1, 'Verify GDPR rules');
INSERT INTO project_assignments (task_id, user_id, hours_allocated, is_completed) VALUES (8, 1, 8, FALSE);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_members ADD COLUMN seniority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN deadline DATE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN tags VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN iteration_id INT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE users ADD COLUMN preferred_theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INT;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN author_user_id INT REFERENCES users(user_id);
ALTER TABLE project_members ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE project_assignments ADD COLUMN report_id INT;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blockers_cleared BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hourly_billable_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_assignments ADD COLUMN feedback_score INT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percent INT;
ALTER TABLE project_members ADD COLUMN contract_expiry DATE;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN team_size INT;
ALTER TABLE project_tasks ADD COLUMN epic_id INT;
ALTER TABLE task_comments ADD COLUMN emoji_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN workload_priority INT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN jira_username VARCHAR(100);
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN pull_request_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN jira_board_id INT;
ALTER TABLE project_tasks ADD COLUMN story_points INT;
ALTER TABLE project_members ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN design_file_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage INT;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE users ADD COLUMN linked_in_profile VARCHAR(500);
ALTER TABLE projects ADD COLUMN feedback_loop_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT REFERENCES users(user_id);
ALTER TABLE project_assignments ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN server_cluster_id INT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_on_call BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN status_history TEXT;
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN environment_target VARCHAR(20);
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE users ADD COLUMN salary_grade INT;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager_id INT REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255)