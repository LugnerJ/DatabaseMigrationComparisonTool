DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    salary INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES user_profiles(id),
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);

INSERT INTO projects (title, budget, status) VALUES ('Cloud Migration', 50000.00, 'active');
INSERT INTO projects (title, budget, status) VALUES ('HR Portal Upgrade', 25000.00, 'planned');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema Import', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Balancer Config', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Define Requirements', 1);

ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20) DEFAULT 'TEMP-000';
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE user_profiles ADD COLUMN full_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN repo_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholders VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE user_profiles ADD COLUMN education_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_capacity INTEGER;
ALTER TABLE projects ADD COLUMN documentation_path VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(1000);
ALTER TABLE departments ADD COLUMN access_code INTEGER;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_subtask BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(1000);
ALTER TABLE user_profiles ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;