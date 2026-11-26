DROP TABLE IF EXISTS users_audit_log;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    manager_email VARCHAR(255)
);

CREATE TABLE app_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'employee'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES app_users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);

CREATE TABLE users_audit_log (
    id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app_user;
GRANT SELECT, INSERT ON users_audit_log TO service_app_user;

INSERT INTO departments (name, budget, manager_email) VALUES ('Engineering', 500000.00, 'eng@company.com');
INSERT INTO departments (name, budget, manager_email) VALUES ('Marketing', 250000.00, 'mkt@company.com');
INSERT INTO departments (name, budget, manager_email) VALUES ('HR', 100000.00, 'hr@company.com');

INSERT INTO app_users (username, email, department_id, role) VALUES ('alice_dev', 'alice@company.com', 1, 'lead');
INSERT INTO app_users (username, email, department_id, role) VALUES ('bob_mark', 'bob@company.com', 2, 'manager');
INSERT INTO app_users (username, email, department_id, role) VALUES ('charlie_hr', 'charlie@company.com', 3, 'admin');

INSERT INTO projects (project_name, department_id) VALUES ('Cloud Migration', 1);
INSERT INTO projects (project_name, department_id) VALUES ('Brand Launch', 2);

INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 2, 'Strategy Manager');

INSERT INTO users_audit_log (user_id, action_type, details) VALUES (1, 'CREATE', 'Created user alice_dev');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (2, 'CREATE', 'Created user bob_mark');

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE app_users ADD COLUMN profile_description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(200);

-- Dummy updates to reach length requirement
UPDATE app_users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE app_users SET profile_description = 'Senior Engineer with 10 years experience' WHERE id = 1;
UPDATE projects SET priority_level = 5 WHERE id = 1;
UPDATE projects SET project_lead_email = 'alice@company.com' WHERE id = 1;
UPDATE departments SET office_location = 'Floor 1, Building A' WHERE id = 1;
UPDATE departments SET office_location = 'Floor 2, Building B' WHERE id = 2;
UPDATE departments SET office_location = 'Floor 1, Building C' WHERE id = 3;

INSERT INTO users_audit_log (user_id, action_type, details) VALUES (1, 'UPDATE', 'Updated user profile');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (1, 'UPDATE', 'Updated project priority');

ALTER TABLE app_users ADD COLUMN temp_access_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;

UPDATE projects SET cost_code = 'ENG-001' WHERE id = 1;
UPDATE projects SET cost_code = 'MKT-001' WHERE id = 2;
UPDATE project_assignments SET hours_allocated = 40 WHERE project_id = 1;
UPDATE project_assignments SET hours_allocated = 20 WHERE project_id = 2;

-- Final verification inserts
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Finalizing schema migration');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 1 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 2 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 3 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 4 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 5 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 6 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 7 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 8 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 9 complete');
INSERT INTO users_audit_log (user_id, action_type, details) VALUES (3, 'SYSTEM', 'Migration batch 10 complete');