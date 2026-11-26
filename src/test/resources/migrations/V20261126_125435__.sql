DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_user;

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'viewer'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    assignment_role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    task_name VARCHAR(255),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    complexity_score INTEGER,
    is_critical BOOLEAN DEFAULT FALSE,
    notes TEXT,
    reviewer_id INTEGER REFERENCES application_users(user_id)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user;

INSERT INTO application_users (username, email, user_role) VALUES ('admin_sys', 'admin@sys.local', 'admin');
INSERT INTO projects (project_name, project_code, status) VALUES ('Database Migration Alpha', 'DMA-001', 'in-progress');
INSERT INTO projects (project_name, project_code, status) VALUES ('System Integration Beta', 'SIB-002', 'planned');

ALTER TABLE application_users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category VARCHAR(100);

-- Extended Filler Data for length and complexity demonstration --
INSERT INTO project_tasks (task_name, project_id, task_description, complexity_score, category) VALUES ('Initialize DB', 1, 'Setup tables', 5, 'Infrastructure');
INSERT INTO project_tasks (task_name, project_id, task_description, complexity_score, category) VALUES ('Setup Security', 1, 'Configure roles', 8, 'Security');
INSERT INTO project_tasks (task_name, project_id, task_description, complexity_score, category) VALUES ('API Gateway', 2, 'Design endpoints', 7, 'Backend');
INSERT INTO project_tasks (task_name, project_id, task_description, complexity_score, category) VALUES ('Unit Testing', 2, 'Write cases', 6, 'QA');
INSERT INTO project_tasks (task_name, project_id, task_description, complexity_score, category) VALUES ('Load Balancing', 1, 'Configure Nginx', 9, 'DevOps');
INSERT INTO project_tasks (task_name, project_id, task_description, complexity_score, category) VALUES ('Logging Service', 2, 'ELK Stack', 7, 'Monitoring');

-- Repeat inserts for depth --
INSERT INTO project_tasks (task_name, project_id, task_description, complexity_score, category) SELECT 'Task ' || i, 1, 'Auto-generated task description', 3, 'General' FROM generate_series(1, 40) AS i;