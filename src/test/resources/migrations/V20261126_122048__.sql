DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS admin_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    created_by INT REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    status TEXT DEFAULT 'pending'
);
CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title TEXT NOT NULL,
    details TEXT,
    assigned_to INT REFERENCES users(id),
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE,
    task_order INT DEFAULT 0
);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
INSERT INTO users (username, email, bio) VALUES ('admin', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Initial Migration Project', 'Setup phase', 10000.00, 'active');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Database Schema Init', 'Run initial migrations', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'User Auth Setup', 'Configure authentication', 16);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Permission Review', 'Audit user access levels', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Integration Tests', 'Ensure system stability', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Data Backup Plan', 'Set up automated backups', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Monitoring Setup', 'Configure system alerts', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Docs Update', 'Update technical manuals', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cleanup', 'Remove temporary migration files', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Final Validation', 'Run QA smoke tests', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Production Handover', 'Deploy to production environment', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Refactoring', 'Optimize database indexes', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Security Audit', 'Identify vulnerabilities', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Performance Tuning', 'Improve query speed', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Logging Implementation', 'Centralize application logs', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Cache Strategy', 'Implement redis caching', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Load Testing', 'Simulate traffic spikes', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Email Integration', 'Set up transactional emails', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'API Documentation', 'Use Swagger to document', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Error Handling', 'Global exception handling', 9);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'CI/CD Pipeline', 'Automate builds', 18);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'User Onboarding', 'Finalize welcome flow', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Analytics', 'Track user activity', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Multi-Tenancy', 'Isolate tenant data', 24);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Mobile Responsive', 'Adjust CSS for mobile', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Accessibility', 'Ensure WCAG compliance', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Localization', 'Add support for Spanish', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Theme Engine', 'Implement dark mode', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Social Login', 'Add Google Auth', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'File Uploads', 'AWS S3 integration', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Data Archiving', 'Cold storage setup', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Webhooks', 'Notify external systems', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Dashboard Widgets', 'Customizable views', 14);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Search Bar', 'Full text search', 9);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Reporting Engine', 'PDF export features', 11);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Billing System', 'Stripe integration', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'User Profile', 'Edit user settings', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Admin Panel', 'Control center management', 16);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Form Validation', 'Client side enforcement', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'State Management', 'Redux/Context setup', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Dependency Audit', 'Update npm packages', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Image Compression', 'Optimize assets', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'SEO Meta Tags', 'Social media meta tags', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'PWA Configuration', 'Manifest and service worker', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Session Timeout', 'Automatic logout logic', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Breadcrumbs', 'Improve navigation', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Dark Mode Fixes', 'Styling adjustments', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Font Optimization', 'Load fonts locally', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Skeleton Screens', 'Better loading UX', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Input Masks', 'Phone/Currency formatting', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Keyboard Shortcuts', 'Add hotkeys', 5)