DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_code INT
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    bio TEXT,
    phone_number VARCHAR(50),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    profile_picture_url VARCHAR(512),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_code VARCHAR(50),
    priority_level INT,
    status_code VARCHAR(20),
    is_confidential BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT,
    is_internal BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES system_users(user_id),
    project_id INT REFERENCES company_projects(project_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES company_projects(project_id),
    assigned_to INT REFERENCES system_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    task_priority INT,
    dependency_task_id INT
);
ALTER TABLE system_users ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE system_users ADD COLUMN authentication_type VARCHAR(50) DEFAULT 'password';
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN project_manager_id INT;
ALTER TABLE company_projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN project_tags VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN audit_trail_info VARCHAR(2000);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE project_categories ADD COLUMN created_by_user_id INT;
GRANT SELECT, INSERT, UPDATE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE ON company_projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_categories TO application_svc;
GRANT SELECT, INSERT, UPDATE ON user_projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
INSERT INTO system_users (username, email, internal_code) VALUES ('admin_root', 'admin@local.test', 9999);
INSERT INTO company_projects (project_name, budget, status_code) VALUES ('Alpha Infrastructure', 500000.00, 'PLANNING');
INSERT INTO company_projects (project_name, budget, status_code) VALUES ('Beta Integration', 1200000.00, 'ACTIVE');
INSERT INTO company_projects (project_name, budget, status_code) VALUES ('Gamma Analytics', 85000.00, 'COMPLETED');
INSERT INTO company_projects (project_name, budget, status_code) VALUES ('Delta Migration', 250000.00, 'ON_HOLD');
INSERT INTO company_projects (project_name, budget, status_code) VALUES ('Epsilon Cloud', 900000.00, 'PLANNING');
INSERT INTO project_categories (category_name, description) VALUES ('Software Development', 'Programming and architecture tasks');
INSERT INTO project_categories (category_name, description) VALUES ('Infrastructure', 'Servers and networking');
INSERT INTO project_categories (category_name, description) VALUES ('Data Science', 'Machine learning and analytics');
INSERT INTO project_categories (category_name, description) VALUES ('Human Resources', 'Internal employee management');
INSERT INTO project_categories (category_name, description) VALUES ('Compliance', 'Legal and audit requirements');
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Init Repo', 'Initialize git repositories', 2);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Define Schema', 'Create primary database tables', 8);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Write Migrations', 'Develop SQL migration scripts', 16);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Test Connectivity', 'Verify DB connection strings', 4);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Deploy to Dev', 'Ship to dev environment', 6);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Unit Testing', 'Automated code tests', 20);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Integration Tests', 'Full stack connectivity', 12);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Performance Review', 'Assess database latency', 5);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Documentation', 'Write API docs', 10);
INSERT INTO project_tasks (task_name, task_description, estimated_hours) VALUES ('Final Review', 'Management signoff', 3);
SELECT count(*) FROM system_users;
SELECT count(*) FROM company_projects;
SELECT count(*) FROM project_tasks;