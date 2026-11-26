DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    user_rank INTEGER DEFAULT 1,
    biography TEXT,
    preferred_language VARCHAR(5),
    timezone VARCHAR(50)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_date DATE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(100),
    address_line2 VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    social_security_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority INTEGER,
    client_name VARCHAR(100),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1),
    status VARCHAR(20),
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

ALTER TABLE users ADD COLUMN department_code VARCHAR(10);
ALTER TABLE users ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE projects ADD COLUMN internal_ref_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(30);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.local');
INSERT INTO projects (project_name, budget, status) VALUES ('Initial Infrastructure', 50000.00, 'PLANNING');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Server Setup', 40.0);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@company.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Developer');

INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@company.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Jane', 'Smith');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 3, 'Developer');

INSERT INTO projects (project_name, budget, status) VALUES ('Data Migration', 25000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Data Cleansing', 120.5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Mapping', 80.0);

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'DBA');

INSERT INTO users (username, email) VALUES ('guest_user', 'guest@company.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Temporary', 'User');

UPDATE users SET department_code = 'IT' WHERE username = 'admin_user';
UPDATE users SET department_code = 'DEV' WHERE username = 'dev_one';
UPDATE users SET department_code = 'DEV' WHERE username = 'dev_two';
UPDATE projects SET internal_ref_code = 'PROJ-001' WHERE project_id = 1;
UPDATE projects SET internal_ref_code = 'PROJ-002' WHERE project_id = 2;
UPDATE project_tasks SET task_category = 'NETWORK' WHERE task_name = 'Server Setup';
UPDATE project_tasks SET task_category = 'DBA' WHERE task_name = 'Data Cleansing';
UPDATE project_tasks SET task_category = 'DBA' WHERE task_name = 'Mapping';

INSERT INTO projects (project_name, budget, status) VALUES ('AI Research', 150000.00, 'RESEARCH');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (3, 'Model Training', 500.0);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'Researcher');

ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO users (username, email) VALUES ('qa_tester', 'qa@company.local');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Quality', 'Assurance');

UPDATE projects SET is_confidential = TRUE WHERE project_name = 'AI Research';
UPDATE project_tasks SET status = 'COMPLETED' WHERE task_name = 'Server Setup';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;

SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM projects;
SELECT * FROM users WHERE is_active = TRUE;