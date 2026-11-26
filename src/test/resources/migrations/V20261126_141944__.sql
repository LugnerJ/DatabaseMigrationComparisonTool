DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    bio TEXT,
    department_id INT REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    is_verified BOOLEAN DEFAULT FALSE,
    pref_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES users_profiles(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users_profiles(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users_profiles(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    notes TEXT
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    entity_id INT,
    actor_id INT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payload TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT ON audit_logs TO service_app;

INSERT INTO departments (name, location) VALUES ('Engineering', 'Building A');
INSERT INTO departments (name, location) VALUES ('Marketing', 'Building B');
INSERT INTO departments (name, location) VALUES ('Human Resources', 'Building C');
INSERT INTO departments (name, location) VALUES ('Sales', 'Building D');
INSERT INTO departments (name, location) VALUES ('Legal', 'Building E');

INSERT INTO users_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@example.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('bob_mark', 'bob@example.com', 2);
INSERT INTO users_profiles (username, email, department_id) VALUES ('charlie_hr', 'charlie@example.com', 3);
INSERT INTO users_profiles (username, email, department_id) VALUES ('dave_sales', 'dave@example.com', 4);
INSERT INTO users_profiles (username, email, department_id) VALUES ('eve_legal', 'eve@example.com', 5);

INSERT INTO projects (title, description, budget, owner_id) VALUES ('Migration Alpha', 'Database upgrade project', 50000.00, 1);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Campaign Q4', 'Q4 Marketing strategy', 25000.00, 2);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Hiring Drive', 'Recruiting new talent', 10000.00, 3);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Expansion APAC', 'Market expansion', 100000.00, 4);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Compliance Review', 'Internal audit', 5000.00, 5);

INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Schema Design', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (1, 'Data Import', 1);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (2, 'Social Media Blast', 2);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (3, 'Post Job Ads', 3);
INSERT INTO project_tasks (project_id, title, assigned_to) VALUES (4, 'Legal Compliance Check', 5);

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_level INT DEFAULT 0;

INSERT INTO audit_logs (event_name, entity_id, actor_id, payload) VALUES ('INITIAL_SETUP', 0, 0, 'Migration completed');
INSERT INTO audit_logs (event_name, entity_id, actor_id, payload) VALUES ('USER_CREATED', 1, 1, 'Alice account initialized');
INSERT INTO audit_logs (event_name, entity_id, actor_id, payload) VALUES ('USER_CREATED', 2, 2, 'Bob account initialized');
INSERT INTO audit_logs (event_name, entity_id, actor_id, payload) VALUES ('PROJECT_CREATED', 1, 1, 'Project Alpha created');
INSERT INTO audit_logs (event_name, entity_id, actor_id, payload) VALUES ('PROJECT_CREATED', 2, 2, 'Project Campaign created');