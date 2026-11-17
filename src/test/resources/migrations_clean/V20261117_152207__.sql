DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    tax_identifier VARCHAR(50),
    headquarters_city VARCHAR(100),
    headquarters_country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organization_departments (
    dept_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(150) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    manager_name VARCHAR(200),
    office_location VARCHAR(200),
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    employment_start_date DATE,
    department_id INT REFERENCES organization_departments(dept_id),
    role_level INT DEFAULT 1,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INT DEFAULT 3,
    status_code VARCHAR(20) DEFAULT 'PLANNING',
    allocated_hours INT,
    manager_user_id INT REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    assignment_date DATE,
    role_title VARCHAR(100),
    participation_percentage INT DEFAULT 100,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES user_profiles(user_id),
    task_name VARCHAR(255),
    due_date DATE,
    completion_percentage INT DEFAULT 0,
    severity_rank INT,
    task_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user_admin;

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN revenue_scale VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN estimated_man_days NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;

INSERT INTO organizations (org_name, industry, established_date) VALUES ('Global Tech Solutions', 'Software', '2010-01-01');
INSERT INTO organization_departments (org_id, dept_name, budget_allocation) VALUES (1, 'Engineering', 500000.00);
INSERT INTO user_profiles (username, email_address, full_name, department_id) VALUES ('jdoe', 'john@example.com', 'John Doe', 1);
INSERT INTO projects (org_id, project_name, status_code) VALUES (1, 'Alpha Project', 'ACTIVE');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, severity_rank) VALUES (1, 1, 'Database Migration', 1);

UPDATE user_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'jdoe';
UPDATE organization_departments SET office_location = 'Building A' WHERE dept_name = 'Engineering';
UPDATE projects SET description = 'Main migration project' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET completion_percentage = 10 WHERE task_name = 'Database Migration';

INSERT INTO organizations (org_name, industry) VALUES ('Alpha Services', 'Consulting');
INSERT INTO organization_departments (org_id, dept_name) VALUES (2, 'Management');
INSERT INTO user_profiles (username, email_address, full_name) VALUES ('asmith', 'asmith@example.com', 'Alice Smith');
INSERT INTO projects (project_name, status_code) VALUES ('Legacy Cleanup', 'DELAYED');
INSERT INTO project_tasks (task_name, severity_rank) VALUES ('Cleanup logs', 3);

ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);

INSERT INTO project_members (project_id, role_title) VALUES (1, 'Senior Consultant');
INSERT INTO organization_departments (dept_name, is_operational) VALUES ('HR', TRUE);

GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_role;

ALTER TABLE projects ADD COLUMN classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_trail_id INT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INT;

INSERT INTO projects (project_name) VALUES ('Beta Core');
INSERT INTO project_tasks (task_name, estimated_man_days) VALUES ('Initial Setup', 5.5);

ALTER TABLE user_profiles ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE organizations ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE organization_departments ADD COLUMN supervisor_id INT;

INSERT INTO user_profiles (username, email_address) VALUES ('bwayne', 'batman@gotham.com');
INSERT INTO organizations (org_name) VALUES ('Wayne Ent');