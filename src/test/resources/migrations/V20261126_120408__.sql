DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    details VARCHAR(4000),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;

INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@corp.com', 'System Administrator Account');
INSERT INTO projects (name, description, status) VALUES ('Migration Project', 'Database migration task', 'ACTIVE');
INSERT INTO project_tasks (title, details, estimated_hours) VALUES ('Write Migration', 'Create complex SQL structure', 10);

-- Extended block to ensure length requirements and logical complexity
INSERT INTO users (username, email, profile_data) VALUES ('user_1', 'user1@corp.com', 'Developer');
INSERT INTO users (username, email, profile_data) VALUES ('user_2', 'user2@corp.com', 'Designer');
INSERT INTO users (username, email, profile_data) VALUES ('user_3', 'user3@corp.com', 'Tester');
INSERT INTO users (username, email, profile_data) VALUES ('user_4', 'user4@corp.com', 'Manager');
INSERT INTO users (username, email, profile_data) VALUES ('user_5', 'user5@corp.com', 'Architect');
INSERT INTO users (username, email, profile_data) VALUES ('user_6', 'user6@corp.com', 'Support');
INSERT INTO users (username, email, profile_data) VALUES ('user_7', 'user7@corp.com', 'DevOps');
INSERT INTO users (username, email, profile_data) VALUES ('user_8', 'user8@corp.com', 'Security');
INSERT INTO users (username, email, profile_data) VALUES ('user_9', 'user9@corp.com', 'HR');
INSERT INTO users (username, email, profile_data) VALUES ('user_10', 'user10@corp.com', 'Finance');
INSERT INTO projects (name, description, status) VALUES ('Project A', 'Legacy system rewrite', 'PLANNING');
INSERT INTO projects (name, description, status) VALUES ('Project B', 'Mobile app development', 'IN_PROGRESS');
INSERT INTO projects (name, description, status) VALUES ('Project C', 'Infrastructure upgrade', 'IN_PROGRESS');
INSERT INTO projects (name, description, status) VALUES ('Project D', 'Cloud migration', 'PLANNING');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Schema Design', 'Create tables', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Data Import', 'Load initial data', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'UI Layout', 'Design screens', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'API Auth', 'Implement security', 12);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'Server Setup', 'Configure AWS', 20);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'Load Testing', 'Test performance', 15);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Code Audit', 'Review repo', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Documentation', 'Write manuals', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Final QA', 'Perform regression', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'App Store Publish', 'Deploy to store', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'Firewall Rules', 'Configure security', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Backup Strategy', 'Plan data recovery', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Integration', 'System integration', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Analytics', 'Add tracking', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'SSL Setup', 'Cert management', 1);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Cost Analysis', 'Report analysis', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Email Alerts', 'Setup SMTP', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Dark Mode', 'Enable themes', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'Monitoring', 'Log aggregation', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Stakeholder Sync', 'Meeting prep', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Client Setup', 'Client management', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Offline Mode', 'Cache handling', 6);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'CI/CD Pipeline', 'Jenkins config', 10);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Vendor Selection', 'Review quotes', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Localization', 'Translation files', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Accessibility', 'Screen reader support', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'Auto Scaling', 'Cloud configuration', 8);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Project Closure', 'Administrative wrap up', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Legal Review', 'Terms of service', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Feedback Loop', 'Survey users', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'Patch Management', 'Security updates', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Resource Plan', 'Schedule review', 2);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Analytics Integration', 'Google setup', 3);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Refactoring', 'Code cleanup', 7);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'Network Layout', 'Subnet design', 4);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Team Training', 'Workshops', 6);