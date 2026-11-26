DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_event VARCHAR(255),
    performed_by VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON audit_logs TO auditor_user;
GRANT SELECT ON users TO auditor_user;

INSERT INTO users (username, email, department) VALUES ('admin', 'admin@corp.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('dev_lead', 'lead@corp.com', 'Engineering');
INSERT INTO projects (project_name, manager_id, budget) VALUES ('Migration Alpha', 1, 50000.00);
INSERT INTO projects (project_name, manager_id, budget) VALUES ('Beta Integration', 2, 75000.00);
INSERT INTO tasks (project_id, task_name, priority, status) VALUES (1, 'Initial Schema Setup', 5, 'in_progress');
INSERT INTO tasks (project_id, task_name, priority, status) VALUES (1, 'Security Audit', 4, 'pending');
INSERT INTO tasks (project_id, task_name, priority, status) VALUES (2, 'API Endpoint Creation', 3, 'pending');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Schema creation complete', 'system');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Roles assigned', 'admin');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE projects SET description = 'Main database migration' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET status = 'completed' WHERE task_name = 'Initial Schema Setup';
UPDATE project_assignments SET role_name = 'Owner' WHERE role_name = 'Project Manager';

INSERT INTO users (username, email, department) SELECT username || '_copy', email, department FROM users WHERE username = 'admin';
INSERT INTO audit_logs (log_event, performed_by) SELECT 'Mass user import', username FROM users WHERE username = 'admin_copy';

ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE tasks SET complexity_score = 10 WHERE priority > 3;
UPDATE projects SET is_active = TRUE WHERE budget > 10000;
UPDATE users SET employee_id = 'EMP001' WHERE username = 'admin';
UPDATE project_assignments SET is_primary = TRUE WHERE role_name = 'Owner';

INSERT INTO audit_logs (log_event, performed_by) VALUES ('Complexity metrics added', 'system');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Active flag initialized', 'system');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Employee IDs synced', 'admin');
INSERT INTO audit_logs (log_event, performed_by) VALUES ('Assignment hierarchy verified', 'admin');

INSERT INTO users (username, email, department) VALUES ('tester_1', 't1@test.org', 'QA');
INSERT INTO users (username, email, department) VALUES ('tester_2', 't2@test.org', 'QA');
INSERT INTO users (username, email, department) VALUES ('manager_1', 'm1@corp.org', 'Management');
INSERT INTO users (username, email, department) VALUES ('manager_2', 'm2@corp.org', 'Management');
INSERT INTO projects (project_name, manager_id, budget) VALUES ('Archival Logic', 3, 15000.00);
INSERT INTO tasks (project_id, task_name, priority, status) VALUES (3, 'Log Parsing', 2, 'pending');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Project Manager');

ALTER TABLE projects ADD COLUMN currency_code CHAR(3) DEFAULT 'USD';
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER DEFAULT 1;

UPDATE projects SET currency_code = 'EUR' WHERE budget > 50000;
UPDATE users SET office_location = 'HQ-Building-A';
UPDATE tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE audit_logs SET severity_level = 2 WHERE log_event LIKE '%import%';

INSERT INTO audit_logs (log_event, performed_by, severity_level) VALUES ('Secondary configuration update', 'system', 3);
INSERT INTO audit_logs (log_event, performed_by, severity_level) VALUES ('Final check passed', 'admin', 1);
INSERT INTO audit_logs (log_event, performed_by, severity_level) VALUES ('Cleanup scripts executed', 'system', 2);
INSERT INTO audit_logs (log_event, performed_by, severity_level) VALUES ('Cleanup scripts verified', 'admin', 1);

GRANT ALL PRIVILEGES ON TABLE users TO application_user;
GRANT ALL PRIVILEGES ON TABLE projects TO application_user;
GRANT ALL PRIVILEGES ON TABLE tasks TO application_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO application_user;
GRANT SELECT ON audit_logs TO application_user;

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM audit_logs;

UPDATE users SET status = 'inactive' WHERE username = 'tester_2';
DELETE FROM audit_logs WHERE log_event = 'Mass user import' AND severity_level = 1;

INSERT INTO audit_logs (log_event, performed_by, severity_level) VALUES ('Final system state migration finished', 'system', 5);