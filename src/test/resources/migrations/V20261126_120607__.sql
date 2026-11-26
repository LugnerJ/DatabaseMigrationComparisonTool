DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_memberships (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_id INTEGER REFERENCES roles(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
DROP USER IF EXISTS app_manager;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON roles TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO app_manager;
GRANT SELECT ON roles TO app_user;
GRANT SELECT ON users TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_memberships TO app_user;
INSERT INTO roles (role_name, description) VALUES ('Admin', 'Full access');
INSERT INTO roles (role_name, description) VALUES ('Editor', 'Can edit contents');
INSERT INTO roles (role_name, description) VALUES ('Viewer', 'Read only access');
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('project_lead', 'lead@example.com', 'Project Lead');
INSERT INTO projects (name, budget, start_date, status, manager_id) VALUES ('Global Alpha', 500000.00, '2023-01-01', 'Active', 1);
INSERT INTO projects (name, budget, start_date, status, manager_id) VALUES ('Regional Beta', 150000.00, '2023-06-01', 'Planning', 2);
INSERT INTO project_memberships (project_id, user_id, role_id, is_lead) VALUES (1, 1, 1, TRUE);
INSERT INTO project_memberships (project_id, user_id, role_id, is_lead) VALUES (2, 2, 2, TRUE);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE roles ADD COLUMN permission_level INTEGER;
UPDATE roles SET permission_level = 10 WHERE role_name = 'Admin';
UPDATE roles SET permission_level = 5 WHERE role_name = 'Editor';
UPDATE roles SET permission_level = 1 WHERE role_name = 'Viewer';
UPDATE projects SET priority = 1 WHERE name = 'Global Alpha';
UPDATE projects SET priority = 2 WHERE name = 'Regional Beta';
UPDATE projects SET category = 'Infrastructure' WHERE name = 'Global Alpha';
UPDATE projects SET category = 'Software' WHERE name = 'Regional Beta';
INSERT INTO users (username, email, full_name, bio) VALUES ('dev_one', 'dev1@example.com', 'Developer One', 'Expert in database migrations');
INSERT INTO users (username, email, full_name, bio) VALUES ('dev_two', 'dev2@example.com', 'Developer Two', 'Senior Backend Engineer');
INSERT INTO project_memberships (project_id, user_id, role_id) VALUES (1, 3, 2);
INSERT INTO project_memberships (project_id, user_id, role_id) VALUES (2, 4, 2);
INSERT INTO project_memberships (project_id, user_id, role_id) VALUES (1, 4, 3);
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE roles ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_memberships ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
UPDATE projects SET internal_code = 'GA-001', department = 'IT' WHERE name = 'Global Alpha';
UPDATE projects SET internal_code = 'RB-002', department = 'Engineering' WHERE name = 'Regional Beta';
INSERT INTO roles (role_name, description, permission_level) VALUES ('Auditor', 'Audit access only', 0);
INSERT INTO users (username, email, full_name) VALUES ('auditor_user', 'audit@example.com', 'System Auditor');
INSERT INTO project_memberships (project_id, user_id, role_id) VALUES (1, 5, 4);
ALTER TABLE project_memberships ADD COLUMN comments TEXT;
UPDATE project_memberships SET comments = 'Lead member' WHERE is_lead = TRUE;
UPDATE project_memberships SET comments = 'Standard team member' WHERE is_lead = FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
UPDATE users SET preferred_language = 'en';
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER REFERENCES users(id);
UPDATE projects SET created_by_user_id = 1;
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE roles ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_memberships ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN lock_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestones_enabled BOOLEAN DEFAULT TRUE;
INSERT INTO roles (role_name, description, permission_level) VALUES ('Guest', 'Limited access', 0);
INSERT INTO users (username, email, full_name) VALUES ('guest_user', 'guest@example.com', 'Public Guest');
ALTER TABLE project_memberships ADD COLUMN access_expiry_date DATE;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
UPDATE projects SET security_classification = 'Public' WHERE is_public = TRUE;
UPDATE projects SET security_classification = 'Private' WHERE is_public = FALSE;
ALTER TABLE users ADD COLUMN profile_image_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE roles ADD COLUMN role_color VARCHAR(7);
UPDATE roles SET role_color = '#FF0000' WHERE role_name = 'Admin';
UPDATE roles SET role_color = '#00FF00' WHERE role_name = 'Editor';
UPDATE roles SET role_color = '#0000FF' WHERE role_name = 'Viewer';
UPDATE roles SET role_color = '#808080' WHERE role_name = 'Auditor';
UPDATE roles SET role_color = '#CCCCCC' WHERE role_name = 'Guest';
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
UPDATE users SET timezone = 'UTC';
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
UPDATE projects SET jira_project_key = 'GA' WHERE name = 'Global Alpha';
UPDATE projects SET jira_project_key = 'RB' WHERE name = 'Regional Beta'