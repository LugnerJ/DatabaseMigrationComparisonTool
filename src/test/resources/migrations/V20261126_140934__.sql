DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organizations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    headquarters_city VARCHAR(100)
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    account_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    employee_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority_level INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    description TEXT,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE junior_dev;

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_user;
GRANT junior_dev TO dev_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON organizations TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, UPDATE ON project_tasks TO junior_dev;

INSERT INTO organizations (org_name, tax_identifier, headquarters_city) VALUES ('Global Tech Solutions', 'TX-998877', 'New York');
INSERT INTO user_profiles (org_id, username, email_address, first_name, last_name, employee_grade) VALUES (1, 'admin_user', 'admin@tech.com', 'System', 'Admin', 10);
INSERT INTO projects (org_id, project_name, budget, start_date, status_code, manager_id) VALUES (1, 'Cloud Migration', 500000.00, '2023-01-01', 'ACTIVE', 1);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to, description, estimated_hours) VALUES (1, 'Setup AWS environment', 1, 1, 'Configure VPC and subnets', 40);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to, description, estimated_hours) VALUES (1, 'Database Schema Design', 2, 1, 'Define table structures', 20);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to, description, estimated_hours) VALUES (1, 'API Documentation', 3, 1, 'Write swagger specs', 15);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to, description, estimated_hours) VALUES (1, 'UI Mockups', 4, 1, 'Design user interfaces', 30);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to, description, estimated_hours) VALUES (1, 'User Testing', 5, 1, 'Conduct UAT', 25);
INSERT INTO project_tasks (project_id, task_name, priority_level, assigned_to, description, estimated_hours) VALUES (1, 'Final Deployment', 1, 1, 'Production release', 10);

ALTER TABLE organizations ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN bio_text TEXT;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE organizations ADD COLUMN website_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN bug_severity INTEGER;
ALTER TABLE organizations ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE organizations ADD COLUMN established_year INTEGER;
ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_identifier VARCHAR(50);
ALTER TABLE organizations ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN qas_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN ticket_category VARCHAR(50);
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN department_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE organizations ADD COLUMN is_publicly_traded BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE organizations ADD COLUMN company_mission TEXT;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE organizations ADD COLUMN current_ceo VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN primary_skillset VARCHAR(200);
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN code_review_status VARCHAR(50);
ALTER TABLE organizations ADD COLUMN is_subsidiary BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN hourly_rate_internal NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN main_office_address TEXT;
ALTER TABLE user_profiles ADD COLUMN active_status_boolean BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE organizations ADD COLUMN foundation_date DATE;
ALTER TABLE user_profiles ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE organizations ADD COLUMN license_key VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE organizations ADD COLUMN custom_theme_color VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN platform_framework VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN compliance_check_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN default_currency VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN github_username VARCHAR(100);
ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN testing_framework_name VARCHAR(50);
ALTER TABLE organizations ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN final_verdict_code VARCHAR(10);
ALTER TABLE organizations ADD COLUMN support_email_address VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN work_item_type VARCHAR(20)