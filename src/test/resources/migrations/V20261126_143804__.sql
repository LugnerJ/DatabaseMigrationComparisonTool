DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS system_users;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    user_role VARCHAR(50) DEFAULT 'viewer',
    department VARCHAR(100),
    employee_id INTEGER
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level INTEGER
);

CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    category_id INTEGER REFERENCES project_categories(category_id)
);

CREATE TABLE user_projects (
    rel_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    project_id INTEGER REFERENCES project_metadata(metadata_id),
    assigned_role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_metadata(metadata_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    hours_allocated INTEGER,
    work_status VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    target_table VARCHAR(100),
    performed_by VARCHAR(255),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Development', 'Software engineering tasks', 1);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Marketing', 'Promotion and campaigns', 2);
INSERT INTO project_categories (category_name, description, priority_level) VALUES ('Operations', 'Internal business processes', 3);

INSERT INTO system_users (username, email, user_role, department) VALUES ('admin_user', 'admin@corp.com', 'admin', 'IT');
INSERT INTO system_users (username, email, user_role, department) VALUES ('dev_user', 'dev@corp.com', 'developer', 'Engineering');
INSERT INTO system_users (username, email, user_role, department) VALUES ('market_user', 'mark@corp.com', 'editor', 'Marketing');

INSERT INTO project_metadata (project_name, start_date, end_date, budget, status, category_id) VALUES ('Alpha Platform', '2023-01-01', '2024-01-01', 50000.00, 'in-progress', 1);
INSERT INTO project_metadata (project_name, start_date, end_date, budget, status, category_id) VALUES ('Global Campaign', '2023-06-01', '2023-12-31', 25000.00, 'planned', 2);

INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to) VALUES (1, 'Database Schema', 'Define tables', '2023-10-01', 2);
INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to) VALUES (2, 'Social Media Blast', 'Twitter campaign', '2023-11-01', 3);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON system_users, project_categories, project_metadata, user_projects, project_tasks, task_comments, project_assignments, audit_logs TO app_viewer;
GRANT SELECT, INSERT, UPDATE ON system_users, project_categories, project_metadata, user_projects, project_tasks, task_comments, project_assignments, audit_logs TO app_manager;

ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE system_users ADD COLUMN address TEXT;
ALTER TABLE system_users ADD COLUMN country VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);

INSERT INTO audit_logs (event_type, target_table, performed_by, details, severity_level) VALUES ('MIGRATION', 'system_users', 'admin', 'Added address fields', 'LOW');
INSERT INTO audit_logs (event_type, target_table, performed_by, details, severity_level) VALUES ('MIGRATION', 'project_tasks', 'admin', 'Added estimation fields', 'LOW');
INSERT INTO audit_logs (event_type, target_table, performed_by, details, severity_level) VALUES ('INSERT', 'system_users', 'system', 'Initialized user database', 'INFO');