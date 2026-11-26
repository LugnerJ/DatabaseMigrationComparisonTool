DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN skype_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN blocked_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
INSERT INTO users (username, email) VALUES ('admin_root', 'root@company.com');
INSERT INTO projects (name, owner_id, budget, status) VALUES ('Initial Infrastructure Setup', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Initialization', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Audit', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Frontend Bootstrap', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'API Documentation', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Authentication Module', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'File Upload Service', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Email Notification Integration', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'CI/CD Pipeline Setup', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Unit Testing Framework', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Logging Architecture', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Monitoring Dashboard', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Load Balancing Config', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cache Optimization', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Search Indexing', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Session Management', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Role Based Access Control', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data Backup Strategy', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Disaster Recovery Plan', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Load Testing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Code Review Process', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Compliance Check', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation Sync', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Feature Flagging', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Release Planning', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Customer Feedback Loop', 3)