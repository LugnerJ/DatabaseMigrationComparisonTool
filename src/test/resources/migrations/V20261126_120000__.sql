DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50),
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE organization_departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(100),
    dept_code VARCHAR(20) UNIQUE,
    manager_id INT REFERENCES system_users(user_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES organization_departments(dept_id),
    project_name VARCHAR(255),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_type VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES system_users(user_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INT
);

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_departments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;

GRANT SELECT ON organizations TO reporting_analyst;
GRANT SELECT ON system_users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON organization_departments TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE system_users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE organizations ADD COLUMN location_city VARCHAR(100);
ALTER TABLE organizations ADD COLUMN location_country VARCHAR(100);
ALTER TABLE organizations ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(18, 2);
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN sponsor_id INT;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN complexity_level INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;