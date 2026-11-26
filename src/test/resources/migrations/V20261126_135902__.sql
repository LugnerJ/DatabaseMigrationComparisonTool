DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_read_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    established_date DATE,
    registration_number VARCHAR(50) UNIQUE,
    headquarters_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50),
    website_url VARCHAR(255),
    notes TEXT
);

CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget_allocation DECIMAL(15, 2),
    manager_name VARCHAR(100),
    floor_number INT,
    is_remote_friendly BOOLEAN DEFAULT FALSE
);

CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    account_status VARCHAR(20) DEFAULT 'active',
    failed_login_attempts INT DEFAULT 0,
    password_hash VARCHAR(255)
);

CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferred_language VARCHAR(10),
    theme_preference VARCHAR(20),
    avatar_url VARCHAR(255)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level VARCHAR(20),
    estimated_cost DECIMAL(15, 2),
    actual_cost DECIMAL(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocated INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES system_users(user_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INT DEFAULT 0,
    severity_level VARCHAR(20),
    is_blocker BOOLEAN DEFAULT FALSE,
    tags VARCHAR(255)
);

ALTER TABLE companies ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE companies ADD COLUMN compliance_level INT;
ALTER TABLE companies ADD COLUMN total_employees INT;
ALTER TABLE companies ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN region_code VARCHAR(5);
ALTER TABLE companies ADD COLUMN revenue_last_year DECIMAL(15, 2);
ALTER TABLE companies ADD COLUMN market_cap DECIMAL(15, 2);
ALTER TABLE companies ADD COLUMN incorporation_country VARCHAR(50);
ALTER TABLE companies ADD COLUMN secondary_tax_id VARCHAR(50);
ALTER TABLE companies ADD COLUMN duns_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE system_users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE system_users ADD COLUMN city VARCHAR(100);
ALTER TABLE system_users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE system_users ADD COLUMN sso_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO companies (company_id, company_name) VALUES (1, 'Global Tech Solutions');
INSERT INTO system_users (user_id, username, email) VALUES (1, 'admin_user', 'admin@tech.com');
INSERT INTO projects (project_id, project_title, company_id) VALUES (1, 'Cloud Migration', 1);
INSERT INTO company_departments (department_id, company_id, department_name) VALUES (1, 1, 'Engineering');
INSERT INTO user_profiles (profile_id, user_id, first_name) VALUES (1, 1, 'John');
INSERT INTO project_members (assignment_id, project_id, user_id) VALUES (1, 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (1, 1, 'Setup DB');

SELECT COUNT(*) FROM companies;
SELECT COUNT(*) FROM system_users;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM company_departments;
SELECT COUNT(*) FROM user_profiles;
SELECT COUNT(*) FROM project_members;
SELECT COUNT(*) FROM project_tasks;

COMMENT ON TABLE companies IS 'Main entity for client businesses';
COMMENT ON TABLE system_users IS 'Application authentication table';
COMMENT ON TABLE projects IS 'Client work projects';
COMMENT ON COLUMN companies.company_name IS 'Official business name';
COMMENT ON COLUMN system_users.email IS 'Primary contact email address';
COMMENT ON COLUMN projects.status IS 'Current project lifecycle state';