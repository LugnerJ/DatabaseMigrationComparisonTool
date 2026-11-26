DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences VARCHAR(1000)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description VARCHAR(4000),
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes VARCHAR(4000)
);
INSERT INTO users (username, email, preferences) VALUES ('admin_user', 'admin@corp.local', 'theme:dark');
INSERT INTO users (username, email, preferences) VALUES ('dev_user', 'dev@corp.local', 'theme:light');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Alpha Project', 'Core development initiative', 1, 50000.00, 'active');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Beta Project', 'Research and analytics', 1, 25000.00, 'active');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'engineer');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, notes) VALUES (1, 'Initialize Repository', 5, 2, 'Setup base structure');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, notes) VALUES (1, 'Configure CI/CD', 4, 2, 'Pipeline integration');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, notes) VALUES (1, 'Database Schema Design', 5, 1, 'Define core tables');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, notes) VALUES (2, 'Market Analysis', 3, 1, 'Gather metrics');
INSERT INTO project_tasks (project_id, title, priority, assigned_to, notes) VALUES (2, 'User Testing', 2, 2, 'Beta cohort trials');
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_admin;
GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(100);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_tasks_project ON project_tasks(project_id);
INSERT INTO users (username, email, department) VALUES ('qa_tester', 'qa@corp.local', 'Quality Assurance');
INSERT INTO projects (name, description, owner_id, budget, status) VALUES ('Gamma Project', 'Integration testing', 1, 10000.00, 'planned');
UPDATE projects SET status = 'completed' WHERE name = 'Beta Project';
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1 AND priority > 4;
UPDATE users SET is_active = FALSE WHERE email = 'dev@corp.local';
DELETE FROM project_tasks WHERE title = 'Market Analysis';
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT * FROM users WHERE is_active = TRUE;
SELECT * FROM projects WHERE budget > 20000;
SELECT title, priority FROM project_tasks WHERE is_completed = FALSE ORDER BY priority DESC;
SELECT username, email FROM users ORDER BY username ASC;
SELECT name, budget FROM projects ORDER BY budget DESC;
SELECT count(*) as total_tasks, project_id FROM project_tasks GROUP BY project_id;
SELECT avg(budget) as avg_budget FROM projects;
SELECT * FROM users JOIN project_members ON users.id = project_members.user_id;
SELECT * FROM projects LEFT JOIN project_tasks ON projects.id = project_tasks.project_id;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET compliance_flag = TRUE WHERE status = 'active';
UPDATE project_tasks SET difficulty_score = 3 WHERE priority = 3;
UPDATE project_tasks SET actual_hours = 10 WHERE assigned_to = 2;
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'tester');
SELECT * FROM projects WHERE description LIKE '%Core%';
SELECT * FROM users WHERE email LIKE '%@corp.local';
SELECT * FROM project_tasks WHERE deadline < CURRENT_DATE + 7;
SELECT * FROM projects WHERE start_date > '2023-01-01';
UPDATE users SET phone_number = '555-0199' WHERE username = 'admin_user';
UPDATE users SET office_location = 'Building A' WHERE username = 'admin_user';
UPDATE projects SET security_level = 'High' WHERE name = 'Alpha Project';
UPDATE projects SET category = 'Engineering' WHERE name = 'Alpha Project';
UPDATE project_tasks SET is_flagged = TRUE WHERE difficulty_score > 4;
SELECT * FROM project_tasks WHERE is_flagged = TRUE;
SELECT * FROM projects WHERE status = 'active';
SELECT * FROM users ORDER BY created_at DESC;
SELECT * FROM project_members ORDER BY joined_at ASC;
SELECT count(*) FROM project_tasks WHERE is_completed = TRUE;
SELECT * FROM users WHERE id IN (SELECT owner_id FROM projects);
UPDATE project_tasks SET external_reference = 'REF-001' WHERE id = 1;
UPDATE project_tasks SET external_reference = 'REF-002' WHERE id = 2;
SELECT * FROM project_tasks WHERE external_reference IS NOT NULL;
SELECT * FROM projects WHERE budget BETWEEN 10000 AND 60000;
SELECT DISTINCT role FROM project_members;
SELECT sum(budget) FROM projects WHERE status = 'active';
SELECT max(priority) FROM project_tasks;
SELECT min(start_date) FROM projects;
SELECT avg(estimated_hours) FROM project_tasks;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 3;
UPDATE project_tasks SET estimated_hours = 15 WHERE id = 4;
UPDATE project_tasks SET estimated_hours = 5 WHERE id = 5;
SELECT * FROM projects WHERE name ILIKE 'alpha%';
SELECT * FROM users WHERE username != 'qa_tester';
SELECT * FROM project_tasks WHERE assigned_to IS NOT NULL;
SELECT * FROM project_tasks WHERE assigned_to IS NULL;
SELECT * FROM projects ORDER BY name;
SELECT * FROM users ORDER BY email;
SELECT * FROM project_members ORDER BY user_id;
SELECT * FROM project_tasks ORDER BY title;
SELECT * FROM projects WHERE id = 1;
SELECT * FROM users WHERE id = 1;
SELECT * FROM project_tasks WHERE id = 1;