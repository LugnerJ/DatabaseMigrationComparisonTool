DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assignee_id INT REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0,
    tags VARCHAR(100),
    category VARCHAR(50),
    audit_log TEXT,
    version INT DEFAULT 1,
    environment VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO projects (owner_id, title, description, budget) VALUES (1, 'Alpha Project', 'Initial Development Phase', 10000.00);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Migration Scripting', 12);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'User Authentication Logic', 16);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Security Hardening', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Load Testing', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Backup Infrastructure', 5);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Documentation Drafting', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Logging Implementation', 6);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Email Integration', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Validation Framework', 12);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Caching Logic', 7);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Error Handling', 9);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Queue Configuration', 11);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Deployment Automation', 15);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Static Analysis Integration', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Formatting Standards', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Code Review Process', 5);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'CI/CD Pipeline Setup', 14);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Unit Test Suite', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Integration Test Setup', 18);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'UI Component Library', 30);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Dashboard Layout', 12);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Navigation Bar', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Footer Design', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Color Theme Definition', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Responsiveness Polish', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Icon Assets Setup', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Form Validation Hooks', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Modal Implementation', 6);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Toast Notifications', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Data Grid View', 16);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Filter Functionality', 7);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Search Implementation', 9);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Export to CSV Feature', 5);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'File Upload Service', 12);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'File Preview Support', 6);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Image Compression', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Analytics Integration', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Telemetry Setup', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Error Reporting', 6);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Performance Profiling', 12);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Memory Optimization', 15);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'DB Query Optimization', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Index Tuning', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Connection Pooling', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Encryption at Rest', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Encryption in Transit', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Secrets Management', 6);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Access Token Revocation', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Refresh Token Logic', 5);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'OAuth Provider Integration', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Two-Factor Auth Support', 15);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Account Recovery Flow', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'User Profile Page', 6);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'User Settings Page', 6);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Activity Feed UI', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'System Notifications', 7);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Global Search', 12);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Command Palette', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Shortcut Keys', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Help Center Base', 10);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'FAQ Section', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Feedback Form', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Marketing Landing Page', 15);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Pricing Table', 5);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Contact Us Page', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'About Us Page', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Blog Integration', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'RSS Feed Setup', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Sitemap Generation', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Robots.txt Config', 1);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'SEO Meta Tags', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Social Sharing Metadata', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Open Graph Setup', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Twitter Card Setup', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Google Analytics Setup', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'GTM Integration', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Cookie Consent Banner', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Privacy Policy Page', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Terms of Service Page', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Refund Policy Page', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Security Policy Page', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Status Page', 8);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Maintenance Mode UI', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, '404 Page Design', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, '500 Page Design', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Loading Spinner Comp', 1);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Skeleton Loaders', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Progress Bar Component', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Badge Component', 1);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Card Component', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Button Component', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Input Field Component', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Select Box Component', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Checkbox Component', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Radio Button Component', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Switch Component', 2);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Tooltip Component', 3);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Dropdown Component', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Tabs Component', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Accordion Component', 4);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Carousel Component', 6);
INSERT INTO project_tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 1, 'Infinite Scroll Setup', 8);