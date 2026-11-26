DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    completed_date TIMESTAMP
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha', 'Initial Research', 50000.00, 'OPEN');
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER REFERENCES users(user_id);
ALTER TABLE project_memberships ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('mgr1', 'mgr1@corp.com');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Configure CI', 2, 5);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 2, 'DEVELOPER');
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 3, 'DEVELOPER');
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 4, 'MANAGER');
UPDATE projects SET budget = budget + 1000.00 WHERE status = 'OPEN';
ALTER TABLE project_tasks ADD COLUMN audit_info VARCHAR(500);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Finalize Spec', 3, 20);
UPDATE project_tasks SET audit_info = 'Review pending' WHERE priority < 2;
CREATE INDEX idx_membership_lookup ON project_memberships(project_id, user_id);
INSERT INTO users (username, email) VALUES ('qa1', 'qa1@corp.com');
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
UPDATE projects SET category = 'INTERNAL' WHERE name = 'Alpha';
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Audit', 1, 40);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_critical = TRUE WHERE priority = 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 5, 'QA');
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
UPDATE projects SET risk_level = 'LOW' WHERE budget < 100000;
ALTER TABLE projects ADD COLUMN department_code INTEGER;
UPDATE projects SET department_code = 101 WHERE name = 'Alpha';
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days';
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Training', 3, 8);
ALTER TABLE users ADD COLUMN nickname VARCHAR(30);
UPDATE users SET nickname = 'Boss' WHERE username = 'admin';
ALTER TABLE projects ADD COLUMN location_id INTEGER;
UPDATE projects SET location_id = 1 WHERE name = 'Alpha';
ALTER TABLE project_memberships ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
UPDATE project_memberships SET is_lead = TRUE WHERE user_id = 4;
ALTER TABLE project_tasks ADD COLUMN recurrence_interval VARCHAR(20);
UPDATE project_tasks SET recurrence_interval = 'MONTHLY' WHERE title = 'Security Audit';
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
UPDATE projects SET internal_code = 'A-001' WHERE name = 'Alpha';
ALTER TABLE users ADD COLUMN preferred_lang VARCHAR(5) DEFAULT 'en';
UPDATE users SET preferred_lang = 'fr' WHERE username = 'dev2';
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'PUBLIC';
UPDATE projects SET visibility_mode = 'PRIVATE' WHERE status = 'OPEN';
ALTER TABLE project_memberships ADD COLUMN access_level INTEGER DEFAULT 1;
UPDATE project_memberships SET access_level = 5 WHERE is_lead = TRUE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(100);
UPDATE projects SET tags = 'infrastructure,core' WHERE name = 'Alpha';
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
UPDATE project_tasks SET complexity_score = 5 WHERE priority = 1;
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
UPDATE users SET address_line1 = '123 Main St' WHERE username = 'admin';
ALTER TABLE project_memberships ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE project_memberships SET last_updated = CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
UPDATE project_tasks SET created_by_id = 1;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
UPDATE projects SET archive_flag = FALSE WHERE status = 'OPEN';
ALTER TABLE users ADD COLUMN department_id INTEGER;
UPDATE users SET department_id = 10;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
UPDATE projects SET project_lead_id = 4 WHERE name = 'Alpha';
ALTER TABLE project_tasks ADD COLUMN description_summary VARCHAR(1000);
UPDATE project_tasks SET description_summary = 'Standard task summary' WHERE project_id = 1;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
UPDATE users SET employment_type = 'FULL-TIME' WHERE username = 'admin';
ALTER TABLE project_memberships ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
UPDATE project_memberships SET notification_enabled = TRUE;
ALTER TABLE projects ADD COLUMN external_ref VARCHAR(50);
UPDATE projects SET external_ref = 'EXT-99' WHERE name = 'Alpha';
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20) DEFAULT 'TODO';
UPDATE project_tasks SET status_code = 'IN_PROGRESS' WHERE title = 'Setup DB';
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
UPDATE users SET emergency_contact = 'General Office';
ALTER TABLE projects ADD COLUMN validation_code VARCHAR(50);
UPDATE projects SET validation_code = 'VALID';
ALTER TABLE project_memberships ADD COLUMN reporting_line_id INTEGER;
UPDATE project_memberships SET reporting_line_id = 4;
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);
UPDATE project_tasks SET reference_link = 'https://docs.corp.com';
ALTER TABLE users ADD COLUMN middle_name VARCHAR(50);
UPDATE users SET middle_name = 'J';
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
UPDATE projects SET owner_group_id = 1;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10,2);
UPDATE project_tasks SET estimated_cost = 100.00;
ALTER TABLE project_memberships ADD COLUMN shift_pattern VARCHAR(20);
UPDATE project_memberships SET shift_pattern = 'DAY';
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE users ADD COLUMN access_key VARCHAR(64);
UPDATE users SET access_key = 'x8y9z0';
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(20);
UPDATE project_tasks SET flag_color = 'RED' WHERE is_critical = TRUE;
ALTER TABLE project_memberships ADD COLUMN hours_per_week INTEGER;
UPDATE project_memberships SET hours_per_week = 40;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
UPDATE projects SET fiscal_year = 2024;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN tags_list VARCHAR(255);
UPDATE project_tasks SET tags_list = 'urgent';
ALTER TABLE project_memberships ADD COLUMN cost_center_id INTEGER;
UPDATE project_memberships SET cost_center_id = 500;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
UPDATE projects SET maintenance_mode = FALSE;
ALTER TABLE users ADD COLUMN salary_band INTEGER;
UPDATE users SET salary_band = 1;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
UPDATE project_tasks SET sequence_order = 1;
ALTER TABLE project_memberships ADD COLUMN location_code VARCHAR(20);
UPDATE project_memberships SET location_code = 'HQ';
ALTER TABLE projects ADD COLUMN source_system VARCHAR(20);
UPDATE projects SET source_system = 'ERP';
ALTER TABLE users ADD COLUMN home_office BOOLEAN DEFAULT FALSE;
UPDATE users SET home_office = TRUE;
ALTER TABLE project_tasks ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET visibility_flag = TRUE;
ALTER TABLE project_memberships ADD COLUMN project_role_desc VARCHAR(255);
UPDATE project_memberships SET project_role_desc = 'Lead Developer';
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(20);
UPDATE projects SET contract_id = 'C-001';
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
UPDATE users SET clearance_level = 1;
ALTER TABLE project_tasks ADD COLUMN progress_pct INTEGER;
UPDATE project_tasks SET progress_pct = 0;
ALTER TABLE project_memberships ADD COLUMN work_from_home BOOLEAN DEFAULT FALSE;
UPDATE project_memberships SET work_from_home = TRUE;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
UPDATE projects SET phase_name = 'INITIATION';
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
UPDATE users SET login_attempts = 0;
ALTER TABLE project_tasks ADD COLUMN dependencies_list VARCHAR(500);
UPDATE project_tasks SET dependencies_list = '';
ALTER TABLE project_memberships ADD COLUMN training_status VARCHAR(20);
UPDATE project_memberships SET training_status = 'COMPLETED';
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
UPDATE projects SET target_market = 'INTERNAL';
ALTER TABLE users ADD COLUMN active_session_count INTEGER DEFAULT 0;
UPDATE users SET active_session_count = 0;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET review_required = FALSE;
ALTER TABLE project_memberships ADD COLUMN team_name VARCHAR(50);
UPDATE project_memberships SET team_name = 'CORE';
ALTER TABLE projects ADD COLUMN regulatory_body VARCHAR(50);
UPDATE projects SET regulatory_body = 'NONE';
ALTER TABLE users ADD COLUMN password_expiry_date DATE;
UPDATE users SET password_expiry_date = CURRENT_DATE + INTERVAL '90 days';
ALTER TABLE project_tasks ADD COLUMN approved_by_id INTEGER;
UPDATE project_tasks SET approved_by_id = 4;
ALTER TABLE project_memberships ADD COLUMN hourly_rate NUMERIC(10,2);
UPDATE project_memberships SET hourly_rate = 50.00;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
UPDATE projects SET client_id = 1;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
UPDATE users SET security_question = 'Pet name?';
ALTER TABLE project_tasks ADD COLUMN resolution_notes VARCHAR(1000);
UPDATE project_tasks SET resolution_notes = 'Pending';
ALTER TABLE project_memberships ADD COLUMN assigned_manager_id INTEGER;
UPDATE project_memberships SET assigned_manager_id = 4;
ALTER TABLE projects ADD COLUMN approval_date DATE;
UPDATE projects SET approval_date = CURRENT_DATE;
ALTER TABLE users ADD COLUMN security_answer_hash VARCHAR(255);
UPDATE users SET security_answer_hash = 'xyz';
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
UPDATE project_tasks SET task_category = 'DEVELOPMENT';
ALTER TABLE project_memberships ADD COLUMN task_access_type VARCHAR(20);
UPDATE project_memberships SET task_access_type = 'FULL';
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
UPDATE projects SET priority_rank = 1;
ALTER TABLE users ADD COLUMN profile_pic_url VARCHAR(500);
UPDATE users SET profile_pic_url = 'http://img.corp.com/user1';
ALTER TABLE project_tasks ADD COLUMN archive_status VARCHAR(20);
UPDATE project_tasks SET archive_status = 'ACTIVE';
ALTER TABLE project_memberships ADD COLUMN feedback_score INTEGER;
UPDATE project_memberships SET feedback_score = 5;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
UPDATE projects SET data_classification = 'CONFIDENTIAL'