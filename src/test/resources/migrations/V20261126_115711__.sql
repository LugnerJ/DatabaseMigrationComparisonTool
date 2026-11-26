DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    last_login TIMESTAMP,
    bio TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    profile_picture_url VARCHAR(500),
    is_admin BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20)
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation NUMERIC(15, 2),
    established_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER DEFAULT 1,
    project_description TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    access_level VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER DEFAULT 1,
    estimated_hours NUMERIC(5, 1),
    actual_hours NUMERIC(5, 1)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    source_component VARCHAR(100),
    ip_address VARCHAR(45)
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON system_logs TO data_analyst_user;
INSERT INTO user_profiles (username, email, bio) VALUES ('admin_root', 'admin@example.com', 'System Administrator');
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building B', 250000.00);
INSERT INTO projects (project_name, start_date, department_id, project_description) VALUES ('Cloud Migration', '2023-01-01', 1, 'Moving legacy databases to cloud');
INSERT INTO projects (project_name, start_date, department_id, project_description) VALUES ('Q4 Sales Drive', '2023-10-01', 2, 'Annual sales performance project');
INSERT INTO project_tasks (project_id, task_title, due_date, estimated_hours) VALUES (1, 'Schema Design', '2023-02-01', 40.0);
INSERT INTO project_tasks (project_id, task_title, due_date, estimated_hours) VALUES (1, 'Data Backup', '2023-02-15', 20.0);
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Migration started', 'Installer');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Tables created successfully', 'Installer');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Users created', 'Installer');
ALTER TABLE user_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE system_logs ALTER COLUMN timestamp SET DEFAULT CURRENT_TIMESTAMP;
INSERT INTO user_profiles (username, email) VALUES ('dev_user_01', 'dev01@example.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_user_02', 'dev02@example.com');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 3, 'Junior Developer');
UPDATE projects SET completion_percentage = 10 WHERE project_id = 1;
UPDATE projects SET priority_level = 5 WHERE project_id = 2;
INSERT INTO system_logs (log_level, message, source_component) VALUES ('DEBUG', 'Initial dummy data inserted', 'Installer');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Permissions applied to project_manager_user', 'Security');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Permissions applied to data_analyst_user', 'Security');
INSERT INTO system_logs (log_level, message, source_component) VALUES ('INFO', 'Migration complete', 'Installer')