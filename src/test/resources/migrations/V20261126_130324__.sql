DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst_user;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50)
);

CREATE TABLE organization_departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    head_of_department VARCHAR(100)
);

CREATE TABLE users_profiles (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    dept_id INT REFERENCES organization_departments(dept_id),
    role_level INT DEFAULT 1,
    last_login TIMESTAMP,
    account_status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    org_id INT REFERENCES organizations(org_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_profiles(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users_profiles(user_id),
    task_title VARCHAR(255),
    priority_rank INT,
    estimated_hours INT
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_profiles(user_id),
    comment_content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    worker_id INT REFERENCES users_profiles(user_id),
    hours_worked INT,
    approval_status VARCHAR(20)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app_user;

GRANT SELECT ON organizations TO reporting_analyst_user;
GRANT SELECT ON organization_departments TO reporting_analyst_user;
GRANT SELECT ON users_profiles TO reporting_analyst_user;
GRANT SELECT ON projects TO reporting_analyst_user;
GRANT SELECT ON project_members TO reporting_analyst_user;
GRANT SELECT ON project_tasks TO reporting_analyst_user;
GRANT SELECT ON task_comments TO reporting_analyst_user;
GRANT SELECT ON project_assignments TO reporting_analyst_user;

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN region_zone VARCHAR(50);
ALTER TABLE organizations ADD COLUMN contact_number VARCHAR(30);
ALTER TABLE organizations ADD COLUMN alternative_email VARCHAR(150);

ALTER TABLE users_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN manager_id INT;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(18, 2);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;

INSERT INTO organizations (org_id, org_name, tax_identifier) VALUES (1, 'Main Global Corp', 'TAX-001');
INSERT INTO organization_departments (dept_id, org_id, dept_name) VALUES (1, 1, 'Engineering');
INSERT INTO users_profiles (user_id, username, email, dept_id) VALUES (1, 'admin', 'admin@example.com', 1);
INSERT INTO projects (project_id, project_name, org_id) VALUES (1, 'Cloud Migration', 1);
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (1, 1, 'Infrastructure Setup');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_content) VALUES (1, 1, 1, 'Initial phase started');
INSERT INTO project_assignments (assignment_id, task_id, worker_id, hours_worked) VALUES (1, 1, 1, 40);

UPDATE organizations SET region_zone = 'EMEA' WHERE org_id = 1;
UPDATE users_profiles SET office_location = 'London' WHERE user_id = 1;
UPDATE projects SET risk_level = 'Low' WHERE project_id = 1;
UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 1;
UPDATE task_comments SET comment_content = 'Infrastructure phase successfully initialized' WHERE comment_id = 1;

DELETE FROM task_comments WHERE comment_id = 9999;
DELETE FROM project_assignments WHERE assignment_id = 9999;
DELETE FROM project_tasks WHERE task_id = 9999;