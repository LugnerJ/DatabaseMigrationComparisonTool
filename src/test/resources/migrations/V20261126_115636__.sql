DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS client_details;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS user_access_tokens;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE TABLE user_access_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    token_hash VARCHAR(512) NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(1024),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(50),
    entity_name VARCHAR(100),
    entity_id INTEGER,
    log_details TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE client_details (
    client_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    registration_date DATE,
    revenue_tier INTEGER
);
CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    client_id INTEGER NOT NULL,
    full_name VARCHAR(255),
    email VARCHAR(255),
    phone_number VARCHAR(50),
    FOREIGN KEY (client_id) REFERENCES client_details(client_id)
);
CREATE TABLE company_employees (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    hire_date DATE,
    job_title VARCHAR(100),
    salary NUMERIC(15, 2)
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    FOREIGN KEY (manager_id) REFERENCES company_employees(employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    client_id INTEGER,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    FOREIGN KEY (client_id) REFERENCES client_details(client_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES company_employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_title VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    hours_allocated NUMERIC(5, 2),
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (employee_id) REFERENCES company_employees(employee_id)
);
ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE system_users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN website_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(100);
ALTER TABLE client_details ADD COLUMN tax_id VARCHAR(100);
ALTER TABLE client_details ADD COLUMN account_manager_id INTEGER;
ALTER TABLE client_details ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE client_details ADD COLUMN credit_limit NUMERIC(15, 2);
ALTER TABLE client_details ADD COLUMN terms_conditions_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE company_employees ADD COLUMN email_address VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE company_employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE company_employees ADD COLUMN reports_to_id INTEGER;
ALTER TABLE company_employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;