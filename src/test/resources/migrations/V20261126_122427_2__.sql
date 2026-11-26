DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code TEXT,
    contact_email TEXT,
    org_metadata TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT NOT NULL REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    project_code TEXT UNIQUE,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_label TEXT,
    manager_name TEXT,
    priority_level INT,
    description_text TEXT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_full_name TEXT NOT NULL,
    role_title TEXT,
    joined_date DATE,
    hourly_rate NUMERIC(10, 2),
    department_name TEXT,
    is_contractor BOOLEAN DEFAULT FALSE,
    skills_summary TEXT,
    emergency_contact TEXT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    member_id INT REFERENCES project_members(member_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    assigned_date TIMESTAMP,
    deadline_date TIMESTAMP,
    completion_percentage INT,
    is_urgent BOOLEAN DEFAULT FALSE,
    notes_log TEXT,
    reviewer_name TEXT
);
INSERT INTO organizations (org_id, org_name, region_code, contact_email) VALUES (1, 'Global Tech', 'NA', 'contact@globaltech.com');
INSERT INTO projects (project_id, org_id, project_name, project_code, budget, status_label) VALUES (101, 1, 'Alpha Migration', 'PRJ-001', 50000.00, 'IN_PROGRESS');
INSERT INTO project_members (member_id, project_id, user_full_name, role_title) VALUES (501, 101, 'John Doe', 'Lead Engineer');
INSERT INTO project_tasks (task_id, project_id, member_id, task_title, completion_percentage) VALUES (1001, 101, 501, 'Setup Schema', 100);
GRANT SELECT, INSERT, UPDATE ON organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE organizations ADD COLUMN tax_id TEXT;
ALTER TABLE organizations ADD COLUMN fiscal_year_start INT;
ALTER TABLE organizations ADD COLUMN physical_address TEXT;
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE organizations ADD COLUMN company_size_category TEXT;
ALTER TABLE organizations ADD COLUMN industry_sector TEXT;
ALTER TABLE organizations ADD COLUMN incorporation_country TEXT;
ALTER TABLE organizations ADD COLUMN primary_language TEXT;
ALTER TABLE organizations ADD COLUMN currency_code TEXT;
ALTER TABLE projects ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE projects ADD COLUMN client_contact_name TEXT;
ALTER TABLE projects ADD COLUMN secondary_manager TEXT;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE project_members ADD COLUMN birth_date DATE;
ALTER TABLE project_members ADD COLUMN office_location TEXT;
ALTER TABLE project_members ADD COLUMN linkedin_profile TEXT;
ALTER TABLE project_members ADD COLUMN certification_level TEXT;
ALTER TABLE project_members ADD COLUMN employment_type TEXT;
ALTER TABLE project_members ADD COLUMN primary_toolset TEXT;
ALTER TABLE project_members ADD COLUMN reporting_line TEXT;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_members ADD COLUMN termination_date DATE;
ALTER TABLE project_members ADD COLUMN clearance_level TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(8, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(8, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN blocking_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status TEXT;
ALTER TABLE project_tasks ADD COLUMN environment_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier TEXT;
ALTER TABLE project_tasks ADD COLUMN time_zone_offset TEXT