DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    billing_email VARCHAR(255)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(id),
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(id),
    owner_id INTEGER REFERENCES users(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(500) NOT NULL,
    task_details TEXT,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON organizations TO app_user_read;
GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;

GRANT SELECT, INSERT, UPDATE ON organizations TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_write;

ALTER TABLE organizations ADD COLUMN meta_info TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO organizations (name, billing_email) VALUES ('Tech Corp', 'billing@techcorp.com');
INSERT INTO users (organization_id, username, email, is_admin) VALUES (1, 'admin_user', 'admin@techcorp.com', TRUE);
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (1, 1, 'Initial Setup', 'in-progress');
INSERT INTO project_tasks (project_id, task_name) VALUES (1, 'Database Migration');

INSERT INTO organizations (name, billing_email) VALUES ('Dev Solutions', 'info@devsol.com');
INSERT INTO users (organization_id, username, email) VALUES (2, 'dev_user', 'dev@devsol.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (2, 2, 'Research Phase', 'planning');
INSERT INTO project_tasks (project_id, task_name) VALUES (2, 'API Design');

INSERT INTO organizations (name, billing_email) VALUES ('Creative Agency', 'contact@creatives.com');
INSERT INTO users (organization_id, username, email) VALUES (3, 'creative_user', 'art@creatives.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (3, 3, 'Design Refresh', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (3, 'Wireframing');

INSERT INTO organizations (name, billing_email) VALUES ('Analytics Hub', 'admin@analytics.com');
INSERT INTO users (organization_id, username, email) VALUES (4, 'analyst_user', 'data@analytics.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (4, 4, 'Data Pipeline', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (4, 'Data Cleaning');

INSERT INTO organizations (name, billing_email) VALUES ('Security Inc', 'safety@security.com');
INSERT INTO users (organization_id, username, email) VALUES (5, 'sec_user', 'ops@security.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (5, 5, 'Audit 2024', 'pending');
INSERT INTO project_tasks (project_id, task_name) VALUES (5, 'Threat Assessment');

INSERT INTO organizations (name, billing_email) VALUES ('Logistics Pro', 'logistics@pro.com');
INSERT INTO users (organization_id, username, email) VALUES (6, 'logistics_user', 'manager@logistics.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (6, 6, 'Fleet Management', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (6, 'Route Optimization');

INSERT INTO organizations (name, billing_email) VALUES ('Retail Solutions', 'sales@retail.com');
INSERT INTO users (organization_id, username, email) VALUES (7, 'retail_user', 'staff@retail.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (7, 7, 'POS Upgrade', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (7, 'Hardware Testing');

INSERT INTO organizations (name, billing_email) VALUES ('Education First', 'school@edu.com');
INSERT INTO users (organization_id, username, email) VALUES (8, 'edu_user', 'teach@edu.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (8, 8, 'Portal Launch', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (8, 'User Documentation');

INSERT INTO organizations (name, billing_email) VALUES ('Green Energy', 'save@green.com');
INSERT INTO users (organization_id, username, email) VALUES (9, 'green_user', 'eco@green.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (9, 9, 'Solar Farm', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (9, 'Site Inspection');

INSERT INTO organizations (name, billing_email) VALUES ('Cloud Services', 'ops@cloud.com');
INSERT INTO users (organization_id, username, email) VALUES (10, 'cloud_user', 'eng@cloud.com');
INSERT INTO projects (organization_id, owner_id, title, status) VALUES (10, 10, 'Migration', 'active');
INSERT INTO project_tasks (project_id, task_name) VALUES (10, 'Environment Scaling');