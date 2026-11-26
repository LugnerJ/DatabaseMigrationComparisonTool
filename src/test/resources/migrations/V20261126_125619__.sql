DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'open',
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@org.com', 'System Admin');
INSERT INTO projects (name, description, budget) VALUES ('Migration Project', 'Database Migration Task', 50000.00);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Setup', 1);

ALTER TABLE projects ADD COLUMN status_code INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN department_id INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100) DEFAULT 'general';
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(50);
ALTER TABLE project_members ADD COLUMN notification_preference VARCHAR(20) DEFAULT 'email';
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN utilization_rate NUMERIC(5,2) DEFAULT 1.00;
ALTER TABLE project_assignments ADD COLUMN daily_capacity INTEGER DEFAULT 8;
ALTER TABLE project_assignments ADD COLUMN shift_start TIME DEFAULT '09:00:00';
ALTER TABLE project_assignments ADD COLUMN shift_end TIME DEFAULT '17:00:00';