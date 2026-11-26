DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5) DEFAULT 'en_US'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority_rank INTEGER DEFAULT 0,
    created_by_user_id INTEGER REFERENCES users(user_id),
    is_public BOOLEAN DEFAULT FALSE,
    access_code VARCHAR(50),
    department_code VARCHAR(10)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    task_details TEXT,
    assigned_to_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    severity_level VARCHAR(20) DEFAULT 'low'
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_visible BOOLEAN DEFAULT TRUE,
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    access_granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    granted_by_user_id INTEGER REFERENCES users(user_id),
    permission_level VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
INSERT INTO users (username, email, profile_bio) VALUES ('admin_user', 'admin@internal.org', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration Alpha', 50000.00, 'active');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Init Tables', 'Setup initial structure', 1);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (1, 1, 'Migration successfully started.');
INSERT INTO users (username, email, profile_bio) VALUES ('dev_one', 'dev1@corp.com', 'Junior Developer');
INSERT INTO projects (project_name, budget, status) VALUES ('Internal Portal', 12000.00, 'in-progress');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('UI Design', 'Create mocks', 2);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (2, 2, 'Working on wireframes.');
INSERT INTO users (username, email, profile_bio) VALUES ('qa_tester', 'qa@corp.com', 'Quality Assurance');
INSERT INTO projects (project_name, budget, status) VALUES ('Analytics Tool', 25000.00, 'planned');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Test Scenarios', 'Define edge cases', 3);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (3, 3, 'Preparing test plan.');
INSERT INTO users (username, email, profile_bio) VALUES ('manager_lead', 'mgr@corp.com', 'Project Lead');
INSERT INTO projects (project_name, budget, status) VALUES ('Legacy Cleanup', 5000.00, 'active');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Archiving', 'Move old logs', 4);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (4, 4, 'Cleaning database.');
INSERT INTO users (username, email, profile_bio) VALUES ('dev_two', 'dev2@corp.com', 'Senior Developer');
INSERT INTO projects (project_name, budget, status) VALUES ('Security Patch', 15000.00, 'active');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Review', 'Security code audit', 5);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (5, 5, 'Found some vulnerabilities.');
INSERT INTO users (username, email, profile_bio) VALUES ('analyst_user', 'data@corp.com', 'Data Analyst');
INSERT INTO projects (project_name, budget, status) VALUES ('Report Automation', 8000.00, 'planned');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Data Pipeline', 'Fix ETL flow', 6);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (6, 6, 'Checking sources.');
INSERT INTO users (username, email, profile_bio) VALUES ('guest_user', 'guest@corp.com', 'Temporary Access');
INSERT INTO projects (project_name, budget, status) VALUES ('Knowledge Base', 2000.00, 'planned');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Draft Docs', 'Write wiki', 7);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (7, 7, 'Drafting content.');
INSERT INTO users (username, email, profile_bio) VALUES ('hr_user', 'hr@corp.com', 'Human Resources');
INSERT INTO projects (project_name, budget, status) VALUES ('HR System', 30000.00, 'active');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Employee Onboarding', 'Update workflows', 8);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (8, 8, 'HR process updated.');
INSERT INTO users (username, email, profile_bio) VALUES ('sales_lead', 'sales@corp.com', 'Sales Manager');
INSERT INTO projects (project_name, budget, status) VALUES ('CRM Migration', 40000.00, 'active');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Import Data', 'Sync customer list', 9);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (9, 9, 'Sync in progress.');
INSERT INTO users (username, email, profile_bio) VALUES ('it_support', 'it@corp.com', 'IT Support');
INSERT INTO projects (project_name, budget, status) VALUES ('Hardware Refresh', 55000.00, 'active');
INSERT INTO project_tasks (task_title, task_details, assigned_to_user_id) VALUES ('Laptop Setup', 'Configure dev machines', 10);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (10, 10, 'Ready for deployment.');