DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    login_attempts INTEGER DEFAULT 0,
    department VARCHAR(50)
);
CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    bio TEXT,
    preferences TEXT,
    profile_picture_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    notifications_enabled BOOLEAN DEFAULT TRUE,
    theme_setting VARCHAR(20) DEFAULT 'light',
    security_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'draft',
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(200),
    owner_id INTEGER REFERENCES user_accounts(user_id),
    internal_code VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    role VARCHAR(50) NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2),
    access_level INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    contract_type VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES user_accounts(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    completion_percentage INTEGER DEFAULT 0,
    priority VARCHAR(10) DEFAULT 'medium',
    category VARCHAR(50),
    tags TEXT,
    comments TEXT,
    is_flagged BOOLEAN DEFAULT FALSE,
    blocked_by_task_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON user_accounts TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON user_accounts TO junior_developer;
GRANT SELECT, UPDATE ON project_tasks TO junior_developer;
INSERT INTO user_accounts (username, email, department) VALUES ('admin_user', 'admin@example.com', 'Management');
INSERT INTO projects (project_name, start_date, status, owner_id) VALUES ('Alpha Project', CURRENT_DATE, 'active', 1);
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initialize Database', 'in-progress');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Security Audit', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Performance Tuning', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Backup Strategy', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Log Rotation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'User Auth Implementation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'API Documentation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Testing Phase', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Client Reporting', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Release Prep', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cleanup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Code Review', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'System Integration', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Cloud Migration', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Network Security', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Frontend Development', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Backend Development', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Database Schema Design', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'UI/UX Design', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Quality Assurance', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Version Control Setup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'CI/CD Pipeline', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Environment Config', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Third-party Integrations', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Scaling Infrastructure', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Anonymization', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Email Services', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Caching Layer', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Search Indexing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'SSL Configuration', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Load Balancer Setup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Monitoring Setup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Logging Implementation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Error Handling', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Exception Management', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Migration', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Validation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Constraint Setup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Indexing Strategy', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Partitioning', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Archive Strategy', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Retention Policy', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Compliance Check', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Privacy Impact Assessment', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Subject Request Workflow', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Access Control Review', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Audit Trail Implementation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Encryption at Rest', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Encryption in Transit', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Key Management', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Secret Management', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Patch Management', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Vulnerability Assessment', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Penetration Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Disaster Recovery Plan', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Business Continuity Plan', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Incident Response Plan', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Communication Plan', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'User Training', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Knowledge Base', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Support Desk Setup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Customer Portal', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Admin Panel', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Report Generation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Analytics Implementation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Business Intelligence', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Warehouse Setup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'ETL Pipeline', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Data Quality Monitoring', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Dashboarding', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Alerting System', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Notification Service', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Template Management', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Localization', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Internationalization', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Accessibility Review', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'SEO Optimization', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Content Strategy', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Media Asset Management', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Deployment Automation', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Infrastructure as Code', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Container Orchestration', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Service Mesh', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Observability Stack', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Tracing Setup', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Performance Monitoring', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Capacity Planning', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Load Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Stress Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'End-to-End Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Unit Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Integration Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Acceptance Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Regression Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Smoke Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Alpha Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Beta Testing', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'UAT', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Post-Launch Review', 'pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Handover', 'pending');