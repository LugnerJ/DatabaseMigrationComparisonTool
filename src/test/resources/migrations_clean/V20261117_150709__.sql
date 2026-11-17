DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    job_title VARCHAR(150),
    phone_number VARCHAR(20),
    office_location VARCHAR(100),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    preferred_language VARCHAR(10),
    timezone VARCHAR(50),
    profile_bio TEXT,
    skills TEXT[]
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority VARCHAR(20),
    created_by INTEGER REFERENCES users(user_id),
    manager_id INTEGER REFERENCES users(user_id),
    client_name VARCHAR(255),
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    technical_notes TEXT,
    archived BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    hourly_rate NUMERIC(10, 2),
    performance_score INTEGER,
    comments TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_level INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    dependency_task_id INTEGER,
    category VARCHAR(100),
    milestone_name VARCHAR(100),
    priority_level INTEGER,
    environment VARCHAR(50),
    deployment_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    sentiment_score NUMERIC(3, 2),
    is_internal BOOLEAN DEFAULT TRUE,
    reply_to_comment_id INTEGER,
    attachment_path VARCHAR(500),
    is_pinned BOOLEAN DEFAULT FALSE,
    reaction_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    work_load_distribution INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT ON project_members TO developer;
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN metadata_info TEXT;
ALTER TABLE project_assignments ADD COLUMN phase_identifier VARCHAR(50);
INSERT INTO users (username, email, full_name, department) VALUES ('admin_user', 'admin@corp.com', 'System Administrator', 'IT');
INSERT INTO projects (project_name, status, priority) VALUES ('Migration Alpha', 'Active', 'High');
INSERT INTO project_tasks (task_title, priority_level) VALUES ('Initialize Schema', 1);
INSERT INTO task_comments (comment_text) VALUES ('Schema creation phase initiated.');
INSERT INTO project_assignments (work_load_distribution) VALUES (100);
INSERT INTO users (username, email, full_name, department) VALUES ('dev_one', 'dev1@corp.com', 'Developer One', 'Engineering');
INSERT INTO projects (project_name, status, priority) VALUES ('Frontend Revamp', 'Planned', 'Medium');
INSERT INTO project_tasks (task_title, priority_level) VALUES ('Setup React', 2);
INSERT INTO task_comments (comment_text) VALUES ('Setting up framework.');
INSERT INTO project_assignments (work_load_distribution) VALUES (80);
INSERT INTO users (username, email, full_name, department) VALUES ('dev_two', 'dev2@corp.com', 'Developer Two', 'Engineering');
INSERT INTO projects (project_name, status, priority) VALUES ('Data Pipeline', 'Active', 'Critical');
INSERT INTO project_tasks (task_title, priority_level) VALUES ('Kafka Integration', 1);
INSERT INTO task_comments (comment_text) VALUES ('Integrating message broker.');
INSERT INTO project_assignments (work_load_distribution) VALUES (90);
INSERT INTO users (username, email, full_name, department) VALUES ('pm_user', 'pm@corp.com', 'Project Manager', 'Management');
INSERT INTO projects (project_name, status, priority) VALUES ('Security Audit', 'Active', 'High');
INSERT INTO project_tasks (task_title, priority_level) VALUES ('Permission Check', 1);
INSERT INTO task_comments (comment_text) VALUES ('Auditing user permissions.');
INSERT INTO project_assignments (work_load_distribution) VALUES (100)