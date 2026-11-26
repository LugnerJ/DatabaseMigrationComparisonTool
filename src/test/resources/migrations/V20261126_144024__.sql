DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_viewer;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    founded_year INT,
    headquarters_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    department_name VARCHAR(255) NOT NULL,
    budget_allocation DECIMAL(15, 2),
    manager_name VARCHAR(100)
);
CREATE TABLE system_users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20),
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id INT PRIMARY KEY,
    user_id INT UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    company_id INT REFERENCES companies(company_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT
);
CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES system_users(user_id),
    role_description VARCHAR(100),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES system_users(user_id),
    task_name VARCHAR(255),
    estimated_hours INT,
    actual_hours INT,
    status VARCHAR(50)
);
CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    action_type VARCHAR(100),
    table_affected VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
GRANT SELECT ON companies TO app_viewer;
GRANT SELECT ON company_departments TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_admin;
ALTER TABLE companies ADD COLUMN region VARCHAR(100);
ALTER TABLE companies ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE system_users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
INSERT INTO companies (company_id, name, founded_year, headquarters_city) VALUES (1, 'Tech Innovations', 2010, 'Berlin');
INSERT INTO companies (company_id, name, founded_year, headquarters_city) VALUES (2, 'Green Solutions', 2015, 'Munich');
INSERT INTO system_users (user_id, username, email, account_status) VALUES (1, 'admin_user', 'admin@tech.com', 'active');
INSERT INTO system_users (user_id, username, email, account_status) VALUES (2, 'viewer_user', 'viewer@tech.com', 'active');
INSERT INTO projects (project_id, company_id, project_name, priority_level) VALUES (101, 1, 'Cloud Migration', 1);
INSERT INTO projects (project_id, company_id, project_name, priority_level) VALUES (102, 2, 'Renewable Energy R&D', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, status) VALUES (1001, 101, 1, 'Analyze Infrastructure', 'Completed');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, status) VALUES (1002, 101, 1, 'Backup Database', 'In Progress');
INSERT INTO audit_logs (log_id, user_id, action_type, table_affected, details) VALUES (1, 1, 'LOGIN', 'system_users', 'User admin_user logged in');
INSERT INTO audit_logs (log_id, user_id, action_type, table_affected, details) VALUES (2, 2, 'VIEW', 'projects', 'User viewer_user accessed projects');
INSERT INTO company_departments (department_id, company_id, department_name, budget_allocation) VALUES (1, 1, 'Development', 500000.00);
INSERT INTO company_departments (department_id, company_id, department_name, budget_allocation) VALUES (2, 1, 'Operations', 250000.00);
INSERT INTO project_members (membership_id, project_id, user_id, role_description) VALUES (1, 101, 1, 'Lead Architect');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (1, 1, 'John', 'Doe');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name) VALUES (2, 2, 'Jane', 'Smith');
UPDATE projects SET progress_percentage = 25 WHERE project_id = 101;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 102;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE company_departments SET manager_name = 'Alice Johnson' WHERE department_id = 1;
UPDATE companies SET is_active = TRUE WHERE company_id = 1;
UPDATE project_tasks SET status = 'Done' WHERE task_id = 1001;