DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'viewer',
    department VARCHAR(100),
    job_title VARCHAR(100),
    bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    created_by INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    tags TEXT[],
    internal_code VARCHAR(20) UNIQUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT,
    severity VARCHAR(20)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone_number VARCHAR(30),
    preferred_language VARCHAR(10),
    theme_preference VARCHAR(20) DEFAULT 'light'
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
ALTER TABLE users ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_score REAL DEFAULT 0.0;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;
INSERT INTO users (username, email, user_role) VALUES ('admin_root', 'admin@internal.corp', 'admin');
INSERT INTO projects (project_name, start_date, internal_code) VALUES ('Migration Alpha', '2023-01-01', 'PROJ-001');
INSERT INTO project_tasks (project_id, task_name, task_description) VALUES (1, 'Initial Setup', 'Initialize the database schema for the new application');
INSERT INTO user_profiles (user_id, city, country) VALUES (1, 'Berlin', 'Germany');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 1, 'Manager');
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_assignments_user_id ON project_assignments(user_id);
CREATE INDEX idx_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_projects_internal_code ON projects(internal_code);
CREATE INDEX idx_tasks_deadline ON project_tasks(deadline);
CREATE INDEX idx_users_email ON users(email);
COMMENT ON TABLE users IS 'Master storage for system users';
COMMENT ON TABLE projects IS 'Container for organizational projects';
COMMENT ON TABLE project_tasks IS 'Individual tasks linked to projects';
COMMENT ON TABLE user_profiles IS 'Extended information for user records';
COMMENT ON TABLE project_assignments IS 'Mapping of users to projects';
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN project_id SET NOT NULL;