DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_system(user_id),
    priority_level INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);
INSERT INTO users_system (username, email, access_level) VALUES ('admin_manager', 'manager@corp.local', 10);
INSERT INTO users_system (username, email, access_level) VALUES ('dev_junior', 'dev@corp.local', 5);
INSERT INTO projects (project_name, description, budget, status) VALUES ('Alpha Infrastructure', 'Cloud migration project', 50000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Beta Frontend', 'Refactor of web portal', 25000.00, 'planned');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Lead Manager');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 2, 'Senior Developer');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, estimated_hours) VALUES (1, 'Database migration', 2, 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, estimated_hours) VALUES (1, 'IAM configuration', 1, 2, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, estimated_hours) VALUES (2, 'Design mockups', 2, 3, 15);
GRANT SELECT, INSERT, UPDATE ON users_system TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON users_system TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users_system(user_id);
INSERT INTO users_system (username, email, access_level, phone_number) VALUES ('tester_one', 'test1@corp.local', 2, '555-0101');
INSERT INTO users_system (username, email, access_level, phone_number) VALUES ('tester_two', 'test2@corp.local', 2, '555-0102');
INSERT INTO projects (project_name, description, budget, department, internal_code) VALUES ('Gamma Security', 'Penetration testing', 10000.00, 'Security', 'SEC-001');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, difficulty_rating) VALUES (3, 'Log review', 1, 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, difficulty_rating) VALUES (3, 'Compliance report', 2, 2, 8);
UPDATE project_tasks SET estimated_hours = 10 WHERE task_name = 'Log review';
UPDATE project_tasks SET estimated_hours = 30 WHERE task_name = 'Compliance report';
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Infrastructure';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE users_system ADD COLUMN time_zone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50) DEFAULT 'none';
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20) DEFAULT 'full-time';
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocked_by INTEGER REFERENCES project_tasks(task_id);
INSERT INTO users_system (username, email, access_level, phone_number, preferred_language) VALUES ('hr_admin', 'hr@corp.local', 8, '555-9999', 'fr');
INSERT INTO projects (project_name, description, budget, department, internal_code, version_number) VALUES ('Internal Portal', 'Human resources system', 15000.00, 'HR', 'HR-001', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, difficulty_rating, tags) VALUES (4, 'Onboarding setup', 1, 2, 3, 'onboarding,hr');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, difficulty_rating, tags) VALUES (4, 'Payroll sync', 1, 1, 9, 'finance,payroll');
UPDATE users_system SET is_active = FALSE WHERE username = 'tester_one';
UPDATE project_tasks SET notes = 'Critical path' WHERE task_name = 'Payroll sync';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Onboarding setup';
ALTER TABLE users_system ADD COLUMN temp_token VARCHAR(100);
ALTER TABLE users_system ADD COLUMN token_expiry TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users_system(user_id);
ALTER TABLE project_tasks ADD COLUMN updated_by INTEGER REFERENCES users_system(user_id);
ALTER TABLE users_system ADD COLUMN email_notifications BOOLEAN DEFAULT TRUE;
ALTER TABLE users_system ADD COLUMN sms_notifications BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(50);
INSERT INTO users_system (username, email, access_level, preferred_language, email_notifications) VALUES ('audit_user', 'audit@corp.local', 1, 'en', FALSE);
INSERT INTO projects (project_name, description, budget, internal_code, public_facing) VALUES ('Auditor Task', 'Compliance review', 0.00, 'AUD-001', FALSE);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level, tags) VALUES (5, 'Daily sync', 1, 3, 'audit');
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Daily sync';
UPDATE projects SET status = 'active' WHERE project_name = 'Beta Frontend';
UPDATE users_system SET access_level = 2 WHERE username = 'dev_junior';
UPDATE project_members SET vacation_status = TRUE WHERE role_title = 'Senior Developer';
UPDATE project_tasks SET notes = 'Reviewed' WHERE difficulty_rating > 7;
INSERT INTO projects (project_name, description, budget, internal_code) VALUES ('Legacy Support', 'Maintain old servers', 5000.00, 'LEG-001');
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority_level) VALUES (6, 'Patching', 2, 2);
UPDATE projects SET status = 'suspended' WHERE project_name = 'Legacy Support';
UPDATE users_system SET is_active = TRUE WHERE username = 'tester_one';
UPDATE project_members SET contract_type = 'contractor' WHERE user_id = 2;
UPDATE project_tasks SET priority_level = 5 WHERE priority_level < 1;
UPDATE projects SET budget = 30000.00 WHERE project_name = 'Beta Frontend';
UPDATE project_tasks SET actual_hours = 5 WHERE task_name = 'Onboarding setup';
UPDATE users_system SET time_zone = 'PST' WHERE username = 'dev_junior';
UPDATE projects SET department = 'IT' WHERE department IS NULL;
UPDATE project_members SET security_clearance = 'level-1' WHERE user_id = 1;
UPDATE project_tasks SET tags = 'maintenance' WHERE task_name = 'Patching';
INSERT INTO users_system (username, email, access_level, preferred_language) VALUES ('intern_a', 'intern@corp.local', 0, 'en');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (2, 3, 'Intern');
UPDATE users_system SET email_notifications = TRUE WHERE username = 'intern_a';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Patching';
UPDATE projects SET status = 'completed' WHERE project_name = 'Gamma Security';
UPDATE project_tasks SET difficulty_rating = 1 WHERE difficulty_rating IS NULL;
UPDATE project_tasks SET is_billable = FALSE WHERE is_completed = TRUE;
UPDATE projects SET version_number = 2 WHERE project_name = 'Beta Frontend';
UPDATE users_system SET access_level = 3 WHERE username = 'tester_two';
UPDATE project_members SET vacation_status = FALSE WHERE user_id = 2;
UPDATE project_tasks SET notes = 'Urgent update' WHERE priority_level = 1;
UPDATE projects SET public_facing = TRUE WHERE project_name = 'Internal Portal';
UPDATE project_tasks SET tags = 'hr' WHERE task_name = 'Payroll sync';
UPDATE users_system SET phone_number = '555-0000' WHERE phone_number IS NULL;
UPDATE project_tasks SET is_completed = FALSE WHERE is_completed IS NULL;
UPDATE project_members SET security_clearance = 'none' WHERE security_clearance IS NULL;
UPDATE projects SET archive_flag = FALSE WHERE archive_flag IS NULL;
UPDATE project_tasks SET priority_level = 3 WHERE priority_level IS NULL;
UPDATE project_tasks SET is_billable = TRUE WHERE is_billable IS NULL;
UPDATE project_members SET contract_type = 'part-time' WHERE contract_type IS NULL;
UPDATE users_system SET email_notifications = TRUE WHERE email_notifications IS NULL;
UPDATE users_system SET sms_notifications = FALSE WHERE sms_notifications IS NULL;
UPDATE projects SET public_facing = FALSE WHERE public_facing IS NULL;
UPDATE project_members SET vacation_status = FALSE WHERE vacation_status IS NULL;
UPDATE project_tasks SET tags = 'none' WHERE tags IS NULL;