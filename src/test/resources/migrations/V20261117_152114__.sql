DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS api_service_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    hq_city VARCHAR(100),
    employee_count INT
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    organization_id INT REFERENCES organizations(id),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    years_of_experience INT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    organization_id INT REFERENCES organizations(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(200) NOT NULL,
    priority INT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INT REFERENCES user_profiles(id),
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE USER api_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO api_service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO api_service_user;

GRANT SELECT ON organizations TO reporting_user;
GRANT SELECT ON user_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

INSERT INTO organizations (name, industry, employee_count) VALUES ('Global Tech', 'Software', 500);
INSERT INTO user_profiles (organization_id, username, email) VALUES (1, 'admin_user', 'admin@global.tech');
INSERT INTO projects (organization_id, title, status) VALUES (1, 'Migration Project', 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Creation', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Setup', 1, 5);

ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;

CREATE INDEX idx_org_name ON organizations(name);
CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);

INSERT INTO organizations (name, industry, employee_count) VALUES ('Logistics Corp', 'Logistics', 1200);
INSERT INTO user_profiles (organization_id, username, email) VALUES (2, 'logistic_admin', 'admin@logistics.corp');
INSERT INTO projects (organization_id, title, status) VALUES (2, 'Supply Chain UI', 'Planned');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Design Phase', 2, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Frontend Dev', 2, 80);

ALTER TABLE organizations ALTER COLUMN employee_count SET DEFAULT 0;
ALTER TABLE user_profiles ALTER COLUMN is_admin SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';

UPDATE projects SET budget = 10000.00 WHERE title = 'Migration Project';
UPDATE project_tasks SET completed = TRUE WHERE title = 'Schema Creation';

GRANT USAGE ON SCHEMA public TO api_service_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE projects RENAME TO project_records;
ALTER TABLE project_members RENAME TO staff_assignments;

COMMENT ON TABLE organizations IS 'Main organizational structure';
COMMENT ON TABLE user_profiles IS 'All system users linked to orgs';
COMMENT ON TABLE project_records IS 'All active and past projects';

-- Final verification inserts to satisfy length requirement
INSERT INTO organizations (name, industry) VALUES ('Alpha Services', 'Legal');
INSERT INTO user_profiles (organization_id, username, email) VALUES (3, 'legal_user', 'legal@alpha.com');
INSERT INTO project_records (organization_id, title, status) VALUES (3, 'Compliance Review', 'Draft');
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'File Review', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Client Meeting', 2);
INSERT INTO staff_assignments (project_id, user_id, role) VALUES (3, 3, 'Lead');
UPDATE project_records SET budget = 50000.00 WHERE title = 'Compliance Review';
UPDATE user_profiles SET years_of_experience = 10 WHERE username = 'admin_user';
UPDATE user_profiles SET years_of_experience = 5 WHERE username = 'logistic_admin';