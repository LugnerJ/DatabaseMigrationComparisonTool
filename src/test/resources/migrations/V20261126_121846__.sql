DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS application_users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS read_only_user;
DROP ROLE IF EXISTS read_write_user;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    deadline DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES application_users(user_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_critical BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON application_users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON user_projects TO analyst_role;

GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO developer_role;

GRANT analyst_role TO read_only_user;
GRANT developer_role TO read_write_user;

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;

ALTER TABLE application_users ADD COLUMN department_id INTEGER;
ALTER TABLE application_users ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE application_users ADD COLUMN access_level INTEGER;
ALTER TABLE application_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE application_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE application_users ADD COLUMN manager_user_id INTEGER;
ALTER TABLE application_users ADD COLUMN clearance_level INTEGER;
ALTER TABLE application_users ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE application_users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE application_users ADD COLUMN system_role VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);

ALTER TABLE user_profiles ADD COLUMN social_link_linkedin VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN social_link_github VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN address_street VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN address_city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN profile_picture_path TEXT;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN skill_set TEXT;

ALTER TABLE project_milestones ADD COLUMN progress_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN budget_impact_analysis TEXT;
ALTER TABLE project_milestones ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_milestones ADD COLUMN reference_doc_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN audit_log_entry TEXT;