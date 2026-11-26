DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department_id INTEGER,
    employee_code VARCHAR(20)
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    avatar_url VARCHAR(255),
    preferences TEXT,
    social_links TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER,
    client_name VARCHAR(150),
    internal_ref_code VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    task_type VARCHAR(50),
    milestone_flag BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_description VARCHAR(100),
    assigned_date TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2),
    contract_start DATE,
    contract_end DATE,
    allocation_percentage INTEGER,
    department_notes TEXT
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_admin;

GRANT SELECT ON users TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_tasks TO app_user;

ALTER TABLE users ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE users ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(50);

INSERT INTO users (user_id, username, email, created_at) VALUES (1, 'admin_user', 'admin@corp.com', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, project_name, start_date) VALUES (101, 'Data Migration Alpha', '2023-01-01');

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 101;
UPDATE users SET is_active = TRUE WHERE user_id = 1;

INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1001, 101, 'Setup Database');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1002, 101, 'Import Schemas');

UPDATE project_tasks SET status = 'COMPLETED' WHERE task_id = 1001;

INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (1, 1, 'System Administrator');

ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN organization_unit VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN region_code VARCHAR(10);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(100);

DELETE FROM project_tasks WHERE task_id = 1002;

UPDATE users SET department_id = 10 WHERE username = 'admin_user';

INSERT INTO project_assignments (assignment_id, project_id, user_id, role_description) VALUES (500, 101, 1, 'Lead Architect');

ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;

INSERT INTO projects (project_id, project_name) VALUES (102, 'Beta Phase');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (1003, 102, 'Review Code');

UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1003;
UPDATE projects SET budget = 50000.00 WHERE project_id = 102;
UPDATE user_profiles SET city = 'New York' WHERE user_id = 1;

INSERT INTO users (user_id, username, email, created_at) VALUES (2, 'guest_user', 'guest@corp.com', CURRENT_TIMESTAMP);
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (2, 2, 'Temporary Consultant');

UPDATE users SET is_active = FALSE WHERE username = 'guest_user';

ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;

UPDATE projects SET archive_flag = TRUE WHERE project_id = 101;

INSERT INTO projects (project_id, project_name) VALUES (103, 'Gamma Pilot');

UPDATE projects SET status = 'PLANNED' WHERE project_id = 103;

ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;

UPDATE project_assignments SET active_flag = FALSE WHERE assignment_id = 500;

COMMIT;