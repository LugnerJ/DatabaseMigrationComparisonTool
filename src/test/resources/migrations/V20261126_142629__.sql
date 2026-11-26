DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organization_units (
    unit_id SERIAL PRIMARY KEY,
    unit_name VARCHAR(100) NOT NULL,
    parent_unit_id INTEGER,
    region_code VARCHAR(10),
    budget_limit NUMERIC(15, 2),
    CONSTRAINT fk_parent FOREIGN KEY (parent_unit_id) REFERENCES organization_units(unit_id)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    role_id INTEGER REFERENCES roles(role_id),
    unit_id INTEGER REFERENCES organization_units(unit_id),
    last_login TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    postal_code VARCHAR(20),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    owner_id INTEGER REFERENCES users(user_id),
    description TEXT
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    created_by INTEGER REFERENCES users(user_id),
    difficulty_score INTEGER,
    status VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_name VARCHAR(255),
    file_path TEXT,
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON organization_units TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_service_user;

GRANT SELECT ON roles TO data_analyst_user;
GRANT SELECT ON users TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE roles ALTER COLUMN role_name SET NOT NULL;
ALTER TABLE organization_units ALTER COLUMN unit_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE task_attachments ALTER COLUMN task_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;

INSERT INTO roles (role_name, access_level) VALUES ('Administrator', 10);
INSERT INTO roles (role_name, access_level) VALUES ('Manager', 5);
INSERT INTO roles (role_name, access_level) VALUES ('Developer', 2);
INSERT INTO organization_units (unit_name, region_code, budget_limit) VALUES ('Engineering', 'NA', 500000.00);
INSERT INTO organization_units (unit_name, region_code, budget_limit) VALUES ('HR', 'EU', 100000.00);
INSERT INTO users (username, email, password_hash, role_id) VALUES ('admin_user', 'admin@corp.com', 'hash_val_1', 1);
INSERT INTO projects (project_name, status, priority) VALUES ('Migration Project', 'Active', 1);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Database Schema Setup', 'In Progress');