DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_prod;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user_prod WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO app_user_prod;
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255),
    email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    bio TEXT,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES user_profiles(user_id)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assignment VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date DATE,
    status VARCHAR(50)
);
INSERT INTO user_profiles (user_id, full_name, email, bio) VALUES (1, 'Alice Manager', 'alice@company.com', 'Senior Project Manager');
INSERT INTO user_profiles (user_id, full_name, email, bio) VALUES (2, 'Bob Developer', 'bob@company.com', 'Backend Specialist');
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id) VALUES (101, 'Alpha Initiative', '2024-01-01', 50000.00, 1);
INSERT INTO project_members (member_id, project_id, user_id, role_assignment) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, user_id, role_assignment) VALUES (2, 101, 2, 'Contributor');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5001, 101, 'Define Schema', 1, 2, '2024-02-01', 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5002, 101, 'Implement API', 1, 2, '2024-03-01', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5003, 101, 'Review Code', 2, 1, '2024-03-15', 'PENDING');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5004, 101, 'QA Testing', 3, 2, '2024-04-01', 'PLANNED');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5005, 101, 'Documentation', 4, 1, '2024-04-15', 'PLANNED');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5006, 101, 'Deploy', 5, 2, '2024-05-01', 'PLANNED');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5007, 101, 'Security Audit', 1, 1, '2024-05-15', 'PLANNED');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5008, 101, 'User Training', 2, 1, '2024-06-01', 'PLANNED');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5009, 101, 'Final Release', 1, 1, '2024-06-15', 'PLANNED');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date, status) VALUES (5010, 101, 'Post-mortem', 5, 2, '2024-07-01', 'PLANNED');
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE (status, task_description) ON project_tasks TO developer_role;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 5002;
UPDATE project_tasks SET estimated_hours = 5 WHERE task_id = 5003;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 5004;
UPDATE project_tasks SET estimated_hours = 8 WHERE task_id = 5005;
UPDATE project_tasks SET estimated_hours = 4 WHERE task_id = 5006;
UPDATE project_tasks SET estimated_hours = 12 WHERE task_id = 5007;
UPDATE project_tasks SET estimated_hours = 6 WHERE task_id = 5008;
UPDATE project_tasks SET estimated_hours = 2 WHERE task_id = 5009;
UPDATE project_tasks SET estimated_hours = 1 WHERE task_id = 5010;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'ACTIVE';
ALTER TABLE user_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'PENDING';
UPDATE user_profiles SET internal_code = 'EMP-001' WHERE user_id = 1;
UPDATE user_profiles SET internal_code = 'EMP-002' WHERE user_id = 2;
UPDATE projects SET status = 'ACTIVE' WHERE project_id = 101;
SELECT count(*) FROM user_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT sum(estimated_hours) FROM project_tasks;
SELECT avg(priority) FROM project_tasks;
SELECT max(due_date) FROM project_tasks;
SELECT min(start_date) FROM projects;
SELECT * FROM user_profiles WHERE is_active = TRUE;
SELECT * FROM project_tasks WHERE status = 'COMPLETED';
SELECT * FROM projects WHERE budget > 1000;
SELECT * FROM project_tasks ORDER BY priority DESC;
SELECT * FROM user_profiles ORDER BY full_name ASC;
SELECT project_name, budget FROM projects;
SELECT task_description, status FROM project_tasks;
SELECT full_name, email FROM user_profiles;
SELECT * FROM project_members WHERE role_assignment = 'Lead';
SELECT * FROM projects LIMIT 10;
SELECT * FROM project_tasks LIMIT 10;
SELECT * FROM user_profiles LIMIT 10;
SELECT count(distinct assigned_to) FROM project_tasks;
SELECT status, count(*) FROM project_tasks GROUP BY status;
SELECT assigned_to, sum(estimated_hours) FROM project_tasks GROUP BY assigned_to;
SELECT project_id, max(priority) FROM project_tasks GROUP BY project_id;
SELECT project_id, min(priority) FROM project_tasks GROUP BY project_id;
SELECT full_name, internal_code FROM user_profiles WHERE internal_code LIKE 'EMP%';
SELECT * FROM projects WHERE status = 'ACTIVE';
SELECT * FROM project_tasks WHERE estimated_hours > 5;
SELECT * FROM project_tasks WHERE due_date < '2024-05-01';
SELECT * FROM project_tasks WHERE task_description ILIKE '%Schema%';
SELECT count(*) FROM project_members WHERE project_id = 101;
SELECT project_id, count(*) FROM project_tasks GROUP BY project_id HAVING count(*) > 5;
SELECT status, avg(estimated_hours) FROM project_tasks GROUP BY status;
SELECT * FROM user_profiles WHERE last_login IS NULL;
SELECT * FROM projects WHERE manager_id = 1;
SELECT * FROM project_tasks WHERE assigned_to = 2;
SELECT project_name, full_name FROM projects p JOIN user_profiles u ON p.manager_id = u.user_id;
SELECT task_description, full_name FROM project_tasks t JOIN user_profiles u ON t.assigned_to = u.user_id;
SELECT project_name, task_description FROM projects p JOIN project_tasks t ON p.project_id = t.project_id;
SELECT count(*) FROM projects p LEFT JOIN project_tasks t ON p.project_id = t.project_id;
SELECT * FROM projects p FULL OUTER JOIN project_tasks t ON p.project_id = t.project_id;
SELECT * FROM user_profiles WHERE user_id IN (SELECT DISTINCT assigned_to FROM project_tasks);
SELECT * FROM projects WHERE project_id IN (SELECT project_id FROM project_tasks WHERE priority = 1);
SELECT * FROM user_profiles WHERE user_id NOT IN (SELECT DISTINCT assigned_to FROM project_tasks WHERE assigned_to IS NOT NULL);
SELECT * FROM project_tasks WHERE estimated_hours > (SELECT avg(estimated_hours) FROM project_tasks);
SELECT p.project_name, count(t.task_id) FROM projects p LEFT JOIN project_tasks t ON p.project_id = t.project_id GROUP BY p.project_name;
SELECT u.full_name, count(t.task_id) FROM user_profiles u LEFT JOIN project_tasks t ON u.user_id = t.assigned_to GROUP BY u.full_name;
SELECT * FROM projects WHERE budget = (SELECT max(budget) FROM projects);
SELECT * FROM user_profiles WHERE created_at > '2023-01-01';
SELECT * FROM project_tasks WHERE due_date BETWEEN '2024-01-01' AND '2024-12-31';
SELECT count(*) FROM project_tasks WHERE status IN ('COMPLETED', 'IN_PROGRESS');
SELECT * FROM projects WHERE project_name LIKE 'Alpha%';
SELECT project_id, status FROM projects WHERE status IS NOT NULL;
SELECT * FROM project_tasks ORDER BY due_date ASC, priority DESC;
SELECT * FROM user_profiles WHERE email IS NOT NULL;
SELECT count(user_id) FROM project_members;
SELECT * FROM projects ORDER BY budget DESC;
SELECT * FROM project_tasks WHERE task_description IS NOT NULL;
SELECT project_id, sum(estimated_hours) FROM project_tasks GROUP BY project_id;
SELECT status, count(*) FROM project_tasks GROUP BY status ORDER BY count(*) DESC;
SELECT * FROM projects LIMIT 5 OFFSET 0;
SELECT * FROM project_tasks LIMIT 5 OFFSET 0;
SELECT * FROM user_profiles LIMIT 5 OFFSET 0;
SELECT current_database();
SELECT current_user;
SELECT version();