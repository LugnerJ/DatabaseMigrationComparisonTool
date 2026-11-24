DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    bio TEXT,
    phone_number VARCHAR(50),
    address VARCHAR(500),
    birth_date DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Legacy Migration', 50000.00);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Database Cleanup', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Migration', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Audit', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Performance Tuning', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Documentation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Testing', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Training', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Support Setup', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Backup Config', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Log Rotation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Network Isolation', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cloud Integration', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Api Versioning', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Frontend Refactor', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Css Standardization', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'State Management', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cache Implementation', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Load Balancer', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Dockerization', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'CI/CD Pipelines', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Unit Testing', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Integration Testing', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'End-to-End Testing', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Monitoring Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Alerting Config', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Dashboard Creation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Rate Limiting', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data Validation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Headers', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Input Sanitization', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Session Management', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cookie Security', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'SSL/TLS Config', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Domain Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Email Server', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'File Storage', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Image Optimization', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Asset Minification', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'CDN Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Localisation', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Timezone Handling', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Currency Formats', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Analytics Integration', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Tag Manager', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'SEO Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Social Sharing', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Open Graph Tags', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Robots.txt Config', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Sitemap Generation', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Favicon Setup', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Error Handling', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Logging Strategy', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Debug Modes', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Feature Flags', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'A/B Testing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Feedback', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Support Tickets', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Knowledge Base', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'FAQ Generation', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Onboarding Flow', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Welcome Email', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Profile Completion', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Password Reset', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Two Factor Auth', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'OAuth Integration', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Audit Logs', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Access Control', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Role Definition', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'User Permissions', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Group Management', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Invite System', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Activity Feeds', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Notifications', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Push Service', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'WebSocket Logic', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Realtime Updates', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Search Indexing', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Full-Text Search', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Filtered Search', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Sorting Logic', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Pagination Logic', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Batch Processing', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Task Queues', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Background Jobs', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data Export', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Data Import', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'CSV Parsing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'JSON Serialization', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Api Documentation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Postman Collection', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Swagger Setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Contract Testing', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Code Reviews', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Refactoring', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Dependency Update', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Vulnerability Patch', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'License Compliance', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Final Cleanup', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Release Note', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Version Tagging', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Post-Mortem', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Celebrate', 1);