DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE users_metadata (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    bio TEXT,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES users(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) DEFAULT 'viewer',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(id),
    CONSTRAINT uq_project_user UNIQUE (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(id),
    CONSTRAINT fk_assignee FOREIGN KEY (assigned_to) REFERENCES users(id)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users_metadata (user_id, first_name, last_name, department) VALUES (1, 'System', 'Administrator', 'IT');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Core Migration', 'Database schema migration', 50000.00);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Initial Setup', 'completed', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Schema Design', 'in_progress', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'User Auth', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Documentation', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Integration', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Audit', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Load Testing', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Code Review', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Production Deployment', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cleanup', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Reporting', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Backup Strategy', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Monitoring Setup', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Log Rotation', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cache Config', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'API Documentation', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Client Onboarding', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Feature Flag Setup', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Environment Sync', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Performance Tuning', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Static Asset Minification', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Database Indexing', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Query Optimization', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'API Throttling', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'OAuth Implementation', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SSO Integration', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Two-Factor Auth', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Email Templates', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SMS Gateway', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Webhooks', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Event Bus', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'CQRS Implementation', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Domain Logic', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Infrastructure as Code', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'CI/CD Pipeline', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Unit Testing', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Integration Testing', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'End-to-end Testing', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Security Scanning', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Dependency Update', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Code Style Enforcement', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Linting', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Complexity Analysis', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Technical Debt Review', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Refactoring', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Migration', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Validation', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Rollback Strategy', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Disaster Recovery', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Accessibility Check', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cross-Browser Testing', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Mobile Responsiveness', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'SEO Meta Tags', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Analytics Integration', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Legal Compliance', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cookie Policy', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'GDPR Compliance', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Anonymization', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Encryption at Rest', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'TLS Implementation', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Certificate Rotation', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'IAM Role Configuration', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Network Isolation', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'WAF Setup', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'DDOS Protection', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Threat Intelligence', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Intrusion Detection', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Audit Logging', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Centralized Logging', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Dashboard Creation', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Alerting Thresholds', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Incident Management', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Runbook Creation', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Post-Mortem Templates', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Knowledge Base', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Release Notes', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Versioning Strategy', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Feature Rollout Plan', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Canary Deployment', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Blue-Green Deployment', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Zero-Downtime Migration', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Traffic Shaping', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Load Balancing', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Auto-scaling Configuration', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Database Sharding', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Read Replicas', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Data Archiving', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Capacity Planning', 'pending', 4);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Cost Optimization', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Resource Tagging', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Budget Monitoring', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Quota Management', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Vendor Management', 'pending', 1);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Stakeholder Update', 'pending', 2);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Sign-off', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Post-Launch Review', 'pending', 3);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Sunset Legacy System', 'pending', 5);
INSERT INTO project_tasks (project_id, title, status, priority) VALUES (1, 'Final Cleanup', 'pending', 1)