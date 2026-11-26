DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    task_category VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO service_app;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.local');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Alpha Project', 'Initial development phase', 50000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Database Schema Setup', 'Define all primary and foreign key constraints', 5);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'API Endpoint Creation', 'Implement REST controllers', 8);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'UI Component Development', 'Build dashboard widgets', 7);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Security Audit', 'Review authentication flows', 10);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Documentation', 'Write API docs', 3);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Load Testing', 'Execute JMeter scenarios', 6);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Deployment Pipeline', 'Configure Jenkins CI/CD', 9);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Log Aggregation', 'Setup ELK stack', 4);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Cache Optimization', 'Implement Redis layer', 5);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Backup Strategy', 'Configure S3 snapshots', 4);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Localization', 'Enable multi-language support', 3);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Unit Testing', 'Achieve 80 percent coverage', 7);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Integration Testing', 'Verify cross-service calls', 8);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Performance Tuning', 'Optimize SQL queries', 6);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'User Feedback Collection', 'Setup survey forms', 2);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Refactoring', 'Clean legacy controllers', 5);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Dependency Update', 'Upgrade Node packages', 2);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'SSL Certificate Setup', 'Provision Certs', 1);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Containerization', 'Write Dockerfiles', 4);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Monitoring', 'Setup Prometheus alerts', 6);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Final Release Prep', 'Tag version 1.0', 2);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Post-Launch Audit', 'Review metrics', 3);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Feature Branch Cleanup', 'Merge to main', 1);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Client Reporting', 'Generate summary PDF', 3);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Cleanup', 'Delete temporary storage', 1);
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) VALUES (1, 'Exit', 'Close project', 1);
ALTER TABLE users ADD COLUMN bio VARCHAR(500);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER;