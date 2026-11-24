DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_read_only;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE,
    founded_date DATE DEFAULT CURRENT_DATE,
    active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    head_count INT DEFAULT 0,
    internal_code VARCHAR(10)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(user_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    event_type VARCHAR(100),
    log_message TEXT,
    ip_address VARCHAR(45),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO companies (name, tax_id, notes) VALUES ('Tech Corp', 'TC123456', 'Headquarters in Berlin');
INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@techcorp.com', 'hashed_pwd_001');
INSERT INTO company_departments (company_id, name, budget, internal_code) VALUES (1, 'Engineering', 500000.00, 'ENG-01');
INSERT INTO projects (company_id, title, status) VALUES (1, 'Cloud Migration', 'in_progress');
INSERT INTO system_logs (user_id, event_type, log_message) VALUES (1, 'INITIALIZATION', 'System tables and roles created successfully.');

ALTER TABLE users ADD COLUMN department_id INT REFERENCES company_departments(department_id);
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES users(user_id);
ALTER TABLE company_departments ADD COLUMN location VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE user_profiles ADD COLUMN language_pref VARCHAR(10) DEFAULT 'en';

INSERT INTO users (username, email, password_hash, department_id) VALUES ('dev_lead', 'lead@techcorp.com', 'hashed_pwd_002', 1);
INSERT INTO projects (company_id, title, manager_id, status) VALUES (1, 'Legacy Refactor', 2, 'planned');
INSERT INTO project_tasks (project_id, assignee_id, title, status, estimated_hours) VALUES (2, 2, 'Cleanup unused imports', 'pending', 10);
INSERT INTO system_logs (user_id, event_type, log_message) VALUES (2, 'PROJECT_CREATION', 'User 2 created new project.');
INSERT INTO system_logs (user_id, event_type, log_message) VALUES (1, 'AUDIT', 'Migrating columns for structural optimization');
INSERT INTO system_logs (user_id, event_type, log_message) VALUES (1, 'COMPLETED', 'Migration batch 1 execution finalized');

SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM company_departments;
SELECT count(*) FROM system_logs;
SELECT * FROM companies WHERE active = TRUE;
SELECT * FROM projects WHERE status = 'in_progress';
SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM project_tasks WHERE estimated_hours > 5;
SELECT * FROM company_departments WHERE budget > 10000;
SELECT * FROM user_profiles WHERE language_pref = 'en';