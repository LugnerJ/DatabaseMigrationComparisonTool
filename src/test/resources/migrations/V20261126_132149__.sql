DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_code VARCHAR(10),
    department_id INTEGER,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(20),
    difficulty_rank INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(50),
    allocated_percentage NUMERIC(5, 2),
    start_date DATE,
    end_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT ON task_comments TO project_manager;

GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE ON project_tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;

INSERT INTO users (username, email, role_level, profile_bio) VALUES ('admin_user', 'admin@corp.com', 10, 'Primary system administrator for corporate project tracking');
INSERT INTO users (username, email, role_level, profile_bio) VALUES ('dev_lead', 'lead@corp.com', 5, 'Senior developer and project lead');
INSERT INTO projects (project_name, budget, status, priority_code) VALUES ('Cloud Migration', 50000.00, 'PLANNING', 'P0');
INSERT INTO projects (project_name, budget, status, priority_code) VALUES ('Legacy Cleanup', 15000.00, 'ACTIVE', 'P1');
INSERT INTO projects (project_name, budget, status, priority_code) VALUES ('Security Audit', 25000.00, 'PENDING', 'P0');
INSERT INTO projects (project_name, budget, status, priority_code) VALUES ('UI Refresh', 10000.00, 'PLANNING', 'P2');
INSERT INTO projects (project_name, budget, status, priority_code) VALUES ('Database Optimization', 40000.00, 'ACTIVE', 'P1');
INSERT INTO project_tasks (project_id, title, status, difficulty_rank) VALUES (1, 'Initial Server Setup', 'OPEN', 3);
INSERT INTO project_tasks (project_id, title, status, difficulty_rank) VALUES (1, 'Network Configuration', 'OPEN', 5);
INSERT INTO project_tasks (project_id, title, status, difficulty_rank) VALUES (2, 'Archive Old Data', 'OPEN', 2);
INSERT INTO project_tasks (project_id, title, status, difficulty_rank) VALUES (5, 'Index Analysis', 'OPEN', 4);
INSERT INTO project_tasks (project_id, title, status, difficulty_rank) VALUES (5, 'Query Rewriting', 'OPEN', 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Start by configuring VPC environments');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Wait for approval from network team');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Compress legacy tables before moving to deep storage');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Checking current fragmentation levels');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'Need to identify long-running reports first');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 1, 'ARCHITECT');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'ENGINEER');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (5, 1, 'MANAGER');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (5, 2, 'DBA');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 1, 'MANAGER');

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;