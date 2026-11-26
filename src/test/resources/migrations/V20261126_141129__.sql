DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    active_status BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INT DEFAULT 0,
    password_hash TEXT NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    description_text TEXT,
    budget_amount NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_archived BOOLEAN DEFAULT FALSE,
    owner_id INT REFERENCES users_auth(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_auth(user_id),
    role_name VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    priority_level INT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to_user INT REFERENCES users_auth(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_auth(user_id),
    comment_content TEXT,
    created_on TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_auth(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO users_auth (username, email_address, password_hash) VALUES ('admin_user', 'admin@corp.com', 'hash_val_1');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('dev_user', 'dev@corp.com', 'hash_val_2');

INSERT INTO projects (project_title, description_text, budget_amount) VALUES ('Database Migration Project', 'Full cloud transition', 50000.00);
INSERT INTO projects (project_title, description_text, budget_amount) VALUES ('Frontend Redesign', 'Update UI components', 25000.00);

INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Schema Cleanup', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Data Migration', 2);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (2, 'Login Page Styling', 1);

INSERT INTO task_comments (task_id, user_id, comment_content) VALUES (1, 1, 'Cleaning up tables...');
INSERT INTO task_comments (task_id, user_id, comment_content) VALUES (1, 2, 'Migration started.');

ALTER TABLE users_auth ADD COLUMN nickname VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_one', 'test1@corp.com', 'hash_val_3');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_two', 'test2@corp.com', 'hash_val_4');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_three', 'test3@corp.com', 'hash_val_5');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_four', 'test4@corp.com', 'hash_val_6');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_five', 'test5@corp.com', 'hash_val_7');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_six', 'test6@corp.com', 'hash_val_8');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_seven', 'test7@corp.com', 'hash_val_9');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_eight', 'test8@corp.com', 'hash_val_10');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_nine', 'test9@corp.com', 'hash_val_11');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('tester_ten', 'test10@corp.com', 'hash_val_12');

INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 4', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 5', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 6', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 7', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 8', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 9', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 10', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 11', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 12', 3);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Task 13', 3);

ALTER TABLE users_auth ADD COLUMN preferred_lang VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN category_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_level INT DEFAULT 1;

UPDATE users_auth SET nickname = username WHERE nickname IS NULL;
UPDATE projects SET category_code = 'IT' WHERE category_code IS NULL;
UPDATE project_tasks SET difficulty_score = 5 WHERE difficulty_score = 1;
UPDATE task_comments SET reaction_count = 0 WHERE reaction_count IS NULL;
UPDATE project_members SET access_level = 2 WHERE access_level = 1;

ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN location_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO users_auth (username, email_address, password_hash) VALUES ('support_1', 'support1@corp.com', 'hash_val_13');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('support_2', 'support2@corp.com', 'hash_val_14');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('support_3', 'support3@corp.com', 'hash_val_15');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('support_4', 'support4@corp.com', 'hash_val_16');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('support_5', 'support5@corp.com', 'hash_val_17');

INSERT INTO projects (project_title, description_text, budget_amount) VALUES ('Cloud Infra', 'Migration to AWS', 75000.00);
INSERT INTO projects (project_title, description_text, budget_amount) VALUES ('Security Audit', 'Penetration testing', 30000.00);

ALTER TABLE users_auth ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_rank INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN subtask_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN last_access TIMESTAMP WITH TIME ZONE;

UPDATE users_auth SET office_code = 'HQ' WHERE office_code IS NULL;
UPDATE projects SET priority_rank = 1 WHERE priority_rank = 0;
UPDATE project_tasks SET subtask_count = 0 WHERE subtask_count IS NULL;
UPDATE task_comments SET edited_at = created_on WHERE edited_at IS NULL;
UPDATE project_members SET last_access = joined_date WHERE last_access IS NULL;

ALTER TABLE users_auth ADD COLUMN security_clearance INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INT;
ALTER TABLE task_comments ADD COLUMN sentiment_score INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN department_code VARCHAR(10);

INSERT INTO users_auth (username, email_address, password_hash) VALUES ('audit_user', 'audit@corp.com', 'hash_val_18');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('guest_user', 'guest@corp.com', 'hash_val_19');
INSERT INTO users_auth (username, email_address, password_hash) VALUES ('service_bot', 'bot@corp.com', 'hash_val_20');

ALTER TABLE users_auth ADD COLUMN login_attempts INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN compliance_level INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachments_count INT DEFAULT 0;
ALTER TABLE project_members ADD COLUMN internal_id VARCHAR(20);

UPDATE users_auth SET login_attempts = 0 WHERE login_attempts IS NULL;
UPDATE projects SET compliance_level = 1 WHERE compliance_level = 0;
UPDATE project_tasks SET status_code = 'OPEN' WHERE status_code IS NULL;
UPDATE task_comments SET attachments_count = 0 WHERE attachments_count IS NULL;
UPDATE project_members SET internal_id = CAST(membership_id AS VARCHAR) WHERE internal_id IS NULL;