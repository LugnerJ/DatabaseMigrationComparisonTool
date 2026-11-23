DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE user_projects (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_system(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permission_level INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users_system(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocation_percentage INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;
INSERT INTO users_system (username, email, role_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Project', 50000.00, 'OPEN');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Project', 75000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma Project', 120000.00, 'IN_PROGRESS');
INSERT INTO projects (project_name, budget, status) VALUES ('Delta Project', 90000.00, 'STALLED');
INSERT INTO projects (project_name, budget, status) VALUES ('Epsilon Project', 30000.00, 'COMPLETED');
INSERT INTO project_milestones (project_id, title) VALUES (1, 'Kickoff');
INSERT INTO project_milestones (project_id, title) VALUES (1, 'Design Phase');
INSERT INTO project_milestones (project_id, title) VALUES (2, 'Research');
INSERT INTO project_milestones (project_id, title) VALUES (3, 'Development');
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (1, 'Setup Repo', 1);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (1, 'CI/CD Config', 2);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (2, 'Wireframes', 1);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (3, 'Data Modeling', 3);
INSERT INTO project_tasks (milestone_id, title, priority) VALUES (4, 'API Backend', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Reviewing merge request.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Documentation pending.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Pending client approval.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 1, 'Schema defined.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Auth module started.');
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS est_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS date_assigned DATE;
UPDATE projects SET internal_code = 'A-01' WHERE project_id = 1;
UPDATE projects SET internal_code = 'B-02' WHERE project_id = 2;
UPDATE projects SET internal_code = 'G-03' WHERE project_id = 3;
UPDATE projects SET internal_code = 'D-04' WHERE project_id = 4;
UPDATE projects SET internal_code = 'E-05' WHERE project_id = 5;
UPDATE project_tasks SET est_hours = 10 WHERE task_id = 1;
UPDATE project_tasks SET est_hours = 20 WHERE task_id = 2;
UPDATE project_tasks SET est_hours = 15 WHERE task_id = 3;
UPDATE project_tasks SET est_hours = 40 WHERE task_id = 4;
UPDATE project_tasks SET est_hours = 80 WHERE task_id = 5;
UPDATE project_milestones SET priority_level = 1 WHERE milestone_id = 1;
UPDATE project_milestones SET priority_level = 2 WHERE milestone_id = 2;
UPDATE project_milestones SET priority_level = 1 WHERE milestone_id = 3;
UPDATE project_milestones SET priority_level = 3 WHERE milestone_id = 4;
UPDATE task_comments SET severity_score = 1 WHERE comment_id = 1;
UPDATE task_comments SET severity_score = 2 WHERE comment_id = 2;
UPDATE task_comments SET severity_score = 1 WHERE comment_id = 3;
UPDATE task_comments SET severity_score = 3 WHERE comment_id = 4;
UPDATE task_comments SET severity_score = 5 WHERE comment_id = 5;
UPDATE task_comments SET severity_score = 2 WHERE comment_id = 6;
UPDATE project_assignments SET date_assigned = CURRENT_DATE WHERE id = 1;
ALTER TABLE users_system ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE users_system ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE project_milestones ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_projects ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN date_assigned SET DEFAULT CURRENT_DATE;
ALTER TABLE users_system ALTER COLUMN role_level SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE task_comments ALTER COLUMN severity_score SET DEFAULT 1;
ALTER TABLE project_milestones ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN est_hours SET DEFAULT 0;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN priority SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN severity_score SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN priority_level SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN est_hours SET NOT NULL;
ALTER TABLE users_system ALTER COLUMN is_active SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN is_completed SET NOT NULL;
ALTER TABLE users_system ALTER COLUMN role_level SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN date_assigned SET NOT NULL;