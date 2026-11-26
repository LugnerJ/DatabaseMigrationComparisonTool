DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_bio TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE,
    phase VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO app_user;
INSERT INTO users (username, email, profile_bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (owner_id, name, description, budget, status) VALUES (1, 'Initial Project', 'Migration Setup', 10000.00, 'active');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Setup DB', 'Initialize schema migration', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Audit', 'Review roles and grants', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Performance Tuning', 'Indexing strategy', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Documentation', 'Write API docs', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Backup Strategy', 'Configure PITR', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Health Checks', 'Setup monitoring', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Logging', 'Enable audit logs', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Deployment', 'Release to staging', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Data Migration', 'Import legacy data', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Testing', 'Unit tests', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'UI Components', 'Standardize layout', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'API Design', 'Define endpoints', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Auth Integration', 'OAuth implementation', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'CI/CD Pipeline', 'Jenkins configuration', 9);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Caching Layer', 'Redis integration', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'State Management', 'Redux setup', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Form Validation', 'Zod integration', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Error Handling', 'Global middleware', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Responsive Design', 'Mobile adaptation', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Accessibility', 'WAI-ARIA', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Translations', 'i18n setup', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'SEO Meta', 'Tags and Sitemap', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Asset Optimization', 'Image compression', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Dependency Update', 'Version bumps', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cleanup', 'Remove unused files', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Final Review', 'QA Signoff', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Release', 'Go live', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Post-launch', 'Monitor logs', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Maintenance', 'Patching', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Support', 'Client tickets', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Training', 'Onboarding docs', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Strategy', 'Roadmap 2025', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Feedback', 'Client review', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Iteration', 'Bug fixes', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Scale', 'Infrastructure expansion', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security', 'Penetration test', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Analytics', 'Event tracking', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Optimization', 'DB query rewrite', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Integrity', 'Data consistency check', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Compliance', 'GDPR review', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Disaster Recovery', 'Drills', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Versioning', 'Git flow', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Backups', 'Encryption test', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Monitoring', 'Dashboard setup', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cost Analysis', 'AWS optimization', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Policy', 'Review IAM', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Quality', 'Linting configuration', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Performance', 'Load testing', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Innovation', 'New feature PoC', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Stability', 'Refactoring legacy code', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Connectivity', 'VPN setup', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Training', 'Phishing awareness', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Standards', 'Define coding rules', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Documentation', 'Architecture diagrams', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Legacy Support', 'End-of-life planning', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cloud Migration', 'Database export', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cloud Sync', 'Multi-region replica', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cost Control', 'Budget alerts', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Patching', 'Vulnerability fix', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Network Security', 'Firewall rules', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Storage', 'Archiving data', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Communication', 'Team sync meeting', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Design System', 'Atomic design', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Usability', 'UX audit', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Conversion', 'Landing page A/B', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Sales', 'Demo build', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Marketing', 'Blog post drafts', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Partnership', 'API integration', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Vendor Mgt', 'SLA review', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Governance', 'Compliance report', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Policy', 'Update terms of use', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Legal', 'Privacy policy update', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Events', 'Roadshow prep', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Awards', 'Entry submissions', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Internal Tooling', 'DB visualizer', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Culture', 'Team building', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Recruitment', 'Interview panel', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Retention', 'Growth plans', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Compensation', 'Market benchmark', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Finance', 'Expense reports', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Accounting', 'Q3 tax prep', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Audit', 'Internal review', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Reporting', 'Executive deck', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Planning', 'Resource allocation', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Risk Mgt', 'Contingency plans', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Strategy', 'Quarterly review', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Goals', 'KPI setting', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'OKR', 'Review results', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Mission', 'Vision refinement', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Values', 'Core principles', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Workshops', 'Brainstorming', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Retrospect', 'Sprint feedback', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Planning', 'Backlog grooming', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Grooming', 'Priority ranking', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Design', 'Prototyping', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Testing', 'UAT testing', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Deployment', 'Cleanup staging', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Shutdown', 'Decommission server', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Handover', 'Knowledge transfer', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Closure', 'Signoff', 2);