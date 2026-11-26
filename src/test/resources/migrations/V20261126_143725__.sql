DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_accounts(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES user_accounts(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_accounts(user_id),
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'pending'
);
GRANT SELECT, INSERT, UPDATE, DELETE ON user_accounts TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
INSERT INTO user_accounts (username, email) VALUES ('admin', 'admin@company.com');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Core System', 'Primary Infrastructure Migration', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Database Schema Setup', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Security Audit', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Performance Tuning', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Backup Implementation', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Network Configuration', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Logging Setup', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Monitoring Setup', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'User Roles Setup', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'API Documentation', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Client Onboarding', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Data Validation', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Load Testing', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Deployment Scripting', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Caching Strategy', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Integration Tests', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'UI/UX Design', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Component Library', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'State Management', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Authentication Flow', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Authorization Logic', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Error Handling', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Search Implementation', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'File Upload System', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Notification Service', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'WebSocket Implementation', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Cloud Integration', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Billing System', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Subscription Module', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Reporting Engine', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Analytics Integration', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'SEO Configuration', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Accessibility Review', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Localization Module', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Content Management', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Version Control Setup', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'CI/CD Pipelines', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Containerization', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Kubernetes Setup', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Environment Variables', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Secret Management', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'SSL/TLS Setup', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'CDN Configuration', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'WAF Setup', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'DDOS Protection', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Log Aggregation', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Metric Collection', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Alerting System', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Incident Response Plan', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Disaster Recovery Plan', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Compliance Review', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Stakeholder Briefing', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Project Kickoff', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Resource Allocation', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Timeline Planning', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Budget Approval', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Procurement Process', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Vendor Management', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Team Building', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Conflict Resolution', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Knowledge Base Setup', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Style Guide Definition', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Code Review Standards', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Testing Strategy', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Deployment Strategy', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Rollback Plan', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Capacity Planning', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Scaling Strategy', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Database Indexing', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Query Optimization', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Schema Migration Tool', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Backup Retention Policy', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Security Patching', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Threat Modeling', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Penetration Testing', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Compliance Reporting', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Audit Trail Implementation', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'RBAC Design', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Multi-tenancy Setup', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Data Masking', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Encryption at Rest', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Encryption in Transit', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Key Rotation Policy', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'User Session Management', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Rate Limiting', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Input Sanitization', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'CSRF Protection', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'CORS Policy', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Content Security Policy', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Cookie Security', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'API Gateway Setup', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'GraphQL Schema', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'REST API Versioning', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Message Queue Setup', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Background Worker Pool', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Task Scheduling', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Distributed Locking', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Circuit Breaker', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Retry Logic', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Fallback Mechanisms', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Observability Stack', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Infrastructure as Code', 5);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Configuration Management', 4);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Service Mesh', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Internal Portal', 2)