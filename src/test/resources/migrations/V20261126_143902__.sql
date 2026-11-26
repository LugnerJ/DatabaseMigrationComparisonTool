DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100) UNIQUE,
    headquarters_address VARCHAR(500)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    manager_name VARCHAR(255),
    internal_code VARCHAR(50)
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    last_login_attempt TIMESTAMP WITH TIME ZONE,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    owner_id INTEGER REFERENCES system_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    task_name VARCHAR(255),
    task_details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    due_date DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN founding_year INTEGER;
ALTER TABLE companies ADD COLUMN sector VARCHAR(100);
ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE companies ADD COLUMN registration_number VARCHAR(100);

ALTER TABLE system_users ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE system_users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN profile_picture_url TEXT;

ALTER TABLE projects ADD COLUMN configuration_settings TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN client_reference_id VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;

INSERT INTO companies (name, tax_identifier, headquarters_address, sector) VALUES ('Tech Corp', 'TC-9988', '123 Silicon Ave', 'Technology');
INSERT INTO system_users (username, email) VALUES ('admin', 'admin@example.com');
INSERT INTO projects (title, company_id, owner_id) VALUES ('Initial Migration Project', 1, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Setup Database', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Define Schema', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Implement Security', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Review Code', 5);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Deploy Instance', 8);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Document APIs', 12);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Performance Tuning', 25);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'User Acceptance Test', 10);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Load Testing', 15);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Final Release', 2);