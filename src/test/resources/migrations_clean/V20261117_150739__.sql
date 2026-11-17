DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    account_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login_attempt TIMESTAMP WITH TIME ZONE,
    failed_login_count INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    owner_user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    biography TEXT,
    date_of_birth DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2)
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    cost_center_code VARCHAR(50),
    manager_user_id INTEGER REFERENCES application_users(user_id),
    budget_allocation NUMERIC(15, 2),
    is_operational BOOLEAN DEFAULT TRUE,
    foundation_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_title VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    actual_end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 3,
    total_budget NUMERIC(15, 2)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES application_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON application_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT ON application_users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON company_departments TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
ALTER TABLE application_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE application_users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE application_users ADD COLUMN emergency_contact_phone VARCHAR(30);
ALTER TABLE application_users ADD COLUMN home_office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN passport_number VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN internal_rank VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN building_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_department VARCHAR(150);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_rating VARCHAR(20);
INSERT INTO application_users (username, email_address, access_level) VALUES ('admin_root', 'admin@enterprise.local', 99);
INSERT INTO company_departments (department_name, cost_center_code) VALUES ('Engineering', 'ENG-101');
INSERT INTO company_departments (department_name, cost_center_code) VALUES ('Human Resources', 'HR-202');
INSERT INTO projects (project_title, start_date, status) VALUES ('Migration Project Alpha', CURRENT_DATE, 'active');
INSERT INTO projects (project_title, start_date, status) VALUES ('Legacy System Cleanup', CURRENT_DATE, 'planned');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Initial Database Setup', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'User Migration Scripting', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Schema Optimization', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (2, 'Remove Unused Tables', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (2, 'Audit Old Records', FALSE);
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (2, 'Backup Final State', FALSE);