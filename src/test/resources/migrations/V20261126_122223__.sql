DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(200),
    last_login TIMESTAMP,
    internal_ref_code INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES users(user_id),
    department_code VARCHAR(10)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_type VARCHAR(50),
    joined_date DATE,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    phase_name VARCHAR(100),
    category VARCHAR(100)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    start_time TIMESTAMP,
    end_time TIMESTAMP,
    allocation_percentage INTEGER,
    remarks TEXT
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'Database architecture overhaul', 50000.00, 'ACTIVE');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (1, 'Schema Creation', 'Initialize base tables', 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration setup completed.');
INSERT INTO project_assignments (user_id, task_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@corp.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev_two', 'dev2@corp.com', 'Developer Two');
INSERT INTO users (username, email, full_name) VALUES ('manager_one', 'mgr1@corp.com', 'Manager One');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'LEAD');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 2, 'DEV');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 3, 'DEV');
ALTER TABLE users ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN read_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN status_label VARCHAR(50);
INSERT INTO projects (name, description, budget, status) VALUES ('Beta Project', 'Testing Phase', 12000.00, 'PLANNING');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Setup Env', 'Environment configuration', 5);
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Load Data', 'Import legacy records', 15);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Ready for deployment.');
INSERT INTO project_assignments (user_id, task_id, allocation_percentage) VALUES (2, 2, 50);
INSERT INTO project_assignments (user_id, task_id, allocation_percentage) VALUES (3, 3, 75);
INSERT INTO users (username, email, full_name) VALUES ('analyst_one', 'analyst@corp.com', 'Analyst One');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (2, 4, 'ANALYST');
INSERT INTO users (username, email, full_name) VALUES ('support_one', 'support@corp.com', 'Support One');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 5, 'SUPPORT');
INSERT INTO projects (name, description, budget, status) VALUES ('Maintenance', 'Ongoing support', 5000.00, 'ONGOING');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (3, 'Patching', 'System patching', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 5, 'Patch applied successfully.');
INSERT INTO project_assignments (user_id, task_id, allocation_percentage) VALUES (5, 4, 100);
INSERT INTO users (username, email, full_name) VALUES ('qa_one', 'qa@corp.com', 'QA Engineer');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (2, 6, 'QA');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (2, 'Review', 'Code review', 8);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 6, 'Review pending.');
INSERT INTO project_assignments (user_id, task_id, allocation_percentage) VALUES (6, 4, 25);
INSERT INTO users (username, email, full_name) VALUES ('finance_one', 'finance@corp.com', 'Finance Admin');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (3, 7, 'FINANCE');
INSERT INTO projects (name, description, budget, status) VALUES ('Budget Audit', 'End of year audit', 2000.00, 'PLANNED');
INSERT INTO project_tasks (project_id, title, details, estimated_hours) VALUES (4, 'Verify', 'Verify ledgers', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 7, 'Starting verification');
INSERT INTO project_assignments (user_id, task_id, allocation_percentage) VALUES (7, 5, 100);
ALTER TABLE users ADD COLUMN department_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN created_by_user_id INTEGER;