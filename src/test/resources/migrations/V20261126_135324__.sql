DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users_system(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department_code VARCHAR(10)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_system(user_id),
    priority INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    task_details TEXT,
    review_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users_system TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
INSERT INTO users_system (username, email, user_metadata) VALUES ('admin_root', 'root@company.local', 'Superuser account');
INSERT INTO projects (project_name, description, owner_id, budget, status) VALUES ('Alpha migration', 'Core db migration', 1, 5000.00, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Initial setup', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema design', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'User migration', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Permission cleanup', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Validation', 2, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Backup verify', 1, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Documentation', 4, 12);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Performance tune', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Load test', 3, 6);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Deployment', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Cleanup logs', 5, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security check', 1, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Final reporting', 3, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'UAT', 2, 16);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Client signoff', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Archive', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Sync', 2, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Optimize index', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Stats update', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Node setup', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Cache clear', 4, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Test coverage', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Code review', 3, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Security audit', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data anonymization', 2, 6);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Email alert setup', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Notification test', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'API docs update', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Public key rotation', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Secret sync', 1, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Monitor setup', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Health check', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Log rotation', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Cleanup tmp', 5, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Final verify', 1, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Service restart', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Cold storage', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Integrity check', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Dependency check', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'License audit', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Compliance report', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Vendor sync', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Cross team call', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Project closure', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Handover', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Archival process', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Post-mortem', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Team dinner', 5, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Feedback collection', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Final commit', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Release note writing', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Marketing update', 4, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Site update', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Press release', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Social media post', 4, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Internal comms', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'External announcement', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Support training', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Documentation review', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Knowledge base update', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'FAQ creation', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'User guide update', 3, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Screenshot capture', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Video tutorial', 4, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Captioning', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Publish content', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'SEO tag', 4, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Keyword research', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Analytics setup', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Tracking test', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Conversion track', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Audit log', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Access review', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Permission audit', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data policy update', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Privacy review', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Legal signoff', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Regulatory check', 1, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Reporting setup', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Dashboard build', 2, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Visual tweak', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Color scheme', 5, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Font scale', 5, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Responsive check', 2, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Mobile test', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Tablet test', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Desktop test', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Cross browser', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'IE legacy check', 5, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Firefox check', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Chrome check', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Safari check', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Edge check', 3, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Performance analysis', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Slow query list', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Index creation', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Constraint add', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Partitioning strategy', 3, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Table refactor', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'View optimization', 4, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Query plan check', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Memory usage', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'CPU impact', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'IO impact', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Final deployment steps', 1, 1);