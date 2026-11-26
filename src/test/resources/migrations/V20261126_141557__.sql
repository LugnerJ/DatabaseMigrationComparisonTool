DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_members;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS auditor_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(200),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organization_members (
    member_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_metadata (
    meta_id SERIAL PRIMARY KEY,
    task_id INTEGER UNIQUE REFERENCES tasks(task_id),
    tags TEXT[],
    effort_estimate INTEGER,
    internal_ref_id VARCHAR(100)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_metadata TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO service_app;

GRANT SELECT ON TABLE organizations TO auditor_user;
GRANT SELECT ON TABLE users TO auditor_user;
GRANT SELECT ON TABLE user_profiles TO auditor_user;
GRANT SELECT ON TABLE organization_members TO auditor_user;
GRANT SELECT ON TABLE projects TO auditor_user;
GRANT SELECT ON TABLE tasks TO auditor_user;
GRANT SELECT ON TABLE task_metadata TO auditor_user;
GRANT SELECT ON TABLE task_comments TO auditor_user;
GRANT SELECT ON TABLE project_assignments TO auditor_user;

INSERT INTO organizations (name) VALUES ('Global Tech Solutions'), ('Innovative Media Group'), ('Enterprise Data Core');
INSERT INTO users (username, email) VALUES ('admin_01', 'admin@example.com'), ('dev_alice', 'alice@example.com'), ('dev_bob', 'bob@example.com');
INSERT INTO projects (org_id, name, budget) VALUES (1, 'Cloud Migration', 50000.00), (2, 'Brand Rehaul', 25000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Setup Database Cluster', 1), (1, 'Configure Load Balancers', 2), (2, 'Update Logo Assets', 1);
INSERT INTO task_metadata (task_id, tags, effort_estimate) VALUES (1, ARRAY['infra', 'high-priority'], 40), (2, ARRAY['networking', 'urgent'], 20);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Starting initial configuration'), (2, 3, 'Waiting for hardware specs');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2), (1, 3), (2, 2);
INSERT INTO user_profiles (user_id, bio, location) VALUES (1, 'Lead Administrator', 'New York'), (2, 'Senior Developer', 'London');
INSERT INTO organization_members (org_id, user_id, role) VALUES (1, 1, 'owner'), (1, 2, 'member'), (2, 3, 'member');

ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN status VARCHAR(20) DEFAULT 'open';
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(100);
ALTER TABLE organizations ADD COLUMN region VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE task_metadata ADD COLUMN version_number INTEGER DEFAULT 1;