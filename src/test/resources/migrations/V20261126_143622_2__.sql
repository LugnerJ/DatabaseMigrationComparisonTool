DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS reporting_user_01;
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100),
    headquarters_address TEXT,
    contact_email VARCHAR(255),
    region_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    office_location VARCHAR(100),
    is_operational BOOLEAN DEFAULT TRUE,
    dept_code VARCHAR(20) UNIQUE,
    established_date DATE
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    username VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    employment_date DATE,
    salary_grade INTEGER,
    access_level SMALLINT DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    is_full_time BOOLEAN DEFAULT TRUE,
    remote_access_enabled BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(30)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    status_label VARCHAR(50),
    priority_level INTEGER,
    estimated_cost NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    notes TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    contribution_percentage INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completion_score INTEGER
);
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user_01;
GRANT SELECT ON organizations TO reporting_user_01;
GRANT SELECT ON departments TO reporting_user_01;
GRANT SELECT ON user_profiles TO reporting_user_01;
GRANT SELECT ON projects TO reporting_user_01;
GRANT SELECT ON project_members TO reporting_user_01;
GRANT SELECT ON project_tasks TO reporting_user_01;
ALTER TABLE organizations ADD COLUMN metadata_info TEXT;
ALTER TABLE organizations ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN internal_code_name VARCHAR(50);
ALTER TABLE organizations ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE organizations ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_office_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_phone VARCHAR(30);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ALTER COLUMN full_name SET DATA TYPE VARCHAR(500);
ALTER TABLE user_profiles ALTER COLUMN username SET DATA TYPE VARCHAR(200);
ALTER TABLE projects ALTER COLUMN project_title SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
INSERT INTO organizations (org_id, org_name, tax_identifier) VALUES (1, 'Global Corp', 'TAX-999-001');
INSERT INTO departments (dept_id, org_id, dept_name, dept_code) VALUES (10, 1, 'Engineering', 'ENG-001');
INSERT INTO user_profiles (user_id, dept_id, username, full_name) VALUES (100, 10, 'jsmith', 'John Smith');
INSERT INTO projects (project_id, dept_id, project_title, status_label) VALUES (500, 10, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9000, 500, 'Database Setup');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9001, 500, 'Network Config');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9002, 500, 'Security Audit');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9003, 500, 'Load Testing');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9004, 500, 'User Acceptance');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9005, 500, 'Documentation');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9006, 500, 'Deployment Plan');
INSERT INTO project_tasks (task_id, project_id, task_name) VALUES (9007, 500, 'Go-Live Prep');