DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS organization_projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role_type VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE organization_projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_title VARCHAR(500) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organization_projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES organization_projects(project_id),
    task_name VARCHAR(500),
    priority_level INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(100),
    performed_by VARCHAR(100),
    target_table VARCHAR(100),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    assigned_at DATE DEFAULT CURRENT_DATE
);

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE user_profiles ADD COLUMN bio TEXT;
ALTER TABLE organization_projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO organizations (org_name, meta_data) VALUES ('Alpha Corp', 'Primary Headquarter');
INSERT INTO user_profiles (username, email, role_type) VALUES ('admin_user', 'admin@example.com', 'superuser');
INSERT INTO organization_projects (org_id, project_title, budget_limit) VALUES (1, 'Data Warehouse Migration', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority_level) VALUES (1, 'Schema Design', 1);
INSERT INTO audit_logs (action_type, performed_by) VALUES ('CREATE_TABLE', 'system');

INSERT INTO organizations (org_name) SELECT 'Beta Inc' WHERE NOT EXISTS (SELECT 1 FROM organizations WHERE org_name = 'Beta Inc');
INSERT INTO organizations (org_name) SELECT 'Gamma Ltd' WHERE NOT EXISTS (SELECT 1 FROM organizations WHERE org_name = 'Gamma Ltd');
INSERT INTO organizations (org_name) SELECT 'Delta Group' WHERE NOT EXISTS (SELECT 1 FROM organizations WHERE org_name = 'Delta Group');
INSERT INTO organizations (org_name) SELECT 'Epsilon LLC' WHERE NOT EXISTS (SELECT 1 FROM organizations WHERE org_name = 'Epsilon LLC');
INSERT INTO organizations (org_name) SELECT 'Zeta Corp' WHERE NOT EXISTS (SELECT 1 FROM organizations WHERE org_name = 'Zeta Corp');

INSERT INTO user_profiles (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_three', 'dev3@example.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_four', 'dev4@example.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_five', 'dev5@example.com');

INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initialize DB', 'COMPLETED');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Setup Users', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Write Migrations', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Test Procedures', 'PENDING');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Documentation', 'PENDING');

INSERT INTO audit_logs (action_type, target_table) VALUES ('INSERT', 'organizations');
INSERT INTO audit_logs (action_type, target_table) VALUES ('INSERT', 'user_profiles');
INSERT INTO audit_logs (action_type, target_table) VALUES ('INSERT', 'project_tasks');
INSERT INTO audit_logs (action_type, target_table) VALUES ('UPDATE', 'organizations');
INSERT INTO audit_logs (action_type, target_table) VALUES ('UPDATE', 'user_profiles');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Looks good');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Pending review');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Refactoring required');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Ready for QA');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Update documentation');

INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO project_assignments (task_id, user_id) VALUES (3, 3);
INSERT INTO project_assignments (task_id, user_id) VALUES (4, 4);
INSERT INTO project_assignments (task_id, user_id) VALUES (5, 5);

UPDATE organizations SET is_active = FALSE WHERE org_name = 'Zeta Corp';
UPDATE user_profiles SET role_type = 'admin' WHERE username = 'admin_user';
UPDATE project_tasks SET priority_level = 5 WHERE status = 'PENDING';
UPDATE audit_logs SET performed_by = 'admin_user' WHERE action_type = 'INSERT';
UPDATE project_assignments SET allocation_percentage = 50 WHERE user_id = 1;

INSERT INTO organization_projects (org_id, project_title) VALUES (2, 'New Web Portal');
INSERT INTO organization_projects (org_id, project_title) VALUES (2, 'API Integration');
INSERT INTO organization_projects (org_id, project_title) VALUES (3, 'Mobile App Dev');
INSERT INTO organization_projects (org_id, project_title) VALUES (3, 'Cloud Deployment');
INSERT INTO organization_projects (org_id, project_title) VALUES (4, 'Security Audit');

UPDATE organization_projects SET project_status = 'ACTIVE' WHERE org_id = 2;
UPDATE organization_projects SET project_status = 'PLANNED' WHERE org_id = 3;
UPDATE organization_projects SET project_status = 'CLOSED' WHERE org_id = 4;
UPDATE organization_projects SET project_status = 'ACTIVE' WHERE org_id = 1;
UPDATE organization_projects SET project_status = 'PLANNED' WHERE org_id = 5;