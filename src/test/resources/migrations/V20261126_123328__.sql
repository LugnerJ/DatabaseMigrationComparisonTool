DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    preferences TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES app_users(user_id),
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0,
    last_ip_address VARCHAR(45),
    security_question TEXT,
    security_answer TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_date DATE,
    notifications_enabled BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_blocked BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    task_type VARCHAR(50),
    tags TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO app_users (username, email) VALUES ('reader_user', 'reader@example.com');
INSERT INTO app_users (username, email) VALUES ('project_manager', 'pm@example.com');
INSERT INTO app_users (username, email) VALUES ('developer_1', 'dev1@example.com');
INSERT INTO app_users (username, email) VALUES ('developer_2', 'dev2@example.com');

INSERT INTO projects (owner_id, project_name, status, budget) VALUES (3, 'Global Migration Project', 'Active', 500000.00);
INSERT INTO projects (owner_id, project_name, status, budget) VALUES (3, 'Legacy System Cleanup', 'In Progress', 125000.50);

INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'Schema Design', 'Define relational mapping', 40.0);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (1, 'User Management', 'Implement auth', 80.0);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (2, 'Data Scrubbing', 'Remove redundant logs', 120.0);
INSERT INTO project_tasks (project_id, task_name, description, estimated_hours) VALUES (2, 'Dependency Audit', 'Check for outdated libs', 30.0);

ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE users_metadata ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE app_users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE app_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE user_profiles ADD COLUMN certification_status VARCHAR(100);
ALTER TABLE app_users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_members ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE user_profiles ADD COLUMN background_check_date DATE;
ALTER TABLE app_users ADD COLUMN salary_grade VARCHAR(10);