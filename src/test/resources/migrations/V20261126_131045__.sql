DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50),
    department_code VARCHAR(20),
    contact_phone VARCHAR(20),
    bio TEXT,
    last_login TIMESTAMP,
    failed_attempts INTEGER DEFAULT 0,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    manager_id INTEGER,
    created_on DATE DEFAULT CURRENT_DATE,
    department_head VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    floor_number INTEGER,
    building_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_manager_id INTEGER,
    department_id INTEGER REFERENCES company_departments(dept_id),
    total_budget NUMERIC(15, 2),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_phase VARCHAR(50),
    description TEXT,
    created_by_user_id INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_date DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level VARCHAR(20),
    department_id INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assignee_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50),
    due_date DATE,
    priority_rank INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    description TEXT,
    task_category VARCHAR(50),
    created_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_timestamp TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;

GRANT SELECT ON TABLE user_profiles TO analyst_user;
GRANT SELECT ON TABLE company_departments TO analyst_user;
GRANT SELECT ON TABLE projects TO analyst_user;
GRANT SELECT ON TABLE project_tasks TO analyst_user;

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE user_profiles ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN subscription_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN referral_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE user_profiles ADD COLUMN ip_address VARCHAR(45);

ALTER TABLE projects ADD COLUMN project_status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN payment_terms VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN time_spent_summary NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE company_departments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE company_departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN working_days_mask INTEGER;
ALTER TABLE company_departments ADD COLUMN operational_cost NUMERIC(15, 2);
ALTER TABLE company_departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_remote_capable BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN internal_notes TEXT;

ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_members ADD COLUMN leave_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN special_skills_list TEXT;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_tag VARCHAR(20)