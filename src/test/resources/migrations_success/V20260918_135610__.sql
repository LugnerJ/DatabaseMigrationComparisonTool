DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(1000)
);

CREATE TABLE companies (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_date DATE,
    industry VARCHAR(100),
    headquarters_city VARCHAR(100),
    country_code CHAR(2)
);

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(id),
    dept_name VARCHAR(150),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(id),
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255),
    description VARCHAR(2000),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE companies TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO migration_app_user;

INSERT INTO users (username, email, profile_data) VALUES ('admin_sys', 'admin@corp.internal', 'Super User Account');
INSERT INTO companies (name, tax_id, country_code) VALUES ('TechFlow Solutions', 'TAX-998877', 'US');
INSERT INTO company_departments (company_id, dept_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO projects (department_id, project_name, priority_level) VALUES (1, 'Cloud Migration Alpha', 5);
INSERT INTO project_tasks (project_id, task_name, description) VALUES (1, 'Database Schema Setup', 'Initialize the primary migration scripts');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN employee_count INTEGER;
ALTER TABLE companies ADD COLUMN revenue_last_year NUMERIC(18, 2);
ALTER TABLE companies ADD COLUMN is_public BOOLEAN;
ALTER TABLE companies ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(512);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_members ADD COLUMN note VARCHAR(500);
ALTER TABLE project_members ADD COLUMN department_ref_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;