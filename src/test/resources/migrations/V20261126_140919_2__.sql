DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_reader;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER REFERENCES departments(id),
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferred_language VARCHAR(5),
    timezone VARCHAR(50)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    status VARCHAR(20) DEFAULT 'draft',
    start_date DATE,
    end_date DATE,
    metadata TEXT
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@example.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('hr_user', 'hr@example.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('fin_user', 'fin@example.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('sales_user', 'sales@example.com', 5);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'HR', 'Staff');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Finance', 'Analyst');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Sales', 'Rep');
INSERT INTO projects (name, owner_id, status) VALUES ('Initial Project', 1, 'active');
INSERT INTO projects (name, owner_id, status) VALUES ('Budget Planning', 2, 'planned');
INSERT INTO projects (name, owner_id, status) VALUES ('Sales Outreach', 4, 'in_progress');
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup Database', 5, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Submit fiscal report', 3, 3);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Review tax docs', 2, 3);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (3, 'Contact leads', 1, 4);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (3, 'Close contracts', 4, 4);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Migration started successfully');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 3, 'Report in review');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 4, 'Urgent deadline');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Waiting for signature');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 4, 'Doing good');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 4, 'Member');
UPDATE departments SET budget = 50000.00 WHERE code = 'ENG';
UPDATE departments SET budget = 25000.00 WHERE code = 'MKT';
UPDATE departments SET budget = 10000.00 WHERE code = 'HRM';
UPDATE departments SET budget = 75000.00 WHERE code = 'FIN';
UPDATE departments SET budget = 40000.00 WHERE code = 'SLS';
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level TEXT DEFAULT 'normal';
ALTER TABLE users RENAME COLUMN is_active TO status_active;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN description_short VARCHAR(500);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'open';
ALTER TABLE project_tasks ADD COLUMN completion_date DATE;
ALTER TABLE project_assignments ADD COLUMN permissions_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value NUMERIC(15,2);
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE users ADD COLUMN role_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE users ADD COLUMN auth_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN flag_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN color_code VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE project_tasks ADD COLUMN iteration_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN wiki_link TEXT;
ALTER TABLE project_tasks ADD COLUMN wiki_link TEXT;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45)