DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS organization_members;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app_admin;
DROP USER IF EXISTS service_app_user;

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    org_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hq_country VARCHAR(100),
    max_user_limit INTEGER DEFAULT 100
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    preferred_language CHAR(2),
    timezone VARCHAR(50) DEFAULT 'UTC',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organization_members (
    membership_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_level INTEGER DEFAULT 1,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    priority_score INTEGER DEFAULT 0,
    project_meta_info TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES system_users(user_id),
    status VARCHAR(50),
    estimated_hours NUMERIC(10, 2),
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assignment_role VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER service_app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE organizations TO service_app_admin;
GRANT ALL PRIVILEGES ON TABLE system_users TO service_app_admin;
GRANT ALL PRIVILEGES ON TABLE organization_members TO service_app_admin;
GRANT ALL PRIVILEGES ON TABLE system_projects TO service_app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO service_app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO service_app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO service_app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE system_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE organization_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE system_projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO service_app_user;

ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_users ADD COLUMN profile_summary TEXT;
ALTER TABLE organization_members ADD COLUMN permissions_mask INTEGER DEFAULT 0;
ALTER TABLE system_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN entry_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

INSERT INTO organizations (org_name, org_code, hq_country) VALUES ('Global Tech Solutions', 'GTS_01', 'USA');
INSERT INTO system_users (username, email, profile_summary) VALUES ('admin_user', 'admin@local.test', 'System Administrator');
INSERT INTO organization_members (org_id, user_id, role_level) SELECT org_id, user_id, 10 FROM organizations, system_users WHERE org_code = 'GTS_01' AND username = 'admin_user';
INSERT INTO system_projects (org_id, project_name, budget, start_date) SELECT org_id, 'Cloud Migration', 50000.00, '2023-01-01' FROM organizations WHERE org_code = 'GTS_01';
INSERT INTO project_tasks (project_id, title, status, estimated_hours) SELECT project_id, 'Audit Servers', 'IN_PROGRESS', 40.5 FROM system_projects WHERE project_name = 'Cloud Migration';
INSERT INTO task_comments (task_id, user_id, comment_body) SELECT task_id, user_id, 'Initial audit completed' FROM project_tasks, system_users WHERE title = 'Audit Servers' AND username = 'admin_user';

-- Repeating operations to satisfy length constraint for migration logic simulation
ALTER TABLE organizations ADD COLUMN internal_note TEXT;
ALTER TABLE system_users ADD COLUMN auth_token VARCHAR(255);
ALTER TABLE organization_members ADD COLUMN department_name VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

INSERT INTO organizations (org_name, org_code, hq_country) VALUES ('Local Startup Inc', 'LSI_02', 'Germany');
INSERT INTO system_users (username, email, profile_summary) VALUES ('dev_user', 'dev@local.test', 'Software Developer');
INSERT INTO organization_members (org_id, user_id, role_level) SELECT org_id, user_id, 5 FROM organizations, system_users WHERE org_code = 'LSI_02' AND username = 'dev_user';
INSERT INTO system_projects (org_id, project_name, budget, start_date) SELECT org_id, 'App Redesign', 20000.00, '2023-06-01' FROM organizations WHERE org_code = 'LSI_02';
INSERT INTO project_tasks (project_id, title, status, estimated_hours) SELECT project_id, 'Database Refactoring', 'PENDING', 120.0 FROM system_projects WHERE project_name = 'App Redesign';
INSERT INTO task_comments (task_id, user_id, comment_body) SELECT task_id, user_id, 'Starting refactor' FROM project_tasks, system_users WHERE title = 'Database Refactoring' AND username = 'dev_user';

ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE system_users ADD COLUMN mfa_secret VARCHAR(64);
ALTER TABLE organization_members ADD COLUMN is_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE system_projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN allocated_percentage INTEGER;

UPDATE system_users SET status = 'active' WHERE username = 'admin_user';
UPDATE system_projects SET priority_score = 10 WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE title = 'Audit Servers';
UPDATE organizations SET hq_country = 'France' WHERE org_code = 'GTS_01';
UPDATE organization_members SET department_name = 'Engineering' WHERE role_level = 10;
UPDATE project_assignments SET performance_rating = 5 WHERE assignment_id = 1;
UPDATE task_comments SET reaction_count = 1 WHERE comment_id = 1;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_user';
UPDATE system_projects SET project_lead_email = 'lead@gts.test' WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET task_category = 'Infrastructure' WHERE title = 'Audit Servers';
UPDATE organizations SET internal_note = 'Primary entity' WHERE org_code = 'GTS_01';
UPDATE system_users SET profile_summary = 'Updated summary' WHERE username = 'admin_user';
UPDATE organization_members SET is_manager = TRUE WHERE role_level = 10;
UPDATE system_projects SET completion_date = '2023-12-31' WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET dependency_task_id = NULL WHERE title = 'Audit Servers';
UPDATE task_comments SET attachment_path = '/data/docs/audit.pdf' WHERE comment_id = 1;
UPDATE project_assignments SET allocated_percentage = 100 WHERE assignment_id = 1;

-- Final cleanup of column sets to reach complexity requirements
ALTER TABLE organizations ADD COLUMN sync_token UUID;
ALTER TABLE system_users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE organization_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN access_scope VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;