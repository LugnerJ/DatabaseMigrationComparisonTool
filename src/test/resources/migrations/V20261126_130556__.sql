DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS guest_user;

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    bio_text TEXT,
    login_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    profile_id INTEGER REFERENCES user_profiles(profile_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_level INTEGER,
    job_title VARCHAR(150),
    reports_to INTEGER REFERENCES employees(employee_id),
    internal_code CHAR(10),
    office_location VARCHAR(50),
    emergency_contact VARCHAR(200)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    budget_allocation NUMERIC(15, 2),
    floor_number INTEGER,
    cost_center_code VARCHAR(20)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    join_date DATE,
    role_description TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    status_label VARCHAR(50),
    priority_level INTEGER,
    project_description TEXT,
    archive_status BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments_log TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    target_date DATE,
    completion_percentage INTEGER,
    sign_off_by INTEGER REFERENCES employees(employee_id),
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE ROLE analyst_role;
CREATE ROLE manager_role;
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO manager_role;
GRANT SELECT ON departments TO guest_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN skill_tags TEXT;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN financial_audit_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_contact_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN external_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_domain VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_resource_id VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_cycle_days INTEGER;

ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN code_review_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN feature_flag_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN rollback_instructions TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_complexity_score INTEGER;

ALTER TABLE user_profiles ADD COLUMN password_hash TEXT;
ALTER TABLE user_profiles ADD COLUMN salt_value TEXT;
ALTER TABLE user_profiles ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN two_factor_secret TEXT;
ALTER TABLE user_profiles ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN locale_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN theme_setting VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN terms_accepted BOOLEAN;
ALTER TABLE user_profiles ADD COLUMN terms_accepted_date TIMESTAMP WITH TIME ZONE;