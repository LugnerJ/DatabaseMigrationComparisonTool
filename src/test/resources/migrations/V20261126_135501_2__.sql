DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

GRANT SELECT ON users TO analyst_app;
GRANT SELECT ON projects TO analyst_app;
GRANT SELECT ON project_members TO analyst_app;
GRANT SELECT ON project_tasks TO analyst_app;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (name, description, budget, start_date, manager_id) 
VALUES ('Apollo', 'Moon landing legacy', 1000000.00, '2023-01-01', 1);

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Documentation', 'Pending', 1, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Deployment', 'Pending', 2, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Testing', 'Pending', 3, 50 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Design', 'Completed', 1, 100 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Procurement', 'Pending', 2, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Auditing', 'Pending', 4, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Configuration', 'Pending', 1, 8 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Initialization', 'Completed', 1, 2 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Integration', 'Pending', 3, 40 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Maintenance', 'Pending', 5, 200 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Refactoring', 'Pending', 2, 30 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Cleanup', 'Pending', 4, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Security Review', 'Pending', 1, 12 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'QA Signoff', 'Pending', 2, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Final Delivery', 'Pending', 1, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Release Notes', 'Pending', 3, 4 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'User Training', 'Pending', 2, 24 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Beta Testing', 'Pending', 3, 40 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Infrastructure Setup', 'Completed', 1, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Database Migration', 'Pending', 2, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Data Import', 'Pending', 2, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Network Config', 'Pending', 3, 8 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Backup Sync', 'Pending', 1, 2 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Log Analysis', 'Pending', 4, 6 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Performance Optimization', 'Pending', 2, 30 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Load Testing', 'Pending', 3, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Security Patching', 'Pending', 1, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Code Review', 'Pending', 2, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Feature Branching', 'Completed', 1, 2 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Merge Request', 'Pending', 2, 3 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Deployment Pipeline', 'Pending', 1, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'CI/CD Pipeline', 'Pending', 1, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Monitoring Dashboard', 'Pending', 2, 12 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Alerting Config', 'Pending', 3, 4 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Incident Response Plan', 'Pending', 1, 8 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Disaster Recovery', 'Pending', 1, 16 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Scalability Analysis', 'Pending', 3, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Capacity Planning', 'Pending', 2, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Vendor Selection', 'Pending', 4, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Contract Review', 'Pending', 1, 4 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Compliance Check', 'Pending', 1, 12 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Legal Review', 'Pending', 2, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Finance Reporting', 'Pending', 3, 8 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Budget Reconciliation', 'Pending', 2, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Stakeholder Update', 'Pending', 2, 2 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Meeting Minutes', 'Pending', 4, 1 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Project Charter', 'Completed', 1, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Risk Assessment', 'Pending', 1, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Gantt Chart Update', 'Pending', 3, 2 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Resource Allocation', 'Pending', 2, 4 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Team Sync', 'Pending', 5, 1 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Retrospective', 'Pending', 4, 2 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Knowledge Base Update', 'Pending', 3, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Peer Feedback', 'Pending', 4, 2 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Certification', 'Pending', 2, 40 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Standards Adoption', 'Pending', 3, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Legacy Code Cleanup', 'Pending', 5, 50 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Unit Testing', 'Pending', 1, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Integration Testing', 'Pending', 1, 30 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'User Acceptance Test', 'Pending', 1, 40 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Deployment Automation', 'Pending', 2, 25 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Environment Provisioning', 'Pending', 2, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Vulnerability Scanning', 'Pending', 1, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Patching Automation', 'Pending', 2, 8 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Dependency Audit', 'Pending', 3, 4 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Architecture Design', 'Completed', 1, 40 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Data Modelling', 'Completed', 1, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'UI Wireframing', 'Completed', 2, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'UX Prototyping', 'Completed', 2, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Front-end Development', 'Pending', 2, 80 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Back-end Development', 'Pending', 1, 100 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'API Development', 'Pending', 1, 60 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Schema Design', 'Completed', 1, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Indexing Strategy', 'Pending', 2, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Query Tuning', 'Pending', 2, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Stored Proc Development', 'Pending', 3, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Trigger Implementation', 'Pending', 4, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Constraint Enforcement', 'Pending', 1, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Transaction Logic', 'Pending', 1, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'View Creation', 'Pending', 5, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Logging Setup', 'Pending', 3, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Caching Strategy', 'Pending', 2, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Session Management', 'Pending', 2, 8 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Authentication Module', 'Pending', 1, 30 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Authorization Module', 'Pending', 1, 25 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Audit Logging', 'Pending', 2, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Email Service', 'Pending', 3, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Notification Service', 'Pending', 3, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'File Upload Service', 'Pending', 4, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Asset Management', 'Pending', 4, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Cache Invalidation', 'Pending', 3, 5 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Search Optimization', 'Pending', 2, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'API Documentation', 'Pending', 2, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'SDK Integration', 'Pending', 3, 25 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Third-Party Webhooks', 'Pending', 3, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'External API Client', 'Pending', 2, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Data Sanitization', 'Pending', 1, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Report Generation', 'Pending', 3, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Export Logic', 'Pending', 3, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Import Logic', 'Pending', 3, 10 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Validation Logic', 'Pending', 1, 15 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Error Handling', 'Pending', 1, 20 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Retry Mechanism', 'Pending', 2, 8 FROM projects WHERE name = 'Apollo';

INSERT INTO project_tasks (project_id, title, status, priority, estimated_hours) 
SELECT project_id, 'Rate Limiting', 'Pending', 2, 12 FROM projects WHERE name = 'Apollo'