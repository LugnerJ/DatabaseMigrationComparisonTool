DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(200),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_system(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT,
    created_by INTEGER REFERENCES users_system(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_system(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
INSERT INTO users_system (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO users_system (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha', 50000.00, 'Active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta', 75000.00, 'Planning');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase One Completion');
INSERT INTO project_milestones (project_id, milestone_name) VALUES (1, 'Phase Two Completion');
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Database Schema Design', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'API Implementation', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial analysis started', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Reviewing requirements', 2);
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (user_id, project_id, role_name) VALUES (2, 2, 'Lead');
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN last_modified TIMESTAMP;
UPDATE users_system SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users_system SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE projects SET description = 'Migration project to PostgreSQL 16' WHERE project_id = 1;
UPDATE projects SET description = 'Future expansion project' WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 2;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
UPDATE projects SET internal_code = 'P-001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'P-002' WHERE project_id = 2;
UPDATE project_tasks SET due_date = CURRENT_DATE + 7 WHERE task_id = 1;
UPDATE project_tasks SET due_date = CURRENT_DATE + 14 WHERE task_id = 2;
UPDATE project_milestones SET description = 'Main milestone for phase 1' WHERE milestone_id = 1;
UPDATE project_milestones SET description = 'Final phase check' WHERE milestone_id = 2;
UPDATE task_comments SET importance_level = 5 WHERE comment_id = 1;
UPDATE task_comments SET importance_level = 3 WHERE comment_id = 2;
ALTER TABLE users_system ADD COLUMN department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN cost_impact NUMERIC(10, 2);
UPDATE users_system SET department = 'Engineering' WHERE user_id = 1;
UPDATE users_system SET department = 'DevOps' WHERE user_id = 2;
UPDATE projects SET owner_id = 1 WHERE project_id = 1;
UPDATE projects SET owner_id = 1 WHERE project_id = 2;
UPDATE project_milestones SET cost_impact = 1000.00 WHERE milestone_id = 1;
UPDATE project_milestones SET cost_impact = 2500.00 WHERE milestone_id = 2;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN hire_date DATE;
ALTER TABLE task_comments ADD COLUMN public_viewable BOOLEAN DEFAULT TRUE;
UPDATE projects SET priority_rank = 1 WHERE project_id = 1;
UPDATE projects SET priority_rank = 2 WHERE project_id = 2;
UPDATE project_tasks SET blocked = FALSE WHERE task_id = 1;
UPDATE project_tasks SET blocked = TRUE WHERE task_id = 2;
UPDATE users_system SET hire_date = '2020-01-01' WHERE user_id = 1;
UPDATE users_system SET hire_date = '2022-05-15' WHERE user_id = 2;
UPDATE task_comments SET public_viewable = TRUE WHERE comment_id = 1;
UPDATE task_comments SET public_viewable = FALSE WHERE comment_id = 2;
ALTER TABLE projects ADD COLUMN location_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN verified_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
UPDATE projects SET location_region = 'North America' WHERE project_id = 1;
UPDATE projects SET location_region = 'Europe' WHERE project_id = 2;
UPDATE project_tasks SET complexity_score = 8 WHERE task_id = 1;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 2;
UPDATE project_milestones SET verified_by = 1 WHERE milestone_id = 1;
UPDATE project_milestones SET verified_by = 1 WHERE milestone_id = 2;
UPDATE project_assignments SET hours_allocated = 20 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_allocated = 40 WHERE assignment_id = 2;
ALTER TABLE users_system ADD COLUMN skill_level INTEGER;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN resolved BOOLEAN DEFAULT FALSE;
UPDATE users_system SET skill_level = 5 WHERE user_id = 1;
UPDATE users_system SET skill_level = 4 WHERE user_id = 2;
UPDATE projects SET version_number = 1 WHERE project_id = 1;
UPDATE projects SET version_number = 2 WHERE project_id = 2;
UPDATE project_tasks SET effort_estimate = 10 WHERE task_id = 1;
UPDATE project_tasks SET effort_estimate = 15 WHERE task_id = 2;
UPDATE task_comments SET resolved = TRUE WHERE comment_id = 1;
UPDATE task_comments SET resolved = FALSE WHERE comment_id = 2;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_assignment BOOLEAN DEFAULT TRUE;
UPDATE projects SET is_active = TRUE WHERE project_id = 1;
UPDATE projects SET is_active = TRUE WHERE project_id = 2;
UPDATE project_tasks SET category = 'Backend' WHERE task_id = 1;
UPDATE project_tasks SET category = 'Frontend' WHERE task_id = 2;
UPDATE project_milestones SET weight = 10 WHERE milestone_id = 1;
UPDATE project_milestones SET weight = 20 WHERE milestone_id = 2;
UPDATE project_assignments SET active_assignment = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET active_assignment = TRUE WHERE assignment_id = 2;
ALTER TABLE users_system ADD COLUMN country_code CHAR(2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
UPDATE users_system SET country_code = 'US' WHERE user_id = 1;
UPDATE users_system SET country_code = 'UK' WHERE user_id = 2;
UPDATE projects SET client_name = 'Client A' WHERE project_id = 1;
UPDATE projects SET client_name = 'Client B' WHERE project_id = 2;
UPDATE project_tasks SET tag_list = 'db,sql' WHERE task_id = 1;
UPDATE project_tasks SET tag_list = 'ui,api' WHERE task_id = 2;
UPDATE task_comments SET attachment_path = '/docs/a.pdf' WHERE comment_id = 1;
UPDATE task_comments SET attachment_path = '/docs/b.pdf' WHERE comment_id = 2;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN phase_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
UPDATE projects SET confidential = FALSE WHERE project_id = 1;
UPDATE projects SET confidential = TRUE WHERE project_id = 2;
UPDATE project_tasks SET risk_level = 'Low' WHERE task_id = 1;
UPDATE project_tasks SET risk_level = 'Medium' WHERE task_id = 2;
UPDATE project_milestones SET phase_number = 1 WHERE milestone_id = 1;
UPDATE project_milestones SET phase_number = 2 WHERE milestone_id = 2;
UPDATE project_assignments SET access_level = 'Admin' WHERE assignment_id = 1;
UPDATE project_assignments SET access_level = 'Read' WHERE assignment_id = 2;
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_by_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE users_system SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE users_system SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;
UPDATE projects SET created_by_id = 1 WHERE project_id = 1;
UPDATE projects SET created_by_id = 1 WHERE project_id = 2;
UPDATE project_tasks SET created_at = CURRENT_TIMESTAMP WHERE task_id = 1;
UPDATE project_tasks SET created_at = CURRENT_TIMESTAMP WHERE task_id = 2;
UPDATE project_milestones SET created_at = CURRENT_TIMESTAMP WHERE milestone_id = 1;
UPDATE project_milestones SET created_at = CURRENT_TIMESTAMP WHERE milestone_id = 2;
ALTER TABLE users_system ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reply_to INTEGER;
UPDATE users_system SET is_locked = FALSE WHERE user_id = 1;
UPDATE users_system SET is_locked = FALSE WHERE user_id = 2;
UPDATE projects SET archived = FALSE WHERE project_id = 1;
UPDATE projects SET archived = FALSE WHERE project_id = 2;
UPDATE project_tasks SET sub_task_count = 0 WHERE task_id = 1;
UPDATE project_tasks SET sub_task_count = 0 WHERE task_id = 2;
UPDATE task_comments SET reply_to = 1 WHERE comment_id = 2;