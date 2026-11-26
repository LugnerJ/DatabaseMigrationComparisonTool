DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!';
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES company_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    account_created_date DATE DEFAULT CURRENT_DATE,
    last_login_time TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences_data TEXT,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    lead_user_id INTEGER REFERENCES user_profiles(user_id),
    status VARCHAR(50),
    priority_score INTEGER,
    total_estimated_hours INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(500) NOT NULL,
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    task_notes TEXT
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(255),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE ON company_departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO application_user;
INSERT INTO company_departments (name, office_location, budget_limit) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (name, office_location, budget_limit) VALUES ('Design', 'Building B', 200000.00);
INSERT INTO user_profiles (username, email, department_id, access_level) VALUES ('admin_user', 'admin@corp.com', 1, 10);
INSERT INTO projects (project_name, description, lead_user_id, status, priority_score) VALUES ('Data Migration', 'Migration of legacy records', 1, 'In Progress', 5);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Schema Setup', 1, 100);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Table Creation', 1, 100);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'User Management', 1, 100);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Permission Logic', 1, 50);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Documentation', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Optimization', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Backup Routine', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Security Audit', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Final Deployment', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Post Deployment Verification', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Monitoring Setup', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Log Rotation', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Error Handling', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Scaling Policy', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Disaster Recovery', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Firewall Rules', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Proxy Config', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Load Balancer', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Internal API', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'External API', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Cache Strategy', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Session Store', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Message Queue', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Service Discovery', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Secret Management', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'CI/CD Pipeline', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Unit Testing', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Integration Testing', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Load Testing', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Performance Tuning', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Security Review', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Data Consistency', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Data Archival', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Cleanup Scripts', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Compliance Check', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Report Generation', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Dashboard Update', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Notification System', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Alerting System', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Log Aggregation', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Tracing Setup', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Metrics Collection', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Visualizations', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Client Onboarding', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Account Provisioning', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Access Provisioning', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Data Migration Verification', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Final Sign-off', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Project Closure', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Lessons Learned', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Post-mortem Meeting', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Project Handover', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Archive Repository', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Update Wiki', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Notify Stakeholders', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Close Jira', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Update Metrics', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Archive Logs', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Shutdown Staging', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Free Resources', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Update Budget', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Submit Expense Report', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Close Invoice', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Final Presentation', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Send Thank You', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Cleanup Environment', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Reset Passwords', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Update Inventory', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'License Management', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Vendor Offboarding', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Vendor Feedback', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Project Audit', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Security Compliance', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Legal Review', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Final Sign-off', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Project Closure', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Database final snapshot', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Cleanup storage', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Terminate instances', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Disable accounts', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Cleanup keys', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Update dns', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Remove redirects', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Clear cache', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Verify integrity', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Notify team', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Celebrate', 1, 0);
INSERT INTO project_tasks (project_id, task_title, assigned_user_id, completion_percentage) VALUES (1, 'Next project', 1, 0);
INSERT INTO project_memberships (project_id, user_id, is_lead) VALUES (1, 1, TRUE);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_memberships ADD COLUMN access_rights VARCHAR(50) DEFAULT 'read-write'