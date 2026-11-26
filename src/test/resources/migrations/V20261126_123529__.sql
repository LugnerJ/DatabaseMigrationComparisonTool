DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS employee_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    bio TEXT,
    skills TEXT[],
    years_experience INTEGER DEFAULT 0
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    profile_id INTEGER REFERENCES employee_profiles(id),
    salary NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'TODO'
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO employee_profiles (bio, skills, years_experience) VALUES ('Backend developer', '{Java,Python,SQL}', 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john@example.com', 1, 85000);
INSERT INTO projects (id, project_name, start_date, budget, manager_id) VALUES (1, 'Alpha', '2023-01-01', 100000, 1);

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Schema', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'UI Design', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Auth Module', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Testing', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Deployment', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Documentation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Code Review', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Logging', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Monitoring', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Optimization', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Refactoring', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Bug Fix', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Patch', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cloud Config', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CI/CD', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SSL Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Backup Logic', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'API Docs', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'QA Process', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Test', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Feedback', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Admin Panel', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Email Notifications', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'OAuth Integration', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cache Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Queue Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Export', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Import', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Search Index', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'File Storage', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Payment Gateway', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Subscription Logic', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Coupon System', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Invoice Gen', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Roles', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Logs', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Performance Tuning', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dependency Update', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CSS Cleanup', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Asset Minification', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Error Handling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Localization', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Accessibility', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Mobile Responsive', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SEO Optimization', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Analytics', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Legal Compliance', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Terms Of Service', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Privacy Policy', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cookie Banner', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Push Notifications', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Chat Support', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Help Center', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'FAQ Page', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Contact Form', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Social Media Links', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Newsletter Signup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Landing Page', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'About Us Page', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, '404 Page', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Maintenance Page', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Favicon', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Meta Tags', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Open Graph', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Twitter Card', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Canonical Tags', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Robots.txt', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Sitemap', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feed Setup', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Webhooks', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Rate Limiting', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CORS Config', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'HTTPS Enforce', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'TLS Upgrade', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Database Indexing', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Vacuuming', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Connection Pooling', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Disk Quota', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'CDN Integration', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cloudfront Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'S3 Setup', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'EC2 Scaling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Lambda Functions', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'IAM Policies', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Security Review', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Penetration Test', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Load Balancer', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Health Checks', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Auto Scaling', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Blue/Green Deployment', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Canary Release', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Feature Flags', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'A/B Testing', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'User Onboarding', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Tutorial', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dashboard', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Report Generation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Export to PDF', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Export to CSV', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Charts', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Graphs', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Data Validation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Sanitization', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Encoding', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Compression', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Encryption', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Key Rotation', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Identity Management', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'SSO Config', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'MFA Implementation', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Audit Trail', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Compliance Check', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'License Review', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Dependency Audit', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Review', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Stakeholder Meeting', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Project Signoff', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Post-Mortem', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Knowledge Transfer', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Lessons Learned', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Archive', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Delete Temp Files', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Cleanup Repo', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Release Notes', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Version Tagging', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Snapshot DB', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Final Deploy', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Verify Production', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Client Demo', 2);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Celebrate', 1);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Done', 1)