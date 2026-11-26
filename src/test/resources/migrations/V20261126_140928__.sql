DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department VARCHAR(50),
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    description TEXT,
    category VARCHAR(50),
    is_public BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    hours_estimated NUMERIC(5, 2),
    hours_actual NUMERIC(5, 2),
    task_type VARCHAR(30),
    dependency_id INTEGER REFERENCES project_tasks(task_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO users (username, email, department, role_level) VALUES ('admin_user', 'admin@corp.com', 'IT', 10);
INSERT INTO users (username, email, department, role_level) VALUES ('dev_one', 'dev1@corp.com', 'Development', 5);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('Cloud Migration', 1, 50000.00, 'active', 'Migration of infrastructure to cloud providers');
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('Database Audit', 1, 15000.00, 'planned', 'Complete structural audit of all core databases');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Lead Engineer');
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (1, 'Initial Server Setup', 20.50);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (1, 'Load Balancer Config', 15.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (2, 'Schema Verification', 40.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (2, 'User Access Review', 12.00);
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(50) DEFAULT 'system';
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10) DEFAULT 'medium';
INSERT INTO users (username, email, department, role_level) VALUES ('qa_tester', 'qa@corp.com', 'QA', 3);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('Security Patching', 1, 25000.00, 'in-progress', 'Emergency patches for legacy modules');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (3, 3, 'QA Lead');
INSERT INTO project_tasks (project_id, task_title, hours_estimated, priority_level) VALUES (3, 'Run Vulnerability Scan', 5.00, 'high');
INSERT INTO project_tasks (project_id, task_title, hours_estimated, priority_level) VALUES (3, 'Patch Deployment', 8.50, 'high');
INSERT INTO project_tasks (project_id, task_title, hours_estimated, priority_level) VALUES (3, 'Verification Testing', 10.00, 'high');
INSERT INTO users (username, email, department, role_level) VALUES ('pm_user', 'pm@corp.com', 'Management', 8);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('Quarterly Report', 4, 2000.00, 'planned', 'Aggregated reporting for stakeholders');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (4, 4, 'Manager');
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (4, 'Collect Data Points', 10.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (4, 'Draft Summary', 5.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (4, 'Executive Review', 2.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (1, 'Documentation', 5.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (2, 'Final Report', 4.00);
INSERT INTO users (username, email, department, role_level) VALUES ('support_rep', 'supp@corp.com', 'Support', 2);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('User Feedback Loop', 4, 1000.00, 'active', 'Gathering user sentiment');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (5, 5, 'Analyst');
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (5, 'Surveys', 20.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (5, 'Analytics', 15.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (5, 'Summarization', 5.00);
INSERT INTO users (username, email, department, role_level) VALUES ('intern_one', 'intern1@corp.com', 'General', 1);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('Cleanup Task', 1, 500.00, 'planned', 'Deleting stale data');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (6, 6, 'Intern');
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (6, 'Database cleanup script', 10.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (6, 'Log rotation', 2.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (6, 'Temp file removal', 1.00);
INSERT INTO users (username, email, department, role_level) VALUES ('hr_manager', 'hr@corp.com', 'HR', 6);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('HR Portal', 7, 5000.00, 'planned', 'Internal HR portal updates');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (7, 7, 'HR Administrator');
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (7, 'Policy update', 3.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (7, 'Calendar maintenance', 4.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (7, 'Training setup', 10.00);
INSERT INTO users (username, email, department, role_level) VALUES ('sec_officer', 'sec@corp.com', 'Security', 9);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('Security Audit', 8, 20000.00, 'in-progress', 'Full system security audit');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (8, 8, 'Security Chief');
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (8, 'Threat modeling', 30.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (8, 'Penetration testing', 50.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (8, 'Compliance reporting', 15.00);
INSERT INTO users (username, email, department, role_level) VALUES ('dev_two', 'dev2@corp.com', 'Development', 5);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('UI Overhaul', 2, 8000.00, 'active', 'Modernizing user interface');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (9, 9, 'UI Lead');
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (9, 'Design mockup', 12.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (9, 'CSS framework migration', 25.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (9, 'Accessibility check', 8.00);
INSERT INTO users (username, email, department, role_level) VALUES ('intern_two', 'intern2@corp.com', 'General', 1);
INSERT INTO projects (project_name, owner_id, budget, status, description) VALUES ('Archiving', 1, 100.00, 'planned', 'Old records archival');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (10, 10, 'Intern');
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (10, 'Backup data', 5.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (10, 'Validate integrity', 10.00);
INSERT INTO project_tasks (project_id, task_title, hours_estimated) VALUES (10, 'Mark for deletion', 1.00)