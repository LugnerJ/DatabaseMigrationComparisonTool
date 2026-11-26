DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_id INT REFERENCES project_tasks(task_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO task_editor;
GRANT SELECT ON projects TO task_editor;
GRANT SELECT ON project_tasks TO task_editor;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN preference_theme VARCHAR(50);
ALTER TABLE users ADD COLUMN preference_language VARCHAR(10);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN linked_profile_url VARCHAR(500);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_emails TEXT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle_days INT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN escalation_level INT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INT;
ALTER TABLE project_tasks ADD COLUMN integration_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_type VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_internal_note BOOLEAN;
ALTER TABLE task_comments ADD COLUMN edit_count INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN has_attachment BOOLEAN;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE task_comments ADD COLUMN thread_id INT;
ALTER TABLE task_comments ADD COLUMN last_updated TIMESTAMP;
INSERT INTO users (username, email, full_name, department) VALUES ('admin_sys', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Schema Setup', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Task initiated successfully');