DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE db_user_alpha WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE db_user_beta WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO db_user_alpha;
GRANT analyst_role TO db_user_beta;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON user_profiles TO manager_role;
GRANT SELECT ON user_profiles TO analyst_role;

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Legal', 'LGL');

INSERT INTO user_profiles (username, email, dept_id, bio) VALUES ('alice_dev', 'alice@company.com', 1, 'Senior Backend Engineer');
INSERT INTO user_profiles (username, email, dept_id, bio) VALUES ('bob_sales', 'bob@company.com', 2, 'Key Account Manager');
INSERT INTO user_profiles (username, email, dept_id, bio) VALUES ('charlie_mkt', 'charlie@company.com', 3, 'Campaign Coordinator');

INSERT INTO projects (title, description, budget, status) VALUES ('System Migration', 'Database upgrade to version 16', 50000.00, 'in-progress');
INSERT INTO projects (title, description, budget, status) VALUES ('Market Expansion', 'Expanding into new regions', 120000.00, 'planned');

INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, estimated_hours) VALUES (1, 1, 'Schema validation', 1, 20);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, estimated_hours) VALUES (1, 1, 'Backup verification', 1, 10);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, estimated_hours) VALUES (2, 2, 'Regional analysis', 2, 40);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_center_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN note_history TEXT;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE departments ADD COLUMN division_head VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN certifications_list TEXT;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN contribution_ratio NUMERIC(5,2);
ALTER TABLE user_profiles ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE user_profiles ADD COLUMN workspace_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);