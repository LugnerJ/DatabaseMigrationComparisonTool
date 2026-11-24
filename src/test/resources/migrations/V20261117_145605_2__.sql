DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER
);
INSERT INTO users (username, email) VALUES ('alice', 'alice@example.com');
INSERT INTO users (username, email) VALUES ('bob', 'bob@example.com');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Alpha', 10000.00, '2023-01-01', 'active');
INSERT INTO projects (project_name, budget, start_date, status) VALUES ('Beta', 20000.00, '2023-02-01', 'pending');
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup DB', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Write Docs', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Initial Research', 3, 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Started migration', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Almost done', 2);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 10);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 2, 20);
GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_timestamp TIMESTAMP;
INSERT INTO users (username, email, department) VALUES ('charlie', 'charlie@example.com', 'Engineering');
INSERT INTO projects (project_name, budget, status, description) VALUES ('Gamma', 50000.00, 'planned', 'Legacy migration project');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours) VALUES (3, 'Refactor Legacy', 1, 2, 100);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Planning phase', 2);
INSERT INTO project_assignments (task_id, user_id, hours_allocated, status) VALUES (3, 2, 50, 'active');
UPDATE projects SET status = 'completed' WHERE budget < 15000;
UPDATE project_tasks SET priority = 5 WHERE estimated_hours > 50;
UPDATE users SET is_active = FALSE WHERE department IS NULL;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN issue_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_role VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN country_code VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN deadline_date DATE;
ALTER TABLE users ADD COLUMN profile_visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN actual_hours INTEGER;
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(50);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_recurrent BOOLEAN;
ALTER TABLE task_comments ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN mood_emoji VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO data_analyst;
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE projects ADD COLUMN tenant_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN team_id INTEGER;
ALTER TABLE task_comments ADD COLUMN board_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set VARCHAR(255)