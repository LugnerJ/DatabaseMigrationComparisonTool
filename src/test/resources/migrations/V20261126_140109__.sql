DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS j_doe;
DROP ROLE IF EXISTS s_smith;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_score INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    description TEXT,
    due_date DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(200),
    assigned_user_id INTEGER REFERENCES users(user_id),
    priority VARCHAR(10),
    progress_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER j_doe WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER s_smith WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO j_doe;
GRANT analyst_role TO s_smith;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT, INSERT ON task_comments TO analyst_role;
INSERT INTO users (username, email, access_level) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO projects (project_name, budget, status, priority_score) VALUES ('Migration Alpha', 50000.00, 'active', 5);
INSERT INTO projects (project_name, budget, status, priority_score) VALUES ('Infrastructure Beta', 75000.00, 'planning', 8);
INSERT INTO project_milestones (project_id, title, description) VALUES (1, 'Phase 1 Init', 'Setup environment');
INSERT INTO tasks (milestone_id, title, priority, progress_percentage) VALUES (1, 'Config DB', 'High', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial task setup completed');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Project Lead');
ALTER TABLE users ADD COLUMN department VARCHAR(50) DEFAULT 'General';
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_milestones ADD COLUMN completion_status VARCHAR(20) DEFAULT 'incomplete';
INSERT INTO users (username, email, department) VALUES ('t_brown', 't.brown@corp.com', 'DevOps');
INSERT INTO projects (project_name, budget, status, internal_code) VALUES ('Cloud Shift', 120000.00, 'active', 'CLD-001');
INSERT INTO tasks (milestone_id, title, estimated_hours) VALUES (1, 'Security Review', 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Review pending approval');
UPDATE projects SET budget = budget * 1.10 WHERE status = 'active';
UPDATE tasks SET progress_percentage = 50 WHERE priority = 'High';
UPDATE users SET is_active = FALSE WHERE username = 's_smith';
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Senior Consultant');
INSERT INTO project_milestones (project_id, title, description) VALUES (2, 'Design Docs', 'Finalize architecture');
INSERT INTO tasks (milestone_id, title, priority) VALUES (2, 'Draft Diagrams', 'Medium');
UPDATE projects SET priority_score = 10 WHERE project_name = 'Cloud Shift';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Waiting for stakeholder feedback');
INSERT INTO users (username, email, department) VALUES ('k_jones', 'k.jones@corp.com', 'Operations');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 3, 'Analyst');
INSERT INTO tasks (title, priority) VALUES ('Hardware Audit', 'Low');
UPDATE projects SET status = 'completed' WHERE project_name = 'Migration Alpha';
UPDATE tasks SET progress_percentage = 100 WHERE milestone_id = 1;
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Audit started');
ALTER TABLE users RENAME COLUMN is_active TO active_status;
ALTER TABLE tasks RENAME COLUMN progress_percentage TO percent_complete;
INSERT INTO users (username, email) VALUES ('m_rodriguez', 'm.rod@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Legacy Sunset', 'planning');
INSERT INTO project_milestones (project_id, title) VALUES (3, 'Cleanup');
INSERT INTO tasks (milestone_id, title) VALUES (3, 'Delete old logs');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Ready for deletion');
UPDATE users SET department = 'Management' WHERE username = 'j_doe';
UPDATE projects SET budget = 25000.00 WHERE project_name = 'Legacy Sunset';
UPDATE tasks SET estimated_hours = 10 WHERE title = 'Delete old logs';
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 4, 'Coordinator');
INSERT INTO users (username, email) VALUES ('a_wilson', 'a.wilson@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Training Program', 'active');
INSERT INTO tasks (title, priority) VALUES ('Book room', 'Low');
UPDATE users SET department = 'HR' WHERE username = 'a_wilson';
UPDATE projects SET internal_code = 'HR-2024' WHERE project_name = 'Training Program';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'Room booked for Q3');
UPDATE tasks SET percent_complete = 10 WHERE title = 'Book room';
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 5, 'Admin');
INSERT INTO users (username, email) VALUES ('b_clark', 'b.clark@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Security Patching', 'active');
INSERT INTO project_milestones (project_id, title) VALUES (4, 'Deployment');
INSERT INTO tasks (milestone_id, title) VALUES (4, 'Apply Hotfix');
UPDATE tasks SET estimated_hours = 5 WHERE title = 'Apply Hotfix';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 6, 'Patch deployed to dev');
UPDATE tasks SET percent_complete = 25 WHERE title = 'Apply Hotfix';
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 6, 'Security Engineer');
INSERT INTO users (username, email) VALUES ('d_miller', 'd.miller@corp.com');
INSERT INTO projects (project_name, status) VALUES ('Compliance Review', 'planning');
INSERT INTO project_milestones (project_id, title) VALUES (5, 'Evaluation');
INSERT INTO tasks (milestone_id, title) VALUES (5, 'Compliance Audit');
UPDATE tasks SET estimated_hours = 20 WHERE title = 'Compliance Audit';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 7, 'Audit in progress');
UPDATE tasks SET percent_complete = 5 WHERE title = 'Compliance Audit';
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (5, 7, 'Auditor')