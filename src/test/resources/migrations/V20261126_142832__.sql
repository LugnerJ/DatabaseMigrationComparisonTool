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
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences_data TEXT,
    security_level INTEGER DEFAULT 1,
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_status VARCHAR(50) DEFAULT 'draft',
    priority_rank INTEGER DEFAULT 0,
    archive_status BOOLEAN DEFAULT FALSE,
    tags TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permissions_mask INTEGER DEFAULT 0,
    is_lead BOOLEAN DEFAULT FALSE,
    invited_by INTEGER REFERENCES users(user_id),
    status_code VARCHAR(20) DEFAULT 'pending'
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500) NOT NULL,
    task_details TEXT,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level VARCHAR(20),
    complexity_score INTEGER,
    created_by INTEGER REFERENCES users(user_id),
    task_category VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System administrator account');
INSERT INTO projects (owner_id, name, budget) VALUES (1, 'Alpha Project', 50000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Initial Database Setup', 10.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'API Documentation', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'UI Component Library', 45.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Audit', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Deployment Pipeline', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Unit Testing', 30.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Integration Testing', 25.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Testing', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Refactoring Legacy Code', 50.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Third-party Integration', 40.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Performance Tuning', 22.5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Data Migration Strategy', 18.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Monitoring Setup', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Log Aggregation', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Backup Routine Configuration', 4.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Client Communication Module', 35.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'User Authentication Logic', 28.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'OAuth Implementation', 22.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Password Reset Workflow', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Profile Management', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Search Indexing', 25.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cache Strategy', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Static Asset Optimization', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Responsive Design', 35.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Accessibility Compliance', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Browser Compatibility', 18.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Error Reporting System', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Analytics Integration', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Push Notification Service', 25.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Email Template Engine', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'PDF Generation Library', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Export to CSV Feature', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Batch Processing Job', 30.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Sharding Plan', 40.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Cloud Infrastructure Scripting', 50.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Containerization', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Orchestration Setup', 30.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Secrets Management', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Load Balancer Configuration', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Firewall Policy Hardening', 12.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'VPN Access Setup', 8.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Developer Onboarding Doc', 10.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Coding Standard Definition', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Code Review Guidelines', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Version Control Workflow', 5.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'CI/CD Pipeline Security', 25.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Environment Parity', 15.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Feature Flag Framework', 20.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'A/B Testing Framework', 25.0);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Content Moderation Tools', 30.0)