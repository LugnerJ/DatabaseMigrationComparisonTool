DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    revenue_bracket INTEGER
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES organization_departments(dept_id),
    project_name VARCHAR(255),
    start_date DATE,
    estimated_end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_admin;

GRANT SELECT, UPDATE ON TABLE projects TO project_manager;
GRANT SELECT, UPDATE ON TABLE project_tasks TO project_manager;
GRANT SELECT ON TABLE organization_departments TO project_manager;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN failed_attempts INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE organizations ADD COLUMN foundation_year INTEGER;
ALTER TABLE organization_departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@org.com');
INSERT INTO organizations (org_name, industry) VALUES ('Global Tech', 'Software');
INSERT INTO organization_departments (org_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO projects (dept_id, project_name) VALUES (1, 'Database Migration');

INSERT INTO users (username, email) VALUES ('pm_user', 'pm@org.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Project', 'Manager');
INSERT INTO projects (dept_id, project_name) VALUES (1, 'Infrastructure Upgrade');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initial Schema Audit', 'Pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Backup', 'Completed');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'Firewall Config', 'In Progress');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET project_status = 'Active' WHERE project_name = 'Database Migration';
UPDATE project_tasks SET status = 'Archived' WHERE task_name = 'Data Backup';

COMMIT;