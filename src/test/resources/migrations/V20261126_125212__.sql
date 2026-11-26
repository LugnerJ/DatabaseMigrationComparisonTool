DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    failed_attempts INTEGER DEFAULT 0,
    account_status VARCHAR(20) DEFAULT 'active'
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    preferences TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planning'
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
INSERT INTO departments (name, code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('john_doe', 'john@example.com', 1);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO projects (name, description, start_date, department_id) VALUES ('Migration Project', 'Database migration task', '2023-01-01', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Schema design', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Role setup', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Data import', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Verification', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
ALTER TABLE users ADD COLUMN full_name TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
UPDATE users SET full_name = 'John Doe' WHERE username = 'john_doe';
UPDATE projects SET version_tag = 'v1.0.0' WHERE id = 1;
UPDATE departments SET internal_contact = 'HR-Department' WHERE code = 'HR';
UPDATE project_tasks SET priority_level = 1 WHERE id = 1;
UPDATE user_profiles SET secondary_email = 'john.d@company.com' WHERE user_id = 2;
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (1, 'Final cleanup', 1, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (1, 'Backup generation', 1, 2);
INSERT INTO projects (name, description, start_date, department_id, version_tag) VALUES ('Support Portal', 'Help desk software', '2023-06-01', 2, 'v0.5.0');
INSERT INTO users (username, email, department_id, full_name) VALUES ('sarah_smith', 'sarah@example.com', 2, 'Sarah Smith');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Sarah', 'Smith');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Requirements gathering', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'UI design', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'API integration', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Security review', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'QA testing', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'UAT signoff', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Deployment', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Documentation', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Post-launch support', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Bug fixing', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Version update', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Client feedback', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'System audit', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Data archival', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Security patch', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Performance tuning', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Scaling plan', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Monitoring setup', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Alerting', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Backup rotation', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Access control', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Log analysis', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Dashboard build', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Email alerts', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Template creation', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'API documentation', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'SDK update', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Language support', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Region config', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Timezone sync', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'User training', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Handbook update', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Onboarding video', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Welcome kit', 3, 3);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Process audit', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Goal setting', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Resource planning', 3, 2);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Budget review', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Risk assessment', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Compliance check', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Legal review', 3, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, priority_level) VALUES (2, 'Final signoff', 3, 1)