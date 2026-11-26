DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours DECIMAL(10, 2),
    deadline TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    resource_type VARCHAR(50),
    is_required BOOLEAN DEFAULT TRUE,
    allocation_percentage INTEGER DEFAULT 100
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50) DEFAULT 'todo';
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (title, description, budget, status) VALUES ('Migration Project', 'Database architecture overhaul', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Refactor Schemas', 5, 'in-progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration script generated successfully.');
INSERT INTO project_assignments (task_id, resource_type, allocation_percentage) VALUES (1, 'Development', 100);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE project_members ADD COLUMN hours_logged DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN completed_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN original_estimate DECIMAL(10, 2);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN deadline_extension INTEGER;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score DECIMAL(3, 2);
ALTER TABLE project_assignments ADD COLUMN sequence_order INTEGER;