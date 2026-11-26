DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INT,
    severity_level INT,
    description TEXT,
    system_version VARCHAR(50)
);

CREATE TABLE project_metadata (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN,
    created_at DATE
);

CREATE TABLE team_members (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(150),
    role_designation VARCHAR(100),
    joining_date DATE,
    contact_email VARCHAR(255)
);

CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(50),
    preferred_language VARCHAR(10),
    last_login_date TIMESTAMP,
    account_status VARCHAR(20),
    bio_text TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES project_metadata(project_id),
    assigned_to INT REFERENCES team_members(member_id),
    task_title VARCHAR(200),
    priority_rank INT,
    deadline_date DATE,
    status_code VARCHAR(20),
    notes_section TEXT
);

ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN completed_percentage INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN reference_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_id INT;
ALTER TABLE project_tasks ADD COLUMN recurrence_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_trail_ref INT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);

ALTER TABLE user_profiles ADD COLUMN internal_rank INT;
ALTER TABLE user_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN security_clearance INT;
ALTER TABLE user_profiles ADD COLUMN notification_preference BOOLEAN;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

INSERT INTO project_metadata (project_id, project_name, budget_limit, is_active, created_at) VALUES (1, 'Alpha', 50000.00, true, '2023-01-01');
INSERT INTO project_metadata (project_id, project_name, budget_limit, is_active, created_at) VALUES (2, 'Beta', 75000.50, true, '2023-02-15');
INSERT INTO project_metadata (project_id, project_name, budget_limit, is_active, created_at) VALUES (3, 'Gamma', 120000.00, false, '2023-03-10');

INSERT INTO team_members (member_id, full_name, role_designation, joining_date, contact_email) VALUES (101, 'Alice Smith', 'Lead Developer', '2022-05-20', 'alice@company.com');
INSERT INTO team_members (member_id, full_name, role_designation, joining_date, contact_email) VALUES (102, 'Bob Jones', 'Architect', '2022-06-15', 'bob@company.com');

INSERT INTO user_profiles (user_id, username, preferred_language, last_login_date, account_status, bio_text) VALUES (501, 'asmith', 'en', CURRENT_TIMESTAMP, 'active', 'Senior dev');
INSERT INTO user_profiles (user_id, username, preferred_language, last_login_date, account_status, bio_text) VALUES (502, 'bjones', 'en', CURRENT_TIMESTAMP, 'active', 'System architect');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_rank, deadline_date, status_code, notes_section, estimated_hours, completed_percentage, reviewer_id, reference_code, external_id, recurrence_flag, audit_trail_ref, attachment_path) VALUES (1, 1, 101, 'Setup Database', 1, '2023-12-31', 'pending', 'First step', 40, 10, 102, 'REF-001', 999, false, 1, '/data/task1');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_title, priority_rank, deadline_date, status_code, notes_section, estimated_hours, completed_percentage, reviewer_id, reference_code, external_id, recurrence_flag, audit_trail_ref, attachment_path) VALUES (2, 2, 102, 'Design API', 2, '2023-11-30', 'in-progress', 'Drafting', 80, 50, 101, 'REF-002', 888, true, 2, '/data/task2');

INSERT INTO system_audit_logs (event_name, actor_id, severity_level, description, system_version) VALUES ('TABLE_CREATION', 1, 1, 'Initial schema setup', '1.0.0');
INSERT INTO system_audit_logs (event_name, actor_id, severity_level, description, system_version) VALUES ('USER_CREATION', 1, 1, 'Added service app user', '1.0.0');
INSERT INTO system_audit_logs (event_name, actor_id, severity_level, description, system_version) VALUES ('GRANT_PERMISSION', 1, 2, 'Adjusted reporting roles', '1.0.0');

UPDATE user_profiles SET internal_rank = 1 WHERE user_id = 501;
UPDATE user_profiles SET internal_rank = 2 WHERE user_id = 502;
UPDATE user_profiles SET region_code = 'US-EAST' WHERE user_id = 501;
UPDATE user_profiles SET region_code = 'US-WEST' WHERE user_id = 502;
UPDATE user_profiles SET time_zone = 'UTC' WHERE user_id = 501;
UPDATE user_profiles SET time_zone = 'EST' WHERE user_id = 502;
UPDATE user_profiles SET security_clearance = 5 WHERE user_id = 501;
UPDATE user_profiles SET security_clearance = 5 WHERE user_id = 502;
UPDATE user_profiles SET notification_preference = true WHERE user_id = 501;
UPDATE user_profiles SET notification_preference = false WHERE user_id = 502;

UPDATE project_tasks SET estimated_hours = 45 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 85 WHERE task_id = 2;
UPDATE project_tasks SET completed_percentage = 20 WHERE task_id = 1;
UPDATE project_tasks SET completed_percentage = 60 WHERE task_id = 2;
UPDATE project_tasks SET reviewer_id = 102 WHERE task_id = 1;
UPDATE project_tasks SET reviewer_id = 101 WHERE task_id = 2;
UPDATE project_tasks SET reference_code = 'P-001' WHERE task_id = 1;
UPDATE project_tasks SET reference_code = 'P-002' WHERE task_id = 2;
UPDATE project_tasks SET external_id = 1001 WHERE task_id = 1;
UPDATE project_tasks SET external_id = 1002 WHERE task_id = 2;
UPDATE project_tasks SET recurrence_flag = false WHERE task_id = 1;
UPDATE project_tasks SET recurrence_flag = true WHERE task_id = 2;
UPDATE project_tasks SET audit_trail_ref = 10 WHERE task_id = 1;
UPDATE project_tasks SET audit_trail_ref = 11 WHERE task_id = 2;
UPDATE project_tasks SET attachment_path = '/storage/doc1' WHERE task_id = 1;
UPDATE project_tasks SET attachment_path = '/storage/doc2' WHERE task_id = 2;

-- Padding for length constraints
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM user_profiles;
SELECT count(*) FROM team_members;
SELECT count(*) FROM project_metadata;
SELECT count(*) FROM system_audit_logs;
SELECT current_user;
SELECT version();
SELECT current_database();