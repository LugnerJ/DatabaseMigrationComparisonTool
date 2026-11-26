DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS dev_user;
DROP USER IF EXISTS manager_user;
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tax_id VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    region_code INTEGER,
    hq_address VARCHAR(500),
    contact_email VARCHAR(255)
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code VARCHAR(50),
    office_floor INTEGER,
    is_remote_friendly BOOLEAN DEFAULT FALSE,
    max_headcount INTEGER
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name VARCHAR(255) NOT NULL,
    username VARCHAR(100) UNIQUE,
    bio TEXT,
    date_of_birth DATE,
    salary_tier INTEGER,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    security_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    tags TEXT,
    completion_percentage INTEGER
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(255),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_per_week INTEGER,
    access_code VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    blocked_by_task_id INTEGER
);
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO dev_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO dev_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_profiles TO dev_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO dev_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
INSERT INTO organizations (org_id, name, tax_id, hq_address, contact_email) VALUES (1, 'Global Tech', 'TX-999', '123 Innovation Way', 'admin@global.tech');
INSERT INTO departments (dept_id, org_id, dept_name, budget, office_floor, max_headcount) VALUES (1, 1, 'Engineering', 500000.00, 5, 50);
INSERT INTO user_profiles (user_id, dept_id, full_name, username, is_admin) VALUES (1, 1, 'John Developer', 'jdev', FALSE);
INSERT INTO user_profiles (user_id, dept_id, full_name, username, is_admin) VALUES (2, 1, 'Jane Manager', 'jmanager', TRUE);
INSERT INTO projects (project_id, dept_id, project_name, status, priority_level) VALUES (1, 1, 'Core Migration', 'ACTIVE', 1);
INSERT INTO project_members (member_id, project_id, user_id, role_description, is_lead) VALUES (1, 1, 2, 'Project Lead', TRUE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority_score) VALUES (1, 1, 1, 'Refactor DB', 10);
ALTER TABLE organizations ADD COLUMN metadata_info TEXT;
ALTER TABLE organizations ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN site_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN secondary_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE organizations ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE organizations ADD COLUMN foundation_year INTEGER;
ALTER TABLE departments ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN business_unit_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN temporary_access BOOLEAN;
ALTER TABLE project_members ADD COLUMN laptop_serial VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_list TEXT;
ALTER TABLE organizations ADD COLUMN sector VARCHAR(100);
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN local_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN remote_vpn_required BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN employee_id_number INTEGER;
ALTER TABLE user_profiles ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE projects ADD COLUMN framework_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_id INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN;