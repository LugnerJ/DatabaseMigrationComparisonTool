DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS profiles;
DROP ROLE IF EXISTS app_user_role;
DROP ROLE IF EXISTS web_app_user;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50) UNIQUE
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    last_login TIMESTAMP,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    profile_id INTEGER REFERENCES profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES profiles(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_user_role;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON profiles TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;

CREATE ROLE web_app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT app_user_role TO web_app_user;

INSERT INTO organizations (name, industry, tax_id) VALUES ('Global Tech', 'Software', 'TX-9988');
INSERT INTO profiles (username, email, first_name, last_name) VALUES ('jdoe', 'jdoe@example.com', 'John', 'Doe');
INSERT INTO projects (id, org_id, title, budget, status) VALUES (1, 1, 'Cloud Migration', 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Setup', 20);

CREATE INDEX idx_org_name ON organizations(name);
CREATE INDEX idx_profile_email ON profiles(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_member_project ON project_members(project_id);

ALTER TABLE organizations ADD COLUMN region VARCHAR(100);
ALTER TABLE organizations ADD COLUMN head_count INTEGER;
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(500);
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(20);

ALTER TABLE profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE profiles ADD COLUMN preferred_language VARCHAR(10);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN repo_url TEXT;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;

UPDATE organizations SET region = 'North America' WHERE name = 'Global Tech';
UPDATE profiles SET phone_number = '555-0101' WHERE username = 'jdoe';
UPDATE projects SET version_tag = 'v1.0.0' WHERE title = 'Cloud Migration';
UPDATE project_tasks SET priority_label = 'High' WHERE task_name = 'Database Setup';

CREATE INDEX idx_org_region ON organizations(region);
CREATE INDEX idx_profile_city ON profiles(city);
CREATE INDEX idx_projects_version ON projects(version_tag);
CREATE INDEX idx_tasks_priority ON project_tasks(priority_label);
CREATE INDEX idx_member_role ON project_members(role);

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE profiles ALTER COLUMN account_status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE organizations ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN is_lead SET DEFAULT FALSE;

COMMENT ON TABLE organizations IS 'Main table for corporate entities';
COMMENT ON TABLE profiles IS 'User personal information and credentials';
COMMENT ON TABLE projects IS 'Internal project management data';
COMMENT ON TABLE project_tasks IS 'Task breakdown for individual projects';
COMMENT ON TABLE project_members IS 'Link table for project assignments';

VACUUM ANALYZE organizations;
VACUUM ANALYZE profiles;
VACUUM ANALYZE projects;
VACUUM ANALYZE project_members;
VACUUM ANALYZE project_tasks;