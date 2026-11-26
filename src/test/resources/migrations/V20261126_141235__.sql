DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_status_history;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100),
    contact_email VARCHAR(255)
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    email_address VARCHAR(255),
    last_login TIMESTAMP,
    account_enabled BOOLEAN DEFAULT TRUE,
    role_type VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    assignment_date DATE,
    role_description VARCHAR(200)
);

CREATE TABLE project_status_history (
    history_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    status_code VARCHAR(20),
    changed_by INT REFERENCES system_users(user_id),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    due_date DATE,
    is_completed BOOLEAN
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES system_users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    member_id INT REFERENCES project_members(member_id),
    assigned_at TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_status_history TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT ON organizations TO app_read_only;
GRANT SELECT ON organization_departments TO app_read_only;
GRANT SELECT ON system_users TO app_read_only;
GRANT SELECT ON projects TO app_read_only;
GRANT SELECT ON project_members TO app_read_only;
GRANT SELECT ON project_status_history TO app_read_only;
GRANT SELECT ON project_tasks TO app_read_only;
GRANT SELECT ON task_comments TO app_read_only;
GRANT SELECT ON project_assignments TO app_read_only;

ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE system_users ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE organization_departments ADD COLUMN floor_number INT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;
ALTER TABLE task_comments ADD COLUMN importance_rating INT;
ALTER TABLE project_status_history ADD COLUMN rejection_reason TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);

INSERT INTO organizations (org_name, tax_identifier, contact_email) VALUES ('Global Tech', 'TX-9988', 'contact@globaltech.com');
INSERT INTO system_users (username, full_name, email_address, role_type) VALUES ('jdoe', 'John Doe', 'john@example.com', 'admin');
INSERT INTO projects (org_id, project_title, description, priority_level) VALUES (1, 'Alpha Migration', 'Migrating core databases', 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, is_completed) VALUES (1, 'Schema Design', 20, FALSE);
INSERT INTO organization_departments (org_id, dept_name, manager_name) VALUES (1, 'Engineering', 'Alice Smith');

UPDATE organizations SET is_active = TRUE WHERE org_name = 'Global Tech';
UPDATE system_users SET account_enabled = TRUE WHERE username = 'jdoe';
UPDATE projects SET progress_percentage = 10 WHERE project_title = 'Alpha Migration';
UPDATE project_tasks SET priority_label = 'High' WHERE task_name = 'Schema Design';
UPDATE organization_departments SET budget_allocation = 500000.00 WHERE dept_name = 'Engineering';