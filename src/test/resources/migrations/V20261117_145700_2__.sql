DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS users;

DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_editor;
DROP USER IF EXISTS app_user_viewer;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(1000)
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(200) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    billing_tier VARCHAR(50) DEFAULT 'basic'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    deadline DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;

GRANT SELECT, INSERT, UPDATE ON projects TO app_user_editor;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_editor;
GRANT SELECT ON users TO app_user_editor;
GRANT SELECT ON organizations TO app_user_editor;
GRANT SELECT ON project_members TO app_user_editor;

GRANT SELECT ON users TO app_user_viewer;
GRANT SELECT ON organizations TO app_user_viewer;
GRANT SELECT ON projects TO app_user_viewer;
GRANT SELECT ON project_members TO app_user_viewer;
GRANT SELECT ON project_tasks TO app_user_viewer;

INSERT INTO users (username, email, profile_data) VALUES ('admin_user', 'admin@corp.com', 'System Administrator Account');
INSERT INTO organizations (org_name, billing_tier) VALUES ('Global Tech Solutions', 'enterprise');
INSERT INTO projects (org_id, project_name, description, budget) VALUES (1, 'Cloud Migration', 'Migrating legacy servers to cloud infrastructure', 50000.00);

INSERT INTO project_tasks (project_id, title, details, priority, estimated_hours) VALUES (1, 'Audit legacy code', 'Perform a full security audit of existing base', 1, 40);
INSERT INTO project_tasks (project_id, title, details, priority, estimated_hours) VALUES (1, 'Configure VPC', 'Set up secure network perimeters', 1, 20);
INSERT INTO project_tasks (project_id, title, details, priority, estimated_hours) VALUES (1, 'Migrate Databases', 'Move SQL data to RDS', 2, 80);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN last_review_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN address VARCHAR(500);
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(50);

INSERT INTO users (username, email, department, phone_number) VALUES ('dev_user', 'dev@corp.com', 'Engineering', '555-0101');
INSERT INTO users (username, email, department, phone_number) VALUES ('view_user', 'view@corp.com', 'Management', '555-0102');

UPDATE projects SET owner_id = 1, last_review_date = CURRENT_TIMESTAMP WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET category = 'Security', due_date = CURRENT_TIMESTAMP + INTERVAL '30 days' WHERE title = 'Audit legacy code';
UPDATE project_tasks SET category = 'Network', due_date = CURRENT_TIMESTAMP + INTERVAL '15 days' WHERE title = 'Configure VPC';
UPDATE project_tasks SET category = 'Database', due_date = CURRENT_TIMESTAMP + INTERVAL '60 days' WHERE title = 'Migrate Databases';

INSERT INTO project_members (project_id, user_id, role, permissions_level) VALUES (1, 2, 'Developer', 'ReadWrite');
INSERT INTO project_members (project_id, user_id, role, permissions_level) VALUES (1, 3, 'Auditor', 'ReadOnly');

ALTER TABLE organizations ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN country_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);

UPDATE organizations SET is_verified = TRUE, country_code = 'US' WHERE org_name = 'Global Tech Solutions';
UPDATE projects SET is_public = TRUE, external_link = 'https://portal.corp.com/projects/1' WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET tags = 'high-priority, security' WHERE title = 'Audit legacy code';
UPDATE project_tasks SET tags = 'network, setup' WHERE title = 'Configure VPC';
UPDATE project_tasks SET tags = 'db, migration' WHERE title = 'Migrate Databases';

ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);

UPDATE users SET preferred_language = 'en', theme_preference = 'dark' WHERE username = 'admin_user';
UPDATE users SET preferred_language = 'en', theme_preference = 'light' WHERE username = 'dev_user';
UPDATE users SET preferred_language = 'en', theme_preference = 'light' WHERE username = 'view_user';

ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
UPDATE project_tasks SET created_by = 1;

ALTER TABLE projects ADD COLUMN color_code VARCHAR(7);
UPDATE projects SET color_code = '#FF5733';