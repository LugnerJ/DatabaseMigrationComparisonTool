DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id TEXT UNIQUE
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT NOT NULL REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT
);

CREATE TABLE profiles (
    profile_id INT PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT NOT NULL,
    bio TEXT,
    last_login TIMESTAMP,
    rank_level INT DEFAULT 1
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT NOT NULL REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_score FLOAT DEFAULT 0.0
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    profile_id INT NOT NULL REFERENCES profiles(profile_id),
    role_title TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    status TEXT NOT NULL,
    due_date TIMESTAMP,
    estimated_hours FLOAT,
    complexity_index INT
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON departments TO service_user_alpha;
GRANT SELECT ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_user_alpha;
GRANT SELECT ON profiles TO service_user_beta;
GRANT SELECT, INSERT ON project_members TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE organizations ADD COLUMN region_code INT;
ALTER TABLE organizations ADD COLUMN internal_rating FLOAT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE departments ADD COLUMN foundation_year INT;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE profiles ADD COLUMN phone_number TEXT;
ALTER TABLE profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE profiles ADD COLUMN verification_status BOOLEAN;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_members ADD COLUMN hours_allocated FLOAT;
ALTER TABLE project_members ADD COLUMN skill_tag TEXT;
ALTER TABLE project_members ADD COLUMN certification_id TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;

INSERT INTO organizations (org_id, org_name, tax_id, meta_data, region_code, internal_rating) VALUES (1, 'Global Tech', 'TX-999', 'Headquarters in NY', 101, 4.5);
INSERT INTO departments (dept_id, org_id, dept_name, budget, location, manager_name, foundation_year, is_remote) VALUES (1, 1, 'Engineering', 500000.00, 'Floor 5', 'Alice Smith', 2010, FALSE);
INSERT INTO profiles (profile_id, username, email, bio, last_login, rank_level, phone_number, preferred_language, verification_status) VALUES (1, 'admin_user', 'admin@tech.com', 'System Admin', CURRENT_TIMESTAMP, 10, '555-0100', 'en', TRUE);
INSERT INTO projects (project_id, org_id, project_name, start_date, end_date, priority_score, sponsor_name, project_type, is_confidential) VALUES (1, 1, 'Cloud Migration', '2023-01-01', '2024-01-01', 9.8, 'Board of Directors', 'Infrastructure', FALSE);
INSERT INTO project_members (member_id, project_id, profile_id, role_title, hours_allocated, skill_tag, certification_id) VALUES (1, 1, 1, 'Lead Architect', 40.0, 'Cloud-AWS', 'CERT-101');
INSERT INTO project_tasks (task_id, project_id, task_name, status, due_date, estimated_hours, complexity_index, description, priority_level, reviewer_id) VALUES (1, 1, 'Server Setup', 'PENDING', '2023-06-01', 20.0, 5, 'Setup initial nodes', 1, 1);

UPDATE organizations SET internal_rating = 4.8 WHERE org_id = 1;
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE profiles SET rank_level = 11 WHERE profile_id = 1;
UPDATE projects SET priority_score = 9.9 WHERE project_id = 1;
UPDATE project_members SET hours_allocated = 45.0 WHERE member_id = 1;
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE task_id = 1;

ALTER TABLE organizations ADD COLUMN last_audit_date DATE;
ALTER TABLE organizations ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE organizations ADD COLUMN contact_email TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE departments ADD COLUMN office_building_id INT;
ALTER TABLE profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE profiles ADD COLUMN account_status TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE projects ADD COLUMN currency_code TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_members ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN project_mentor_id INT;
ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN completion_percentage FLOAT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;