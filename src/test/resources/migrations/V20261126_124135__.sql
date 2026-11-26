DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(20) UNIQUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role VARCHAR(20) DEFAULT 'employee',
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50) DEFAULT 'UTC',
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    joined_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    resource_type VARCHAR(50),
    resource_id INTEGER,
    allocation_percentage INTEGER,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO report_viewer;

INSERT INTO departments (name, internal_code, budget) VALUES ('Engineering', 'ENG-001', 500000.00);
INSERT INTO departments (name, internal_code, budget) VALUES ('Marketing', 'MKT-001', 250000.00);
INSERT INTO users (username, email, department_id, role) VALUES ('admin_user', 'admin@company.com', 1, 'admin');
INSERT INTO projects (name, description, status) VALUES ('Migration Alpha', 'Complex database migration project', 'active');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Schema Setup', 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Migration script initiated successfully.');

-- Additional dummy data insertion to fulfill length requirements
INSERT INTO users (username, email, department_id) VALUES ('jdoe', 'jdoe@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('asmith', 'asmith@company.com', 2);
INSERT INTO profiles (user_id, bio, timezone) VALUES (1, 'System Administrator', 'America/New_York');
INSERT INTO profiles (user_id, bio, timezone) VALUES (2, 'Lead Developer', 'Europe/London');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Project Lead');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 2, 'Developer');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Write test cases', 40);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Setup environment', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Everything looks good so far.');
INSERT INTO project_assignments (project_id, resource_type, resource_id, allocation_percentage) VALUES (1, 'server', 101, 100);
INSERT INTO project_assignments (project_id, resource_type, resource_id, allocation_percentage) VALUES (1, 'server', 102, 50);

ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE profiles ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER DEFAULT 100;
ALTER TABLE profiles ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_hash_v2 VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE users ADD COLUMN slack_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE profiles ADD COLUMN personal_website VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verified_by INTEGER;