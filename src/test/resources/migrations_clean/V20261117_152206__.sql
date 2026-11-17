DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_reporter;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    department_code VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@example.com', 'ADM');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha Project', 'Core system migration', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Database Schema Setup', 1, 20);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('API Integration', 2, 40);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Frontend UI', 3, 30);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Documentation', 4, 10);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Unit Testing', 1, 15);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Deployment Scripting', 2, 20);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Bug Fixing', 5, 5);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Security Audit', 1, 25);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Performance Tuning', 3, 20);
INSERT INTO tasks (title, priority, estimated_hours) VALUES ('Client Meeting', 4, 2);
INSERT INTO task_comments (task_id, content) VALUES (1, 'Initialization started');
INSERT INTO task_comments (task_id, content) VALUES (1, 'Refining index definitions');
INSERT INTO task_comments (task_id, content) VALUES (2, 'API endpoints defined');
INSERT INTO task_comments (task_id, content) VALUES (3, 'Component library updated');
INSERT INTO task_comments (task_id, content) VALUES (4, 'Docs draft submitted');
INSERT INTO task_comments (task_id, content) VALUES (5, 'Tests passing');
INSERT INTO task_comments (task_id, content) VALUES (6, 'Deployment script ready');
INSERT INTO task_comments (task_id, content) VALUES (7, 'Patch applied');
INSERT INTO task_comments (task_id, content) VALUES (8, 'No vulnerabilities found');
INSERT INTO task_comments (task_id, content) VALUES (9, 'Query optimization complete');
INSERT INTO task_comments (task_id, content) VALUES (10, 'Follow up scheduled');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_bio TEXT;
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(255);
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE tasks ADD COLUMN internal_note TEXT;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN resource_allocation INTEGER;
ALTER TABLE project_assignments ADD COLUMN provider_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN shipping_address TEXT;
ALTER TABLE project_assignments ADD COLUMN tracking_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN category_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workflow_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN owner_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN status_code INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN sync_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN batch_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN source_origin VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN error_log TEXT;
ALTER TABLE project_assignments ADD COLUMN retry_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN expiration_date DATE;
ALTER TABLE project_assignments ADD COLUMN auto_renew BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN reference_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN metadata_blob TEXT;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN custom_config TEXT;
ALTER TABLE project_assignments ADD COLUMN external_id VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN internal_ref_id VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN flag_reason VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN resolution_time INTEGER;
ALTER TABLE project_assignments ADD COLUMN comment_thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN user_timezone VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN default_currency VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN preferred_language VARCHAR(10)