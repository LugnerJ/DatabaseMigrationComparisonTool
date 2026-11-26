DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS base_users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE base_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation NUMERIC(15, 2)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES base_users(user_id),
    dept_id INTEGER REFERENCES company_departments(dept_id),
    job_title VARCHAR(255),
    hire_date DATE,
    performance_score INTEGER
);
CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    team_name VARCHAR(255)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    title VARCHAR(255),
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    commenter_id INTEGER REFERENCES base_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES system_projects(project_id),
    user_id INTEGER REFERENCES base_users(user_id),
    role_description VARCHAR(255)
);
GRANT SELECT, INSERT, UPDATE ON base_users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON system_projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_teams TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON base_users TO data_analyst_user;
GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON employee_profiles TO data_analyst_user;
GRANT SELECT ON system_projects TO data_analyst_user;
GRANT SELECT ON project_teams TO data_analyst_user;
GRANT SELECT ON project_milestones TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
ALTER TABLE base_users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE base_users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE base_users ADD COLUMN internal_rank INTEGER;
ALTER TABLE base_users ADD COLUMN office_building VARCHAR(100);
ALTER TABLE base_users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE company_departments ADD COLUMN manager_user_id INTEGER;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN is_active_branch BOOLEAN;
ALTER TABLE company_departments ADD COLUMN primary_language VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN certifications_list TEXT;
ALTER TABLE employee_profiles ADD COLUMN training_status VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN workspace_id VARCHAR(50);
ALTER TABLE system_projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE system_projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE system_projects ADD COLUMN documentation_url TEXT;
ALTER TABLE system_projects ADD COLUMN requires_audit BOOLEAN;
ALTER TABLE project_teams ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_teams ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE project_teams ADD COLUMN communication_channel VARCHAR(255);
ALTER TABLE project_teams ADD COLUMN meeting_day VARCHAR(20);
ALTER TABLE project_teams ADD COLUMN team_size_cap INTEGER;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_milestones ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_milestones ADD COLUMN resource_requirements TEXT;
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN is_critical_path BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE task_comments ADD COLUMN tag_list TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;