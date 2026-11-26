DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region VARCHAR(100),
    contact_email VARCHAR(255)
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    username VARCHAR(50) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    employment_date DATE,
    department VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER,
    office_location VARCHAR(100),
    performance_rating NUMERIC(3, 2),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    estimated_effort INTEGER,
    actual_effort INTEGER,
    task_priority VARCHAR(20),
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    created_by VARCHAR(100),
    last_updated_by VARCHAR(100)
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO service_app;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

GRANT SELECT ON organizations TO reporting_user;
GRANT SELECT ON users_profiles TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE organizations ADD COLUMN metadata VARCHAR(500);
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_status VARCHAR(50);

INSERT INTO organizations (org_id, name, region, contact_email) VALUES (1, 'Global Corp', 'EMEA', 'admin@globalcorp.com');
INSERT INTO users_profiles (user_id, org_id, username, first_name, last_name, department) VALUES (1, 1, 'admin_user', 'John', 'Doe', 'IT');
INSERT INTO projects (project_id, org_id, project_name, budget, status, manager_id) VALUES (1, 1, 'Migration Alpha', 50000.00, 'IN_PROGRESS', 1);
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (1, 1, 1, 'Architect');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, completion_percentage) VALUES (1, 1, 1, 'Database Schema Setup', 10);

INSERT INTO organizations (org_id, name, region, contact_email) VALUES (2, 'Tech Solutions', 'APAC', 'dev@techsol.com');
INSERT INTO users_profiles (user_id, org_id, username, first_name, last_name, department) VALUES (2, 2, 'dev_user', 'Jane', 'Smith', 'DevOps');
INSERT INTO projects (project_id, org_id, project_name, budget, status, manager_id) VALUES (2, 2, 'Cloud Transition', 75000.00, 'PLANNED', 2);
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (2, 2, 2, 'Lead');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, completion_percentage) VALUES (2, 2, 2, 'Cloud Inventory', 0);

INSERT INTO organizations (org_id, name, region, contact_email) VALUES (3, 'Logistics Hub', 'AMER', 'ops@logistics.com');
INSERT INTO users_profiles (user_id, org_id, username, first_name, last_name, department) VALUES (3, 3, 'ops_user', 'Robert', 'Brown', 'Logistics');
INSERT INTO projects (project_id, org_id, project_name, budget, status, manager_id) VALUES (3, 3, 'Shipment Tracking', 120000.00, 'ACTIVE', 3);
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (3, 3, 3, 'Manager');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, completion_percentage) VALUES (3, 3, 3, 'API Integration', 50);

INSERT INTO organizations (org_id, name, region, contact_email) VALUES (4, 'Retail Giant', 'EMEA', 'sales@retail.com');
INSERT INTO users_profiles (user_id, org_id, username, first_name, last_name, department) VALUES (4, 4, 'sales_user', 'Emily', 'Davis', 'Sales');
INSERT INTO projects (project_id, org_id, project_name, budget, status, manager_id) VALUES (4, 4, 'Retail Portal', 95000.00, 'ON_HOLD', 4);
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (4, 4, 4, 'Consultant');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, completion_percentage) VALUES (4, 4, 4, 'Requirements Gathering', 100);

INSERT INTO organizations (org_id, name, region, contact_email) VALUES (5, 'Green Energy', 'APAC', 'energy@green.com');
INSERT INTO users_profiles (user_id, org_id, username, first_name, last_name, department) VALUES (5, 5, 'energy_user', 'Michael', 'Wilson', 'Engineering');
INSERT INTO projects (project_id, org_id, project_name, budget, status, manager_id) VALUES (5, 5, 'Wind Turbine Project', 250000.00, 'ACTIVE', 5);
INSERT INTO project_members (member_id, project_id, user_id, role_name) VALUES (5, 5, 5, 'Lead');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, completion_percentage) VALUES (5, 5, 5, 'Site Survey', 85);