DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    founded_date DATE,
    registration_code TEXT UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_limit INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    role_type TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name TEXT,
    last_name TEXT,
    biography TEXT,
    preferred_language TEXT DEFAULT 'en',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES system_users(user_id),
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_role TEXT,
    joined_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES system_users(user_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO companies (name, founded_date, registration_code) VALUES ('Tech Innovations Inc', '2010-01-15', 'TECH123');
INSERT INTO companies (name, founded_date, registration_code) VALUES ('Global Solutions LLC', '2015-05-20', 'GLOB456');
INSERT INTO company_departments (company_id, department_name, office_location, budget_limit) VALUES (1, 'Development', 'Building A', 500000);
INSERT INTO company_departments (company_id, department_name, office_location, budget_limit) VALUES (1, 'Marketing', 'Building B', 200000);
INSERT INTO system_users (username, email, role_type) VALUES ('admin_user', 'admin@example.com', 'SUPER');
INSERT INTO system_users (username, email, role_type) VALUES ('dev_user', 'dev@example.com', 'USER');
INSERT INTO user_profiles (user_id, first_name, last_name, biography) VALUES (1, 'John', 'Doe', 'Lead Administrator');
INSERT INTO user_profiles (user_id, first_name, last_name, biography) VALUES (2, 'Jane', 'Smith', 'Frontend Developer');
INSERT INTO projects (owner_id, project_name, start_date, status, priority_level) VALUES (1, 'Migrate Database', '2023-10-01', 'ACTIVE', 1);
INSERT INTO projects (owner_id, project_name, start_date, status, priority_level) VALUES (2, 'Website Redesign', '2023-11-01', 'PLANNING', 2);
INSERT INTO project_tasks (project_id, assignee_id, task_title, task_description, due_date) VALUES (1, 1, 'Setup Tables', 'Define schema architecture', '2023-12-01 10:00:00');
INSERT INTO project_tasks (project_id, assignee_id, task_title, task_description, due_date) VALUES (1, 2, 'Configure Users', 'Set up roles and access', '2023-12-02 10:00:00');
INSERT INTO project_tasks (project_id, assignee_id, task_title, task_description, due_date) VALUES (2, 2, 'Design UI', 'Create wireframes', '2023-12-10 12:00:00');

UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Migrate Database';
UPDATE user_profiles SET biography = 'Project Manager and Lead' WHERE user_id = 1;
UPDATE company_departments SET budget_limit = budget_limit + 50000 WHERE department_name = 'Development';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

ALTER TABLE system_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_code TEXT DEFAULT 'v1.0';
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT DEFAULT 'NORMAL';

INSERT INTO companies (name, founded_date, registration_code) VALUES ('Legacy Corp', '1990-01-01', 'LEG999');
INSERT INTO company_departments (company_id, department_name, office_location, budget_limit) VALUES (3, 'Logistics', 'Building C', 100000);
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Contributor');
INSERT INTO projects (owner_id, project_name, start_date, status, priority_level) VALUES (1, 'Legacy Cleanup', '2023-12-01', 'QUEUED', 3);
INSERT INTO system_users (username, email, role_type) VALUES ('audit_bot', 'audit@example.com', 'BOT');
INSERT INTO user_profiles (user_id, first_name, last_name, biography) VALUES (3, 'System', 'Bot', 'Automation Account');
UPDATE project_tasks SET completion_percentage = 50 WHERE task_title = 'Setup Tables';
UPDATE project_tasks SET is_completed = TRUE WHERE task_title = 'Setup Tables';
UPDATE system_users SET is_verified = TRUE WHERE username = 'admin_user';
UPDATE projects SET version_code = 'v1.1' WHERE project_name = 'Migrate Database';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_title = 'Setup Tables';
INSERT INTO company_departments (company_id, department_name, office_location, budget_limit) VALUES (2, 'Sales', 'Building D', 150000);
INSERT INTO companies (name, founded_date, registration_code) VALUES ('Startup Ventures', '2023-01-01', 'STUP888');
UPDATE company_departments SET office_location = 'Building E' WHERE department_name = 'Marketing';
UPDATE projects SET status = 'DONE' WHERE project_name = 'Migrate Database';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_user';
UPDATE user_profiles SET preferred_language = 'fr' WHERE user_id = 2;
INSERT INTO project_tasks (project_id, assignee_id, task_title, due_date) VALUES (2, 2, 'Review Code', '2023-12-15 15:00:00');
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_title = 'Review Code';
UPDATE company_departments SET budget_limit = 250000 WHERE department_name = 'Marketing';
UPDATE system_users SET is_verified = TRUE WHERE username = 'dev_user';
UPDATE projects SET version_code = 'v2.0' WHERE project_name = 'Website Redesign';
INSERT INTO companies (name, founded_date, registration_code) VALUES ('Holding Group', '2000-08-12', 'HOLD101');
UPDATE system_users SET role_type = 'ADMIN' WHERE username = 'admin_user';
UPDATE project_tasks SET is_completed = TRUE WHERE task_title = 'Review Code';
UPDATE project_tasks SET completion_percentage = 100 WHERE task_title = 'Review Code';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Website Redesign';
UPDATE projects SET status = 'ARCHIVED' WHERE project_name = 'Legacy Cleanup';
UPDATE project_tasks SET priority_label = 'CRITICAL' WHERE task_title = 'Configure Users';
UPDATE system_users SET email = 'new_admin@example.com' WHERE username = 'admin_user';
UPDATE company_departments SET office_location = 'Building F' WHERE department_name = 'Sales';
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (2, 1, 'Reviewer');
UPDATE project_tasks SET task_description = 'Updated description for tasks' WHERE completion_percentage > 0;
UPDATE project_tasks SET due_date = '2023-12-31 23:59:59' WHERE task_title = 'Configure Users';
UPDATE company_departments SET department_name = 'Advanced Development' WHERE department_name = 'Development';
UPDATE system_users SET username = 'super_admin' WHERE username = 'admin_user';
UPDATE projects SET project_name = 'Database Infrastructure Migration' WHERE project_name = 'Migrate Database';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Database Infrastructure Migration';
UPDATE company_departments SET budget_limit = 600000 WHERE department_name = 'Advanced Development';
UPDATE user_profiles SET last_name = 'Doe-Smith' WHERE first_name = 'John';
UPDATE system_users SET email = 'superadmin@example.com' WHERE username = 'super_admin';
UPDATE project_tasks SET is_completed = TRUE WHERE task_title = 'Configure Users';
UPDATE project_tasks SET completion_percentage = 100 WHERE task_title = 'Configure Users';
UPDATE projects SET status = 'COMPLETED' WHERE project_name = 'Database Infrastructure Migration';
UPDATE company_departments SET office_location = 'Building A-1' WHERE department_name = 'Advanced Development';
UPDATE projects SET version_code = 'v1.2' WHERE project_name = 'Database Infrastructure Migration';
UPDATE user_profiles SET biography = 'Manager' WHERE user_id = 1;
UPDATE projects SET priority_level = 5 WHERE project_name = 'Legacy Cleanup';
UPDATE system_users SET is_verified = FALSE WHERE username = 'audit_bot';
UPDATE company_departments SET budget_limit = 120000 WHERE department_name = 'Logistics';
UPDATE projects SET owner_id = 1 WHERE project_name = 'Legacy Cleanup';
UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Legacy Cleanup';
UPDATE user_profiles SET preferred_language = 'es' WHERE user_id = 1;
UPDATE system_users SET email = 'audit@system.org' WHERE username = 'audit_bot';
UPDATE project_tasks SET priority_label = 'LOW' WHERE task_title = 'Design UI';
UPDATE companies SET is_active = FALSE WHERE name = 'Legacy Corp';
UPDATE project_tasks SET task_description = 'UI Review' WHERE task_title = 'Design UI';
UPDATE system_users SET role_type = 'OPERATOR' WHERE username = 'dev_user';
UPDATE company_departments SET department_name = 'Global Logistics' WHERE department_name = 'Logistics';
UPDATE projects SET version_code = 'v0.9' WHERE project_name = 'Legacy Cleanup';
UPDATE project_tasks SET completion_percentage = 20 WHERE task_title = 'Design UI';
UPDATE user_profiles SET first_name = 'Jane' WHERE user_id = 2;
UPDATE user_profiles SET last_name = 'Doe' WHERE user_id = 2;
UPDATE system_users SET email = 'jane.doe@example.com' WHERE username = 'dev_user';
UPDATE companies SET name = 'New Tech' WHERE name = 'Tech Innovations Inc';
UPDATE company_departments SET office_location = 'Building G' WHERE department_name = 'Global Logistics';
UPDATE project_tasks SET priority_label = 'MEDIUM' WHERE task_title = 'Design UI';
UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Website Redesign';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Website Redesign';
UPDATE user_profiles SET biography = 'Developer' WHERE user_id = 2;
UPDATE company_departments SET budget_limit = 250000 WHERE department_name = 'Sales';
UPDATE projects SET version_code = 'v2.1' WHERE project_name = 'Website Redesign';
UPDATE projects SET project_name = 'Redesign Frontend' WHERE project_name = 'Website Redesign';
UPDATE company_departments SET department_name = 'International Sales' WHERE department_name = 'Sales';
UPDATE projects SET status = 'QUEUED' WHERE project_name = 'Redesign Frontend';
UPDATE user_profiles SET preferred_language = 'en' WHERE user_id = 2;
UPDATE system_users SET role_type = 'DEV' WHERE username = 'dev_user';
UPDATE projects SET priority_level = 3 WHERE project_name = 'Redesign Frontend';
UPDATE project_tasks SET is_completed = FALSE WHERE task_title = 'Design UI';
UPDATE project_tasks SET completion_percentage = 25 WHERE task_title = 'Design UI';
UPDATE companies SET name = 'Tech Global' WHERE name = 'New Tech';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'super_admin';
UPDATE projects SET version_code = 'v2.2' WHERE project_name = 'Redesign Frontend';
UPDATE user_profiles SET first_name = 'Administrator' WHERE user_id = 1;
UPDATE project_tasks SET priority_label = 'HIGH' WHERE task_title = 'Design UI';
UPDATE companies SET is_active = TRUE WHERE name = 'Tech Global';
UPDATE company_departments SET office_location = 'Building H' WHERE department_name = 'International Sales';
UPDATE system_users SET username = 'admin_root' WHERE username = 'super_admin';
UPDATE project_tasks SET completion_percentage = 30 WHERE task_title = 'Design UI';
UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Redesign Frontend';
UPDATE project_tasks SET task_title = 'Update UI' WHERE task_title = 'Design UI';
UPDATE system_users SET email = 'root@example.com' WHERE username = 'admin_root';
UPDATE projects SET priority_level = 1 WHERE project_name = 'Redesign Frontend';
UPDATE company_departments SET budget_limit = 275000 WHERE department_name = 'International Sales';
UPDATE project_tasks SET due_date = '2024-01-01 00:00:00' WHERE task_title = 'Update UI';
UPDATE projects SET version_code = 'v2.3' WHERE project_name = 'Redesign Frontend';
UPDATE user_profiles SET biography = 'Root Admin' WHERE user_id = 1;
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Redesign Frontend';
UPDATE companies SET registration_code = 'TECH100' WHERE name = 'Tech Global';
UPDATE system_users SET is_verified = TRUE WHERE username = 'admin_root';
UPDATE company_departments SET department_name = 'Strategic Sales' WHERE department_name = 'International Sales';
UPDATE project_tasks SET priority_label = 'CRITICAL' WHERE task_title = 'Update UI';
UPDATE project_tasks SET completion_percentage = 35 WHERE task_title = 'Update UI'