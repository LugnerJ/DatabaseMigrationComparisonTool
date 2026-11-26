DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_admin;
DROP USER IF EXISTS service_app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE app_users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES app_users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES app_users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES app_users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'open'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES app_users(id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES app_users(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE USER service_app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO app_users (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO app_users (username, email, department_id) VALUES ('john_doe', 'john.doe@corp.com', 1);
INSERT INTO app_users (username, email, department_id) VALUES ('jane_smith', 'jane.smith@corp.com', 2);

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'Admin', 'Root', 'Superuser account');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'John', 'Doe', 'Senior Developer');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (3, 'Jane', 'Smith', 'HR Manager');

INSERT INTO projects (title, description, start_date, budget, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem to cloud', '2023-01-01', 50000.00, 1);
INSERT INTO projects (title, description, start_date, budget, manager_id) VALUES ('HR Portal', 'New employee portal', '2023-02-15', 25000.00, 3);

INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'Setup VPC', 2, 5);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'Setup IAM', 2, 4);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (2, 'Design UI', 3, 3);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial task creation');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Working on it');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Need access logs');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Make it blue');

ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE app_users ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE app_users ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE app_users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);