DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_system(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    budget_limit NUMERIC(15, 2),
    status_code VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INTEGER DEFAULT 0,
    deadline TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_path VARCHAR(512),
    file_size_bytes BIGINT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_system ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN recurrence_pattern VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_attachments ADD COLUMN mime_type VARCHAR(100);
ALTER TABLE task_attachments ADD COLUMN checksum VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN access_level_bits BIT(8);
ALTER TABLE project_assignments ADD COLUMN valid_until DATE;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO users_system (username, email, account_level) VALUES ('admin_sys', 'admin@sys.local', 99);
INSERT INTO projects (project_name, budget_limit, status_code) VALUES ('ALPHA_PROJ', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Init Migration', 1, 10);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Security Audit', 2, 20);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Database Optimization', 3, 40);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Frontend Integration', 1, 30);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Testing Phase', 2, 50);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('First comment on task', 1);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('Second comment on task', 1);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('Urgent update needed', 2);
INSERT INTO task_attachments (file_path, file_size_bytes) VALUES ('/var/docs/schema.pdf', 1024);
INSERT INTO project_assignments (role_name) VALUES ('Manager');
INSERT INTO users_system (username, email, account_level) VALUES ('dev_user', 'dev@sys.local', 2);
INSERT INTO projects (project_name, budget_limit, status_code) VALUES ('BETA_PROJ', 25000.00, 'PLANNED');
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Setup CI', 2, 5);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Documentation', 1, 15);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Unit Testing', 2, 20);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Load Testing', 3, 25);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Deployment', 1, 10);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('Initial setup done', 1);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('Refactoring required', 2);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('Bug found in module', 3);
INSERT INTO task_attachments (file_path, file_size_bytes) VALUES ('/var/docs/manual.docx', 2048);
INSERT INTO project_assignments (role_name) VALUES ('Contributor');
INSERT INTO users_system (username, email, account_level) VALUES ('guest_user', 'guest@sys.local', 1);
INSERT INTO projects (project_name, budget_limit, status_code) VALUES ('GAMMA_PROJ', 10000.00, 'ARCHIVED');
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Cleanup', 1, 2);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Archive Assets', 2, 3);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Report Gen', 1, 4);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Client Meeting', 2, 1);
INSERT INTO tasks (title, priority_level, estimated_hours) VALUES ('Feedback Analysis', 3, 5);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('Archive ready', 1);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('Report approved', 1);
INSERT INTO task_comments (comment_text, visibility_level) VALUES ('Final review', 2);
INSERT INTO task_attachments (file_path, file_size_bytes) VALUES ('/var/docs/report.pdf', 512);
INSERT INTO project_assignments (role_name) VALUES ('Viewer');