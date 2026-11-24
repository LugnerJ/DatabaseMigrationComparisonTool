DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    website_url VARCHAR(512),
    contact_email VARCHAR(255)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    owner_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    name VARCHAR(255) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    milestone_id INTEGER REFERENCES project_milestones(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    member_id INTEGER REFERENCES project_members(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organizations TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON organizations TO developer_role;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO organizations (name, contact_email) VALUES ('Global Tech Solutions', 'contact@gts.com');
INSERT INTO users (org_id, username, email, first_name, last_name) VALUES (1, 'admin_user', 'admin@gts.com', 'System', 'Admin');
INSERT INTO projects (org_id, owner_id, title, description, budget, status) VALUES (1, 1, 'Migration Alpha', 'System infrastructure migration', 50000.00, 'in-progress');
INSERT INTO project_milestones (project_id, name, due_date) VALUES (1, 'Database Schema', '2024-12-31');
INSERT INTO project_tasks (project_id, milestone_id, title, status) VALUES (1, 1, 'Initial Cleanup', 'in-progress');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration phase now.');
INSERT INTO project_assignments (task_id, member_id) VALUES (1, 1);
INSERT INTO organizations (name, contact_email) VALUES ('Data Stream Inc', 'info@datastream.io');
INSERT INTO users (org_id, username, email, first_name, last_name) VALUES (2, 'dev_user', 'dev@datastream.io', 'John', 'Doe');
INSERT INTO projects (org_id, owner_id, title, description, budget, status) VALUES (2, 2, 'Cloud Sync', 'Syncing local data to cloud', 25000.00, 'planning');
INSERT INTO project_milestones (project_id, name, due_date) VALUES (2, 'Alpha Sync', '2025-01-15');
INSERT INTO project_tasks (project_id, milestone_id, title, status) VALUES (2, 2, 'Unit Testing', 'pending');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Backend Developer');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Reviewing requirements for unit tests.');
INSERT INTO project_assignments (task_id, member_id) VALUES (2, 2);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority INTEGER;
ALTER TABLE organizations ADD COLUMN region VARCHAR(100);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER DEFAULT 100;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE organizations ADD COLUMN vat_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE users ADD COLUMN security_clearance INTEGER;
ALTER TABLE organizations ADD COLUMN fiscal_year_end VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);