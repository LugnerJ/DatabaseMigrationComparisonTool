DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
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
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INT REFERENCES users(user_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INT,
    status VARCHAR(50),
    due_date DATE,
    assigned_to INT REFERENCES users(user_id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, description, budget, start_date, created_by) VALUES ('Project Alpha', 'First development project', 10000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, description, budget, start_date, created_by) VALUES ('Project Beta', 'Second development project', 25000.00, '2023-06-01', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Setup DB', 1, 'Completed', '2023-01-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Design Schema', 2, 'In Progress', '2023-02-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Initial Research', 3, 'Pending', '2023-07-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Documentation', 1, 'Pending', '2023-08-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Refactoring', 2, 'Pending', '2023-03-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Testing', 1, 'Pending', '2023-09-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Deployment', 1, 'Pending', '2023-04-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'QA Phase', 2, 'Pending', '2023-10-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'API Design', 3, 'Completed', '2023-01-20', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Frontend Mockups', 2, 'Pending', '2023-07-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Authentication', 1, 'Completed', '2023-02-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'User Management', 1, 'Pending', '2023-08-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Payment Integration', 1, 'Pending', '2023-03-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Deployment Script', 2, 'Pending', '2023-10-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Security Audit', 1, 'Pending', '2023-05-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Performance Test', 2, 'Pending', '2023-11-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Backup Strategy', 3, 'Pending', '2023-06-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Release Notes', 3, 'Pending', '2023-12-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Final Build', 1, 'Pending', '2023-07-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Client Handover', 1, 'Pending', '2024-01-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Log Monitoring', 2, 'Pending', '2023-06-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Bug Fixing', 1, 'Pending', '2024-01-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Cache Optimization', 2, 'Pending', '2023-06-20', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'UAT Sessions', 1, 'Pending', '2024-02-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Database Indexing', 2, 'Pending', '2023-06-25', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Data Migration', 1, 'Pending', '2024-02-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'SSL Setup', 1, 'Pending', '2023-07-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Training Manuals', 3, 'Pending', '2024-03-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'CI/CD Pipeline', 1, 'Pending', '2023-07-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'System Cleanup', 3, 'Pending', '2024-03-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Monitoring Alerts', 2, 'Pending', '2023-08-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Final Sign-off', 1, 'Pending', '2024-04-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Cloud Sync', 2, 'Pending', '2023-08-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Support Handover', 2, 'Pending', '2024-04-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'External API Fix', 1, 'Pending', '2023-09-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Post Mortem', 3, 'Pending', '2024-05-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Library Update', 2, 'Pending', '2023-09-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Client Feedback', 1, 'Pending', '2024-05-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Code Review', 1, 'Pending', '2023-10-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Internal Demo', 2, 'Pending', '2024-06-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Unit Tests', 1, 'Pending', '2023-10-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Project Archive', 3, 'Pending', '2024-06-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Integration Tests', 1, 'Pending', '2023-11-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Infrastructure Audit', 2, 'Pending', '2024-07-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'End-to-End Tests', 1, 'Pending', '2023-11-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Compliance Check', 1, 'Pending', '2024-07-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Security Patches', 1, 'Pending', '2023-12-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Resource Allocation', 2, 'Pending', '2024-08-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Theme Updates', 2, 'Pending', '2023-12-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'License Renewal', 3, 'Pending', '2024-08-15', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'SEO Optimization', 2, 'Pending', '2024-01-01', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Team Review', 3, 'Pending', '2024-09-01', 1);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (1, 'Accessibility Fixes', 2, 'Pending', '2024-01-15', 2);
INSERT INTO project_tasks (project_id, task_name, priority, status, due_date, assigned_to) VALUES (2, 'Final Report', 1, 'Pending', '2024-09-15', 1);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN customer_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(200);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN storage_bucket VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(100)