DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(20),
    manager_id INT REFERENCES users_system(user_id)
);

CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INT UNIQUE REFERENCES projects(project_id),
    description TEXT,
    documentation_url VARCHAR(500),
    risk_score INT,
    security_level VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority_level INT,
    estimated_hours INT,
    deadline TIMESTAMP
);

CREATE TABLE audit_trails (
    audit_id SERIAL PRIMARY KEY,
    target_table VARCHAR(50),
    action_type VARCHAR(20),
    performed_by VARCHAR(100),
    timestamp_entry TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    member_id INT REFERENCES project_members(member_id),
    status VARCHAR(50),
    comments TEXT
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    log_entry TEXT,
    severity_level VARCHAR(20),
    reported_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_app_user;

INSERT INTO users_system (username, email, preferences) VALUES ('admin_user', 'admin@corp.internal', '{"theme": "dark"}');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Infrastructure Migration', 50000.00, '2023-01-01');

INSERT INTO audit_trails (target_table, action_type, performed_by, details) VALUES ('projects', 'CREATE', 'admin_user', 'Initial creation of migration project');

INSERT INTO project_details (project_id, description, risk_score, security_level) VALUES (1, 'Full database migration for enterprise systems', 5, 'HIGH');

INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours) VALUES (1, 'Schema Validation', 1, 40);

INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Validation started successfully', 'INFO');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');

INSERT INTO task_assignments (task_id, member_id, status, comments) VALUES (1, 1, 'IN_PROGRESS', 'Checking constraints');

INSERT INTO audit_trails (target_table, action_type, performed_by, details) VALUES ('task_assignments', 'INSERT', 'admin_user', 'Assigned task to lead architect');

INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Security check passed', 'INFO');

INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Resource allocation confirmed', 'INFO');

ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN region VARCHAR(50) DEFAULT 'EMEA';

ALTER TABLE project_tasks ADD COLUMN created_by_user_id INT REFERENCES users_system(user_id);

ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(30);

ALTER TABLE audit_trails ADD COLUMN ip_address VARCHAR(45);

ALTER TABLE project_details ADD COLUMN internal_contact VARCHAR(100);

ALTER TABLE project_members ADD COLUMN availability_percent INT;

ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);

ALTER TABLE task_assignments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE projects SET budget = budget + 5000.00 WHERE project_name = 'Infrastructure Migration';

UPDATE project_details SET risk_score = 6 WHERE project_id = 1;

UPDATE project_tasks SET estimated_hours = 45 WHERE task_title = 'Schema Validation';

UPDATE users_system SET account_status = 'verified' WHERE username = 'admin_user';

UPDATE project_members SET availability_percent = 100 WHERE role_name = 'Lead Architect';

UPDATE project_logs SET severity_level = 'WARNING' WHERE log_entry LIKE '%security%';

UPDATE task_assignments SET status = 'COMPLETED' WHERE status = 'IN_PROGRESS';

UPDATE audit_trails SET action_type = 'UPDATE' WHERE action_type = 'INSERT';

ALTER TABLE projects ADD COLUMN last_updated_by INT REFERENCES users_system(user_id);

ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);

ALTER TABLE project_details ADD COLUMN category VARCHAR(50);

ALTER TABLE users_system ADD COLUMN department_id INT;

ALTER TABLE project_members ADD COLUMN external_id VARCHAR(100);

ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(20);

ALTER TABLE task_assignments ADD COLUMN completion_date DATE;

ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);

INSERT INTO audit_trails (target_table, action_type, performed_by, details) VALUES ('schema', 'ALTER', 'admin_user', 'Added extra columns for tracking');

INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Final migration cleanup initiated', 'INFO');

INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours) VALUES (1, 'Post-migration monitoring', 2, 20);

INSERT INTO task_assignments (task_id, member_id, status, comments) VALUES (2, 1, 'PENDING', 'Monitoring to begin after deployment');

INSERT INTO users_system (username, email, preferences) VALUES ('guest_auditor', 'auditor@corp.internal', '{"theme": "light"}');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Auditor');

INSERT INTO audit_trails (target_table, action_type, performed_by, details) VALUES ('users_system', 'INSERT', 'admin_user', 'Created new guest user account');

UPDATE projects SET is_active = FALSE WHERE project_name = 'Maintenance Project';

UPDATE project_tasks SET priority_level = 3 WHERE priority_level = 1;

UPDATE users_system SET phone_number = '555-0101' WHERE username = 'admin_user';

UPDATE project_details SET category = 'Systems' WHERE project_id = 1;

UPDATE project_members SET external_id = 'EXT-001' WHERE member_id = 1;

UPDATE project_logs SET error_code = 'SUCCESS' WHERE severity_level = 'INFO';

UPDATE task_assignments SET completion_date = CURRENT_DATE WHERE status = 'COMPLETED';

UPDATE audit_trails SET ip_address = '127.0.0.1' WHERE session_id IS NULL;

INSERT INTO audit_trails (target_table, action_type, performed_by, details) VALUES ('project_logs', 'INSERT', 'admin_user', 'Final migration log appended');

INSERT INTO project_logs (project_id, log_entry, severity_level) VALUES (1, 'Schema migration migration process closed', 'INFO');

ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);

ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;

ALTER TABLE project_details ADD COLUMN tags TEXT;

ALTER TABLE users_system ADD COLUMN address_info TEXT;

ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);

ALTER TABLE project_logs ADD COLUMN machine_id VARCHAR(50);

ALTER TABLE task_assignments ADD COLUMN review_count INT;

ALTER TABLE audit_trails ADD COLUMN module_id VARCHAR(50);

UPDATE projects SET environment_type = 'PRODUCTION' WHERE project_id = 1;

UPDATE project_tasks SET is_critical = TRUE WHERE priority_level > 2;

UPDATE project_details SET tags = 'infrastructure,migration,db' WHERE project_id = 1;

UPDATE users_system SET address_info = '123 Enterprise Way' WHERE username = 'admin_user';

UPDATE project_members SET shift_pattern = '9-5' WHERE member_id = 1;

UPDATE project_logs SET machine_id = 'SRV-001' WHERE log_entry LIKE '%migration%';

UPDATE task_assignments SET review_count = 1 WHERE status = 'COMPLETED';

UPDATE audit_trails SET module_id = 'AUTH_MGT' WHERE target_table = 'users_system';

INSERT INTO audit_trails (target_table, action_type, performed_by, details) VALUES ('all', 'FINALIZE', 'admin_user', 'Migration script version 1.0.0 completed');