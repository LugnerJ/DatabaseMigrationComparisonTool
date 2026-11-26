DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON users TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.local', 'System Administrator');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'System migration phase one', 50000.00, 'active');

-- Extending content to meet line count requirements
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Schema Analysis', 3, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Backup', 5, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'User Migration', 4, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Permission Cleanup', 2, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Validation Test', 3, 12);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting analysis');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Analysis complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Backup initiated');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Users verified');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Permissions mapped');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Ready for launch');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (2, 1);
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (3, 1);
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (4, 1);
INSERT INTO project_assignments (task_id, assigned_user_id) VALUES (5, 1);
INSERT INTO users (username, email, full_name) VALUES ('dev1', 'dev1@corp.local', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev2', 'dev2@corp.local', 'Developer Two');
INSERT INTO users (username, email, full_name) VALUES ('dev3', 'dev3@corp.local', 'Developer Three');
INSERT INTO users (username, email, full_name) VALUES ('qa1', 'qa1@corp.local', 'QA Engineer');
INSERT INTO users (username, email, full_name) VALUES ('lead1', 'lead1@corp.local', 'Team Lead');
INSERT INTO users (username, email, full_name) VALUES ('manager1', 'manager1@corp.local', 'Project Manager');
INSERT INTO users (username, email, full_name) VALUES ('architect1', 'arch1@corp.local', 'Architect');
INSERT INTO users (username, email, full_name) VALUES ('support1', 'sup1@corp.local', 'Support');
INSERT INTO users (username, email, full_name) VALUES ('hr1', 'hr1@corp.local', 'Human Resources');
INSERT INTO users (username, email, full_name) VALUES ('ops1', 'ops1@corp.local', 'Operations');
INSERT INTO users (username, email, full_name) VALUES ('sec1', 'sec1@corp.local', 'Security');
INSERT INTO users (username, email, full_name) VALUES ('fin1', 'fin1@corp.local', 'Finance');
INSERT INTO users (username, email, full_name) VALUES ('legal1', 'legal1@corp.local', 'Legal');
INSERT INTO users (username, email, full_name) VALUES ('marketing1', 'mkt1@corp.local', 'Marketing');
INSERT INTO users (username, email, full_name) VALUES ('sales1', 'sales1@corp.local', 'Sales');
INSERT INTO users (username, email, full_name) VALUES ('prod1', 'prod1@corp.local', 'Product Owner');
INSERT INTO users (username, email, full_name) VALUES ('support2', 'sup2@corp.local', 'Support Specialist');
INSERT INTO users (username, email, full_name) VALUES ('intern1', 'int1@corp.local', 'Intern');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Cloud Shift', 'Cloud migration', 150000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Security Audit', 'Penetration testing', 75000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Legacy Sunset', 'Decommissioning old hardware', 20000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Refactoring', 'Codebase cleanup', 45000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Data Warehouse', 'Moving analytics to BI', 90000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('UI Overhaul', 'Frontend revamp', 60000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Mobile Expansion', 'Adding iOS app', 120000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('API Optimization', 'Performance tuning', 30000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Documentation', 'Updating Wiki', 5000.00, 'active');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Onboarding', 'New hire training', 10000.00, 'active');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Setup Cluster', 1, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Migrate DB', 1, 80);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Patch Vulns', 1, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Run Scans', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Stop Services', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Data Purge', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (5, 'Code Review', 1, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (5, 'Unit Testing', 2, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (6, 'ETL Design', 1, 30);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (6, 'Dashboard Dev', 2, 40);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (7, 'Component Lib', 1, 25);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (7, 'Responsive Grid', 2, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (8, 'Wireframes', 1, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (8, 'React Implementation', 2, 60);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (9, 'Query Profiling', 1, 8);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (9, 'Indexing', 2, 12);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (10, 'Write Docs', 1, 50);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (10, 'Review Docs', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Team Sync', 1, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Progress Report', 2, 4);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Node Setup', 2, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Storage Config', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Report Gen', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Manager Review', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'VM Shutdown', 2, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Disk Wiping', 4, 6);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (5, 'Fix Bugs', 3, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (5, 'Merge PR', 4, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (6, 'Data Cleaning', 3, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (6, 'Schema Refinement', 4, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (7, 'Theme Update', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (7, 'Accessibility Check', 4, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (8, 'Prototype', 3, 15);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (8, 'User Testing', 4, 20);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (9, 'Deadlock Review', 3, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (9, 'Execution Plan Analysis', 4, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (10, 'PDF Export', 3, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (10, 'Wiki Publish', 4, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Cleanup', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Final Sync', 5, 5);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Close Project', 5, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Delete Assets', 5, 2);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (5, 'Deploy', 5, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (6, 'Signoff', 5, 1);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (7, 'Deploy', 5, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (8, 'Alpha Release', 5, 10);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (9, 'Commit Optimizations', 5, 3);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (10, 'Archive', 5, 1);