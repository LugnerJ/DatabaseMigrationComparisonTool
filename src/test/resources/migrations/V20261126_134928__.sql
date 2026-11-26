DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS profile_settings;
DROP TABLE IF EXISTS user_credentials;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_admin;
DROP USER IF EXISTS report_viewer;
CREATE USER application_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2)
);
CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    status VARCHAR(20),
    created_date TIMESTAMP
);
CREATE TABLE user_credentials (
    cred_id INT PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    password_hash VARCHAR(512),
    last_login TIMESTAMP
);
CREATE TABLE profile_settings (
    profile_id INT PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    theme_preference VARCHAR(20),
    notifications_enabled BOOLEAN DEFAULT TRUE,
    timezone VARCHAR(50)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES company_departments(dept_id),
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_assigned VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority_level INT,
    due_date TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    action_type VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_credentials TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON profile_settings TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO application_admin;
GRANT SELECT ON organizations TO report_viewer;
GRANT SELECT ON company_departments TO report_viewer;
GRANT SELECT ON system_users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
INSERT INTO organizations (org_id, org_name) VALUES (1, 'Global Tech Corp');
INSERT INTO company_departments (dept_id, org_id, dept_name, budget) VALUES (1, 1, 'Engineering', 5000000.00);
INSERT INTO system_users (user_id, username, email, status, created_date) VALUES (1, 'admin_user', 'admin@tech.com', 'active', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, dept_id, project_name, start_date) VALUES (1, 1, 'Infrastructure Overhaul', '2023-01-01');
INSERT INTO project_tasks (task_id, project_id, task_title, priority_level) VALUES (1, 1, 'Database Migration', 1);
INSERT INTO audit_logs (log_id, user_id, action_type, ip_address) VALUES (1, 1, 'SYSTEM_INIT', '127.0.0.1');
INSERT INTO organizations (org_id, org_name) VALUES (2, 'Data Analytics Inc');
INSERT INTO company_departments (dept_id, org_id, dept_name, budget) VALUES (2, 2, 'Data Science', 3000000.00);
INSERT INTO system_users (user_id, username, email, status, created_date) VALUES (2, 'data_lead', 'lead@data.com', 'active', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, dept_id, project_name, start_date) VALUES (2, 2, 'AI Model Training', '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_title, priority_level) VALUES (2, 2, 'Clean Datasets', 2);
INSERT INTO audit_logs (log_id, user_id, action_type, ip_address) VALUES (2, 2, 'USER_LOGIN', '192.168.1.1');
INSERT INTO organizations (org_id, org_name) VALUES (3, 'Cloud Solutions Ltd');
INSERT INTO company_departments (dept_id, org_id, dept_name, budget) VALUES (3, 3, 'DevOps', 2000000.00);
INSERT INTO system_users (user_id, username, email, status, created_date) VALUES (3, 'devops_eng', 'dev@cloud.com', 'active', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, dept_id, project_name, start_date) VALUES (3, 3, 'Container Orchestration', '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_title, priority_level) VALUES (3, 3, 'Cluster Setup', 1);
INSERT INTO audit_logs (log_id, user_id, action_type, ip_address) VALUES (3, 3, 'TASK_UPDATE', '10.0.0.5');
INSERT INTO organizations (org_id, org_name) VALUES (4, 'Marketing Dynamics');
INSERT INTO company_departments (dept_id, org_id, dept_name, budget) VALUES (4, 4, 'Digital Marketing', 1500000.00);
INSERT INTO system_users (user_id, username, email, status, created_date) VALUES (4, 'marketing_mgr', 'mgr@market.com', 'active', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, dept_id, project_name, start_date) VALUES (4, 4, 'Brand Awareness Campaign', '2023-04-01');
INSERT INTO project_tasks (task_id, project_id, task_title, priority_level) VALUES (4, 4, 'Social Media Blast', 3);
INSERT INTO audit_logs (log_id, user_id, action_type, ip_address) VALUES (4, 4, 'REPORT_EXPORT', '172.16.0.10');
INSERT INTO organizations (org_id, org_name) VALUES (5, 'HR Solutions Group');
INSERT INTO company_departments (dept_id, org_id, dept_name, budget) VALUES (5, 5, 'Human Resources', 800000.00);
INSERT INTO system_users (user_id, username, email, status, created_date) VALUES (5, 'hr_admin', 'hr@hrsols.com', 'active', CURRENT_TIMESTAMP);
INSERT INTO projects (project_id, dept_id, project_name, start_date) VALUES (5, 5, 'Talent Acquisition', '2023-05-01');
INSERT INTO project_tasks (task_id, project_id, task_title, priority_level) VALUES (5, 5, 'Recruit Interns', 2);
INSERT INTO audit_logs (log_id, user_id, action_type, ip_address) VALUES (5, 5, 'USER_PROFILE_UPDATE', '10.0.0.20')