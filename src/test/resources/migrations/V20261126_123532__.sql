DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS service_app_admin;
DROP USER IF EXISTS service_app_reader;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    bio TEXT,
    department VARCHAR(100),
    office_location VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    manager_id INTEGER REFERENCES application_users(user_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES application_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_app_reader;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email) VALUES ('reader_user', 'reader@example.com');
INSERT INTO projects (project_name, manager_id, budget, status) VALUES ('Migration Alpha', 1, 50000.00, 'active');
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration setup completed');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 2, 'Developer');

ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE users_metadata ADD COLUMN profile_picture_url VARCHAR(500);

INSERT INTO application_users (username, email, phone_number) VALUES ('dev_user', 'dev@example.com', '555-0199');
INSERT INTO projects (project_name, manager_id, budget, status, project_code) VALUES ('Beta Project', 1, 75000.00, 'in_progress', 'BETA-001');
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (2, 'Design Phase', 2, 120);
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (2, 'API Integration', 1, 80);
INSERT INTO task_comments (task_id, author_id, comment_text, updated_at) VALUES (2, 2, 'Starting design', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 3, 'Lead Architect');
INSERT INTO users_metadata (user_id, bio, department) VALUES (3, 'Expert in DB migrations', 'Engineering');
INSERT INTO projects (project_name, manager_id, budget, status, project_code) VALUES ('Gamma Project', 1, 100000.00, 'pending', 'GAMMA-999');
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (3, 'Security Audit', 3, 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Audit scheduled for next week');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 2, 'Analyst');
INSERT INTO users_metadata (user_id, bio, department) VALUES (1, 'System Administrator', 'IT');
INSERT INTO users_metadata (user_id, bio, department) VALUES (2, 'Project Manager', 'Operations');
INSERT INTO projects (project_name, manager_id, budget, status, project_code) VALUES ('Delta Infrastructure', 1, 250000.00, 'active', 'DEL-01');
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (4, 'Cloud Migration', 1, 500);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Migration started');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (4, 3, 'Cloud Engineer');
INSERT INTO application_users (username, email, phone_number) VALUES ('support_staff', 'support@example.com', '555-0200');
INSERT INTO users_metadata (user_id, bio, department) VALUES (4, 'Technical Support', 'Helpdesk');
INSERT INTO projects (project_name, manager_id, budget, status, project_code) VALUES ('Epsilon QA', 2, 30000.00, 'planned', 'EPS-005');
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (5, 'Testing Framework', 2, 60);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 4, 'Ready for testing');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (5, 4, 'QA Analyst');
INSERT INTO application_users (username, email) VALUES ('external_consultant', 'consultant@example.com');
INSERT INTO users_metadata (user_id, bio, department) VALUES (5, 'Database consultant', 'Contractor');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 5, 'External Advisor');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 5, 'Reviewing SQL code');
INSERT INTO projects (project_name, manager_id, budget, status, project_code) VALUES ('Zeta Analysis', 1, 15000.00, 'completed', 'ZET-00');
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (6, 'Final Report', 1, 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 5, 'Report finalized');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (6, 1, 'Report Owner');
INSERT INTO users_metadata (user_id, bio, department) VALUES (3, 'Fullstack developer', 'Development');
INSERT INTO application_users (username, email) VALUES ('intern_user', 'intern@example.com');
INSERT INTO users_metadata (user_id, bio, department) VALUES (6, 'Intern', 'Development');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 6, 'Junior Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 6, 'Assisting with documentation');
INSERT INTO projects (project_name, manager_id, budget, status, project_code) VALUES ('Maintenance', 1, 5000.00, 'active', 'MAIN-01');
INSERT INTO project_tasks (project_id, task_title, priority, estimated_hours) VALUES (7, 'Patching', 1, 5);
INSERT INTO project_assignments (project_id, user_id, role) VALUES (7, 4, 'SysAdmin');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 4, 'Patch applied successfully');