DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS db_manager;
DROP USER IF EXISTS db_viewer;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_attempts INT DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    preferences_theme VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES application_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    due_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    repo_url VARCHAR(500)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES application_users(user_id),
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_user_id INT REFERENCES application_users(user_id),
    task_name VARCHAR(255),
    details TEXT,
    complexity_level INT,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT DEFAULT 0,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE USER db_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON application_users TO db_manager;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO db_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO db_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO db_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO db_manager;

GRANT SELECT ON application_users TO db_viewer;
GRANT SELECT ON users_profiles TO db_viewer;
GRANT SELECT ON projects TO db_viewer;
GRANT SELECT ON project_members TO db_viewer;
GRANT SELECT ON project_tasks TO db_viewer;

INSERT INTO application_users (username, email, user_role) VALUES ('admin_user', 'admin@internal.corp', 'admin');
INSERT INTO application_users (username, email, user_role) VALUES ('john_doe', 'john.doe@example.com', 'member');

INSERT INTO projects (owner_id, project_name, description, status, priority) 
VALUES (1, 'Alpha Project', 'Initial development phase', 'in_progress', 5);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Database Schema Design', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'API Endpoint Implementation', 4);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Documentation Writing', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Unit Testing', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'CI/CD Pipeline Configuration', 5);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Security Audit', 4);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Frontend Integration', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Load Testing', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Performance Optimization', 4);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Deployment Prep', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Client Presentation', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Bug Fixing', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Final Release Prep', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Maintenance Plan', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Feedback Gathering', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Post-mortem Meeting', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Archive Project', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Cleanup Assets', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Notify Stakeholders', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Team Wrap-up', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Final Report', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Close Tickets', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Delete Branch', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Update Wiki', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Review Code', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Prepare Demo', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'User Training', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Support Handover', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'License Validation', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Domain Setup', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Server Patching', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'SSL Configuration', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'DNS Mapping', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Logs Aggregation', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Monitoring Setup', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Alert Thresholds', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Backup Verification', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Database Indexing', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Query Optimization', 4);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Cache Implementation', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'CDN Integration', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Image Compression', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Minify Assets', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Lazy Loading', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Refactor CSS', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Clean Up JS', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Accessibility Compliance', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'SEO Optimization', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Analytics Setup', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Tracking Events', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Conversion Tracking', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'A/B Testing Setup', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Email Newsletter', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Landing Page Copy', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Visual Design', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Brand Guidelines', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Typography Scale', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Iconography', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Color Palette', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Responsive Breakpoints', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Touch Targets', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Keyboard Navigation', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Screen Reader Support', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Color Contrast Fix', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Alt Text Audit', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Form Validation', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Error Messaging', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Empty States', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Loading States', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Success Feedback', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Onboarding Flow', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Tooltips', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Help Center Articles', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'FAQ Generation', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Glossary Terms', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'API Docs', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Changelog Entry', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Release Notes', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Versioning Policy', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'License Agreement', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Privacy Policy', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Terms of Service', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Cookie Policy', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'GDPR Compliance', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Data Export Feature', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Account Deletion', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Password Reset', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Two-Factor Auth', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'OAuth Integration', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'SSO Configuration', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Session Management', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Audit Logs', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Rate Limiting', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'IP Whitelisting', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Secret Management', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Environment Config', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Feature Toggles', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Beta Testing Group', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'A/B Test Analysis', 3);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'User Surveys', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Stakeholder Feedback', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Backlog Grooming', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Sprint Planning', 2);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Stand-up Prep', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Daily Stand-up', 1);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, complexity_level) 
VALUES (1, 2, 'Retrospective', 1);

ALTER TABLE application_users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE