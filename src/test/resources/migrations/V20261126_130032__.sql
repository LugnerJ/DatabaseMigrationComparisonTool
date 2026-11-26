DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tax_id TEXT UNIQUE,
    founded_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50)
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES companies(company_id),
    dept_name TEXT NOT NULL,
    floor_number INTEGER,
    budget NUMERIC(15, 2)
);
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    company_id INTEGER REFERENCES companies(company_id)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name TEXT,
    last_name TEXT,
    phone_number TEXT,
    bio TEXT,
    avatar_url TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES system_users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_name TEXT NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE ON companies TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON company_departments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON system_users TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user_01;
GRANT SELECT ON companies TO dev_user_02;
GRANT SELECT ON company_departments TO dev_user_02;
GRANT SELECT ON system_users TO dev_user_02;
GRANT SELECT ON user_profiles TO dev_user_02;
GRANT SELECT ON projects TO dev_user_02;
GRANT SELECT ON project_members TO dev_user_02;
GRANT SELECT ON project_tasks TO dev_user_02;
INSERT INTO companies (name, tax_id, founded_date, internal_code) VALUES ('Global Tech', 'TAX123', '2020-01-01', 'GT001');
INSERT INTO company_departments (company_id, dept_name, floor_number, budget) VALUES (1, 'Engineering', 2, 500000.00);
INSERT INTO system_users (username, email, company_id) VALUES ('admin_user', 'admin@example.com', 1);
INSERT INTO system_users (username, email, company_id) VALUES ('staff_user', 'staff@example.com', 1);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'John', 'Doe', 'System Administrator');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Jane', 'Smith', 'Software Engineer');
INSERT INTO projects (owner_id, title, status, priority) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Setup Infrastructure', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Database Schema', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'API Integration', 30);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Frontend Build', 50);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Authentication', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'User Authorization', 15);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Load Testing', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Documentation', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Unit Testing', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Integration Testing', 20);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Deployment', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, estimated_hours) VALUES (1, 2, 'Maintenance', 5);
ALTER TABLE companies ADD COLUMN industry_type TEXT;
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE system_users ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_ticket_link TEXT;
ALTER TABLE system_users ADD COLUMN phone_extension INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;