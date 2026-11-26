DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    priority INTEGER,
    status TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@example.com', 'Developer');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha Project', 'Database Migration Task', 50000.00, 'active');
INSERT INTO projects (name, description, budget, status) VALUES ('Beta Project', 'Refactoring API', 75000.00, 'planning');

INSERT INTO project_members (project_id, user_id, role) 
SELECT p.project_id, u.user_id, 'Lead' 
FROM projects p, users u 
WHERE p.name = 'Alpha Project' AND u.username = 'admin_user';

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Schema Cleanup', 1, 'in-progress', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Migration Scripting', 1, 'todo', 40);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'API Documentation', 2, 'backlog', 20);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Latency Analysis', 3, 'backlog', 15);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Security Audit', 1, 'planning', 25);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Performance Tuning', 2, 'todo', 30);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Review Logs', 3, 'backlog', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'User Acceptance Testing', 1, 'todo', 50);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Frontend Integration', 2, 'todo', 40);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Backup Strategy', 2, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Load Testing', 1, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Resource Allocation', 3, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Error Handling', 2, 'todo', 16);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Cache Implementation', 2, 'todo', 18);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Data Sanitization', 1, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Monitoring Setup', 2, 'todo', 14);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Dependency Update', 3, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Module Decomposition', 2, 'todo', 22);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Report Generation', 3, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Refactor Legacy Code', 2, 'todo', 35);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Test Coverage Expansion', 1, 'todo', 28);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Unit Testing Suites', 2, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Compliance Check', 1, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'CI/CD Pipeline', 1, 'todo', 25);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Refactor DB Indices', 2, 'todo', 15);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Code Reviews', 3, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'System Documentation', 3, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Architectural Review', 1, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Local Environment Setup', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Vendor Patching', 2, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Stakeholder Sync', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Version Control Cleanup', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Asset Optimization', 2, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Cross-browser testing', 3, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Legal Approval', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'External API Audit', 2, 'todo', 14);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Log Rotation Setup', 3, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Database Constraints Review', 1, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Performance Benchmarks', 2, 'todo', 11);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'User Onboarding Flows', 2, 'todo', 16);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Service Worker Implementation', 2, 'todo', 20);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Accessibility Audit', 1, 'todo', 15);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Client Handover', 1, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Production Deployment Planning', 1, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Bug Fixes - UI', 2, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Bug Fixes - Backend', 2, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Analytics Dashboarding', 2, 'todo', 18);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Training Material Preparation', 3, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Network Topology Update', 3, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Server Hardware Provisioning', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final Presentation', 1, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Project Retrospective', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Clean up Temp Files', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Domain Mapping', 2, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'SLA Definition', 1, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Risk Management Assessment', 1, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Module testing phase', 2, 'todo', 20);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Third-party API integration', 2, 'todo', 15);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Business requirements gathering', 1, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Infrastructure cost audit', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Code linting', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Static asset compression', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final approval sign-off', 1, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Data recovery testing', 1, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Component library update', 2, 'todo', 11);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Email template branding', 3, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Load balancer config', 1, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'SSL certificate renewal', 2, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Session storage update', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'API rate limiting implementation', 2, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Firewall rules update', 1, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Logging verbosity adjustment', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Vendor security check', 1, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Data export function', 2, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Backup schedule verification', 1, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'User activity audit logs', 2, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'CSS grid implementation', 3, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'JavaScript bundle optimization', 2, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Production server health checks', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Incident report management', 3, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Browser console error cleanup', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Database connection pool tuning', 2, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'System maintenance window planning', 1, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Automated build failures analysis', 1, 'todo', 15);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Accessibility contrast fix', 2, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Form validation logic', 2, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Technical debt prioritization', 1, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Team knowledge sharing session', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Performance regression triage', 2, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Vendor API rate testing', 1, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Database migration validation', 1, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'User persona mapping update', 3, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Responsive design refactoring', 2, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Cloud resource tagging', 2, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'System audit readiness', 1, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Internal portal styling', 3, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Component documentation update', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Load testing scenario design', 1, 'todo', 14);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Project status report draft', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Security posture briefing', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Bug tracking cleanup', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Third-party dependency scanning', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Disaster recovery plan review', 1, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final stakeholder review', 1, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Deployment manifest update', 2, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Documentation review cycles', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Audit finding resolution', 1, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Post-mortem preparation', 3, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Static file caching implementation', 2, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Database schema audit', 1, 'todo', 11);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Deployment verification logs', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Team performance metrics review', 3, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Front-end performance auditing', 2, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Cross-functional syncing', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Technical documentation draft', 3, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'End-to-end regression plan', 1, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Asset minification tasks', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Resource capacity planning', 2, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final environment verification', 1, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Internal training session', 3, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Code refactoring cleanup', 2, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Security header setup', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Configuration file update', 2, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Release candidate testing', 1, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Third-party sdk update', 2, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Memory leak triage', 1, 'todo', 15);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'System capacity baseline', 1, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Vendor relationship review', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'UI component unit test', 2, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Deployment pipeline automation', 1, 'todo', 20);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Resource monitoring alert', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final deployment sign-off', 1, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Code review completion', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Documentation final proofread', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Infrastructure cost management', 2, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Team retrospective meeting', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'User feedback analysis', 2, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Feature flag cleanup', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Client progress presentation', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Database schema optimization', 1, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Accessibility check final', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Production server logging', 2, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Incident management plan', 1, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final release checklist', 1, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'CSS framework update', 2, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'API contract validation', 1, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Backup archive verify', 1, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Security awareness sync', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Project environment cleanup', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Deployment verification', 1, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final stakeholder review', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Post-project documentation', 3, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Code formatting standards', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Feature branch merge', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Security patch confirmation', 1, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Risk register review', 3, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'UI design final check', 2, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Final test reporting', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'System scaling analysis', 1, 'todo', 10);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'User training documentation', 3, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Component refactoring', 2, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Error log monitoring', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final deployment checklist', 1, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Data migration validation', 1, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Styleguide finalization', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Performance optimization', 1, 'todo', 12);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Compliance final check', 1, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Retrospective preparation', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Backend integration test', 2, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Feature documentation update', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Project wrap-up task', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Audit finding document', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Front-end CSS fix', 2, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'API contract validation', 1, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final system verification', 1, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Project management sync', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Environment setup fix', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Database backup validation', 1, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final stakeholder call', 1, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Production readiness report', 1, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'UI final component check', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Log monitoring setup', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'System maintenance review', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Post-migration cleanup', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Code linting review', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Feature flag integration', 2, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Compliance assessment', 1, 'todo', 7);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Team knowledge base update', 3, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Performance regression check', 1, 'todo', 9);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Third-party API audit', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final approval document', 1, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Retrospective presentation', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Deployment manifest finalization', 2, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Documentation review final', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Security patch verification', 1, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Project post-mortem', 3, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'UI component unit test update', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Deployment automation review', 1, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final sign-off document', 1, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final status reporting', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Code refactoring cleanup', 2, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Security compliance final check', 1, 'todo', 4);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Infrastructure audit update', 2, 'todo', 5);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Team metrics evaluation', 3, 'todo', 3);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'Performance testing final', 1, 'todo', 8);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'dev_user'), 'API rate limit tuning', 2, 'todo', 6);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Alpha Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Project closure checklist', 3, 'todo', 2);

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status, estimated_hours)
VALUES ((SELECT project_id FROM projects WHERE name = 'Beta Project'), (SELECT user_id FROM users WHERE username = 'admin_user'), 'Final documentation hand-off', 3, 'todo', 4);