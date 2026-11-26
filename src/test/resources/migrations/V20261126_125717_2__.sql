DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_demo;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    industry_sector TEXT,
    established_date DATE,
    contact_email TEXT,
    tax_identifier TEXT,
    internal_rating INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocation NUMERIC(15, 2),
    project_status TEXT DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_demo WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON organizations TO developer_role;

GRANT manager_role TO app_user_demo;

INSERT INTO organizations (org_name, industry_sector, established_date, contact_email) VALUES ('Global Tech Solutions', 'IT Services', '2010-05-15', 'contact@globaltech.com');
INSERT INTO organizations (org_name, industry_sector, established_date, contact_email) VALUES ('Modern Logistics', 'Transport', '2015-08-20', 'info@mlogistics.com');
INSERT INTO organizations (org_name, industry_sector, established_date, contact_email) VALUES ('Eco Energy', 'Renewable', '2018-01-12', 'support@ecoenergy.com');

INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_two', 'dev2@corp.com');

INSERT INTO projects (org_id, project_name, start_date, budget_allocation, project_status) VALUES (1, 'Cloud Migration', '2023-01-01', 50000.00, 'in-progress');
INSERT INTO projects (org_id, project_name, start_date, budget_allocation, project_status) VALUES (2, 'Fleet Automation', '2023-06-01', 75000.00, 'planned');
INSERT INTO projects (org_id, project_name, start_date, budget_allocation, project_status) VALUES (3, 'Solar Grid Upgrade', '2023-10-01', 120000.00, 'planned');

INSERT INTO project_tasks (project_id, assigned_user_id, task_title, task_description, estimated_hours) VALUES (1, 2, 'Setup AWS VPC', 'Configure subnets and security groups', 20);
INSERT INTO project_tasks (project_id, assigned_user_id, task_title, task_description, estimated_hours) VALUES (1, 3, 'IAM Policy Design', 'Define granular permissions', 15);
INSERT INTO project_tasks (project_id, assigned_user_id, task_title, task_description, estimated_hours) VALUES (2, 2, 'API Gateway Integration', 'Connect fleet tracking units', 40);

INSERT INTO project_members (project_id, user_id, role_description, hourly_rate) VALUES (1, 2, 'Lead Developer', 85.00);
INSERT INTO project_members (project_id, user_id, role_description, hourly_rate) VALUES (1, 3, 'Security Engineer', 95.00);
INSERT INTO project_members (project_id, user_id, role_description, hourly_rate) VALUES (2, 2, 'Backend Architect', 90.00);

ALTER TABLE organizations ADD COLUMN registration_country TEXT DEFAULT 'USA';
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT DEFAULT 'Medium';
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;

UPDATE organizations SET internal_rating = 5 WHERE org_name = 'Global Tech Solutions';
UPDATE user_profiles SET preferences_data = '{"theme": "dark"}' WHERE username = 'admin_user';
UPDATE projects SET project_status = 'completed' WHERE project_name = 'Cloud Migration';
UPDATE project_tasks SET is_completed = TRUE WHERE task_title = 'Setup AWS VPC';
UPDATE project_members SET is_primary_contact = TRUE WHERE role_description = 'Lead Developer';

COMMIT;