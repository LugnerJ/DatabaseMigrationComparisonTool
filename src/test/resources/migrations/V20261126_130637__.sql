DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;
DROP USER IF EXISTS app_viewer;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    founded_year INT,
    hq_address TEXT,
    registration_number VARCHAR(100) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    department_name VARCHAR(255) NOT NULL,
    manager_name VARCHAR(255),
    budget NUMERIC(15, 2),
    floor_number INT
);
CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(50),
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    department_id INT REFERENCES company_departments(department_id),
    project_title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    budget_allocated NUMERIC(15, 2)
);
CREATE TABLE project_categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    category_code VARCHAR(10) UNIQUE,
    description TEXT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_description VARCHAR(255),
    join_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_user_id INT REFERENCES system_users(user_id),
    deadline TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INT,
    actual_hours INT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE companies TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE company_departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_categories TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_editor;
GRANT SELECT ON TABLE companies TO app_viewer;
GRANT SELECT ON TABLE projects TO app_viewer;
GRANT SELECT ON TABLE project_tasks TO app_viewer;
INSERT INTO companies (company_id, company_name, founded_year, hq_address, registration_number) VALUES (1, 'Tech Solutions Corp', 2010, '123 Tech Lane, Silicon Valley', 'REG-1001');
INSERT INTO company_departments (department_id, company_id, department_name, manager_name, budget, floor_number) VALUES (1, 1, 'Engineering', 'Alice Manager', 500000.00, 2);
INSERT INTO system_users (user_id, username, email, account_status, last_login) VALUES (1, 'jdoe', 'jdoe@example.com', 'ACTIVE', CURRENT_TIMESTAMP);
INSERT INTO system_users (user_id, username, email, account_status, last_login) VALUES (2, 'asmith', 'asmith@example.com', 'ACTIVE', CURRENT_TIMESTAMP);
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, bio, date_of_birth) VALUES (1, 1, 'John', 'Doe', 'Software Developer', '1990-01-01');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, bio, date_of_birth) VALUES (2, 2, 'Alice', 'Smith', 'Project Manager', '1985-05-15');
INSERT INTO projects (project_id, department_id, project_title, description, start_date, end_date, priority_level, budget_allocated) VALUES (1, 1, 'Migrate Database', 'Move legacy data to PostgreSQL 16', '2023-01-01', '2023-12-31', 1, 100000.00);
INSERT INTO project_categories (category_id, category_name, category_code, description) VALUES (1, 'Infrastructure', 'INF', 'System and Database infrastructure');
INSERT INTO project_members (member_id, project_id, user_id, role_description, join_date, is_lead) VALUES (1, 1, 1, 'Developer', '2023-01-02', FALSE);
INSERT INTO project_members (member_id, project_id, user_id, role_description, join_date, is_lead) VALUES (2, 1, 2, 'Lead Manager', '2023-01-02', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_user_id, deadline, status, estimated_hours, actual_hours) VALUES (1, 1, 'Schema Creation', 'Write migration script for tables', 1, '2023-02-01', 'COMPLETED', 40, 35);
INSERT INTO project_tasks (task_id, project_id, task_name, description, assigned_user_id, deadline, status, estimated_hours, actual_hours) VALUES (2, 1, 'User Setup', 'Create and secure user accounts', 2, '2023-02-15', 'IN_PROGRESS', 20, 10);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(500);
ALTER TABLE companies ADD COLUMN tax_id VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN color_hex CHAR(7);
ALTER TABLE project_members ADD COLUMN hours_per_week INT;
ALTER TABLE companies ADD COLUMN revenue_estimated NUMERIC(20, 2);
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(255);
ALTER TABLE system_users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INT REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT REFERENCES project_tasks(task_id);
ALTER TABLE project_members ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN industry_type VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN office_capacity INT;
ALTER TABLE system_users ADD COLUMN security_question TEXT;
ALTER TABLE user_profiles ADD COLUMN LinkedIn_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blockers_count INT DEFAULT 0;
ALTER TABLE project_categories ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE companies ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN work_shift_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN personal_website VARCHAR(500);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_categories ADD COLUMN icon_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);