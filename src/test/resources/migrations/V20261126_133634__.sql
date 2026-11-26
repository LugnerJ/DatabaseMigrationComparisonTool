DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    preferences VARCHAR(1000)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_metadata (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    meta_key VARCHAR(100),
    meta_value VARCHAR(500),
    version_number INTEGER,
    environment VARCHAR(50)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);

INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('admin_user', 'admin@example.com', 1, 'John', 'Doe');
INSERT INTO users (username, email, department_id, first_name, last_name) VALUES ('analyst_01', 'analyst@example.com', 2, 'Jane', 'Smith');

INSERT INTO projects (name, description, start_date, status, owner_id) VALUES ('Migration Alpha', 'Database overhaul project', '2023-01-01', 'Active', 1);
INSERT INTO projects (name, description, start_date, status, owner_id) VALUES ('Cloud Shift', 'Moving infra to cloud', '2023-06-01', 'Planning', 1);

INSERT INTO tasks (project_id, title, description, assigned_to, completion_percentage) VALUES (1, 'Schema Design', 'Define table structures', 1, 100);
INSERT INTO tasks (project_id, title, description, assigned_to, completion_percentage) VALUES (1, 'Data Migration', 'Execute ETL process', 2, 50);

INSERT INTO task_metadata (task_id, meta_key, meta_value, version_number, environment) VALUES (1, 'DB_DIALECT', 'POSTGRES_16', 1, 'PRODUCTION');
INSERT INTO task_metadata (task_id, meta_key, meta_value, version_number, environment) VALUES (2, 'DB_DIALECT', 'POSTGRES_16', 1, 'STAGING');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema approved for deployment.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Migration script is taking longer than expected.');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');

ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE task_metadata ADD COLUMN created_by VARCHAR(100);
ALTER TABLE task_metadata ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE users ADD COLUMN employee_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_metadata ADD COLUMN audit_log VARCHAR(1000);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_metadata ADD COLUMN checksum VARCHAR(64);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN expiration_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN kpi_target NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN config_blob VARCHAR(2000);
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN invite_token VARCHAR(100);