DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS app_read_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    headquarters_location TEXT,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE app_users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES app_users(id),
    bio TEXT,
    date_of_birth DATE,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT
);
CREATE TABLE user_projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(id),
    project_name TEXT NOT NULL,
    description TEXT,
    priority_level INTEGER,
    deadline DATE
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES user_projects(id),
    title TEXT NOT NULL,
    status TEXT,
    estimated_hours INTEGER,
    start_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    commenter_id INTEGER REFERENCES app_users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES user_projects(id),
    user_id INTEGER REFERENCES app_users(id),
    role_name TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_user;
INSERT INTO departments (name, headquarters_location, budget_limit) VALUES ('Engineering', 'Berlin', 5000000.00);
INSERT INTO departments (name, headquarters_location, budget_limit) VALUES ('Operations', 'Munich', 2500000.00);
INSERT INTO app_users (username, email, department_id) VALUES ('admin_user', 'admin@corp.internal', 1);
INSERT INTO app_users (username, email, department_id) VALUES ('ops_manager', 'manager@corp.internal', 2);
INSERT INTO user_projects (owner_id, project_name, description, priority_level) VALUES (1, 'Legacy Migration', 'Migrating DB schemas', 1);
INSERT INTO user_projects (owner_id, project_name, description, priority_level) VALUES (2, 'System Audit', 'Quarterly review', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup Tables', 'IN_PROGRESS', 40);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Data Import', 'PENDING', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Security Review', 'PENDING', 80);
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (1, 1, 'Waiting for network access.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (2, 2, 'Dependencies updated.');
INSERT INTO task_comments (task_id, commenter_id, comment_text) VALUES (3, 2, 'Audit logs prepared.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Manager');
ALTER TABLE app_users ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT DEFAULT 'NORMAL';
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE app_users ALTER COLUMN username SET NOT NULL;
ALTER TABLE user_projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN user_id SET NOT NULL;
INSERT INTO departments (name, headquarters_location, budget_limit) VALUES ('HR', 'Hamburg', 100000.00);
INSERT INTO departments (name, headquarters_location, budget_limit) VALUES ('Marketing', 'Paris', 750000.00);
INSERT INTO departments (name, headquarters_location, budget_limit) VALUES ('Sales', 'London', 1200000.00);
INSERT INTO app_users (username, email, department_id) VALUES ('hr_lead', 'hr@corp.internal', 3);
INSERT INTO app_users (username, email, department_id) VALUES ('mkt_lead', 'mkt@corp.internal', 4);
INSERT INTO app_users (username, email, department_id) VALUES ('sales_lead', 'sales@corp.internal', 5);
INSERT INTO user_projects (owner_id, project_name, description, priority_level) VALUES (3, 'Hiring Blitz', 'Q4 staffing', 3);
INSERT INTO user_projects (owner_id, project_name, description, priority_level) VALUES (4, 'Summer Campaign', 'New product launch', 1);
INSERT INTO user_projects (owner_id, project_name, description, priority_level) VALUES (5, 'Client Retention', 'Loyalty program', 2);
UPDATE app_users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE app_users SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE user_projects SET priority_level = 5 WHERE project_name = 'Legacy Migration';
UPDATE departments SET contact_email = 'finance@corp.internal' WHERE name = 'Operations';
UPDATE task_comments SET visibility_level = 2 WHERE visibility_level = 1;
UPDATE user_profiles SET internal_rank = 10 WHERE user_id = 1;
UPDATE project_assignments SET is_active = FALSE WHERE role_name = 'Manager';