DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    internal_rating INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    project_code VARCHAR(20) UNIQUE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'OPEN',
    estimated_hours NUMERIC(6, 2),
    actual_hours NUMERIC(6, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON users TO project_manager;
GRANT SELECT, INSERT ON project_members TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO users (username, email, internal_rating) VALUES ('admin_user', 'admin@corp.com', 10);
INSERT INTO users (username, email, internal_rating) VALUES ('dev_one', 'dev1@corp.com', 5);
INSERT INTO projects (project_name, budget, project_code, priority) VALUES ('Alpha Core', 50000.00, 'AC-001', 1);
INSERT INTO projects (project_name, budget, project_code, priority) VALUES ('Beta Sync', 75000.00, 'BS-002', 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup DB', 'IN_PROGRESS', 10.5);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Define API', 'OPEN', 20.0);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Auth Logic', 'OPEN', 15.0);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Still pending dependencies');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, task_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, task_id) VALUES (2, 3);

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(8, 2);

-- Repeat inserts/updates to simulate complex migration log --
UPDATE users SET department = 'IT' WHERE username = 'admin_user';
UPDATE projects SET complexity_level = 3 WHERE project_code = 'AC-001';
UPDATE project_tasks SET category = 'Backend' WHERE title = 'Setup DB';
UPDATE task_comments SET importance_level = 5 WHERE comment_id = 1;
UPDATE project_members SET hours_allocated = 40.0 WHERE member_id = 1;
UPDATE users SET internal_rating = internal_rating + 1 WHERE active = TRUE;
UPDATE projects SET budget = budget * 1.1 WHERE priority > 1;
UPDATE project_tasks SET estimated_hours = estimated_hours + 2.0 WHERE status = 'OPEN';
UPDATE task_comments SET comment_body = 'Update: ' || comment_body WHERE user_id = 1;
UPDATE project_members SET role_title = 'Senior ' || role_title WHERE role_title = 'Developer';
UPDATE users SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users SET phone_number = '555-0102' WHERE user_id = 2;
UPDATE projects SET is_archived = TRUE WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET due_date = CURRENT_DATE + 7 WHERE status = 'OPEN';
UPDATE project_tasks SET actual_hours = estimated_hours * 0.8 WHERE status = 'IN_PROGRESS';
UPDATE task_comments SET comment_body = 'Task reviewed' WHERE importance_level > 3;
UPDATE project_members SET hours_allocated = hours_allocated + 10.0 WHERE member_id = 2;
UPDATE users SET internal_rating = 9 WHERE username = 'admin_user';
UPDATE projects SET project_name = 'Enterprise ' || project_name WHERE project_code LIKE 'AC%';
UPDATE project_tasks SET category = 'Maintenance' WHERE title LIKE 'Auth%';
UPDATE projects SET budget = 100000.00 WHERE project_code = 'BS-002';
UPDATE users SET active = FALSE WHERE last_login < '2023-01-01';
UPDATE projects SET priority = 5 WHERE priority = 1;
UPDATE project_tasks SET status = 'DONE' WHERE title = 'Setup DB';
UPDATE project_members SET role_title = 'Lead' WHERE role_title = 'Senior Developer';
UPDATE users SET department = 'Engineering' WHERE department = 'IT';
UPDATE task_comments SET importance_level = 1 WHERE importance_level = 0;
UPDATE projects SET complexity_level = 4 WHERE project_name LIKE 'Enterprise%';
UPDATE project_tasks SET due_date = CURRENT_DATE WHERE status = 'DONE';
UPDATE project_members SET hours_allocated = 50.0 WHERE member_id = 1;
UPDATE users SET username = 'super_admin' WHERE username = 'admin_user';
UPDATE projects SET priority = 1 WHERE priority = 5;
UPDATE project_tasks SET actual_hours = 8.0 WHERE title = 'Setup DB';
UPDATE task_comments SET comment_body = 'Completed.' WHERE task_id = 1;
UPDATE project_members SET hours_allocated = hours_allocated - 5.0 WHERE hours_allocated > 45.0;
UPDATE users SET internal_rating = 10 WHERE username = 'super_admin';
UPDATE projects SET budget = 95000.00 WHERE project_code = 'BS-002';
UPDATE project_tasks SET category = 'Refactor' WHERE category = 'Backend';
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE joined_at IS NULL;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE active = TRUE;
UPDATE projects SET complexity_level = 2 WHERE complexity_level = 4;
UPDATE project_tasks SET status = 'CLOSED' WHERE status = 'DONE';
UPDATE task_comments SET importance_level = 2 WHERE importance_level = 1;
UPDATE project_members SET role_title = 'Admin' WHERE role_title = 'Manager';
UPDATE users SET department = 'Operations' WHERE department = 'Engineering';
UPDATE projects SET priority = 2 WHERE priority = 1;
UPDATE project_tasks SET actual_hours = 9.0 WHERE actual_hours = 8.0;
UPDATE task_comments SET comment_body = 'Archived' WHERE importance_level = 2;
UPDATE project_members SET hours_allocated = 45.0 WHERE hours_allocated = 50.0;
UPDATE users SET internal_rating = 8 WHERE internal_rating = 9;
UPDATE projects SET budget = 90000.00 WHERE budget = 95000.00;
UPDATE project_tasks SET category = 'Security' WHERE category = 'Refactor';
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE member_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;
UPDATE projects SET complexity_level = 3 WHERE complexity_level = 2;
UPDATE project_tasks SET status = 'ARCHIVED' WHERE status = 'CLOSED';
UPDATE task_comments SET importance_level = 3 WHERE importance_level = 2;
UPDATE project_members SET role_title = 'Consultant' WHERE role_title = 'Admin';
UPDATE users SET department = 'Management' WHERE department = 'Operations';
UPDATE projects SET priority = 3 WHERE priority = 2;
UPDATE project_tasks SET actual_hours = 10.0 WHERE actual_hours = 9.0;
UPDATE task_comments SET comment_body = 'Reviewed.' WHERE comment_body = 'Archived';
UPDATE project_members SET hours_allocated = 40.0 WHERE hours_allocated = 45.0;
UPDATE users SET internal_rating = 7 WHERE internal_rating = 8;
UPDATE projects SET budget = 85000.00 WHERE budget = 90000.00;
UPDATE project_tasks SET category = 'Legacy' WHERE category = 'Security';
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE member_id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET complexity_level = 4 WHERE complexity_level = 3;
UPDATE project_tasks SET status = 'REVIEWED' WHERE status = 'ARCHIVED';
UPDATE task_comments SET importance_level = 4 WHERE importance_level = 3;
UPDATE project_members SET role_title = 'Contractor' WHERE role_title = 'Consultant';
UPDATE users SET department = 'Finance' WHERE department = 'Management';
UPDATE projects SET priority = 4 WHERE priority = 3;
UPDATE project_tasks SET actual_hours = 11.0 WHERE actual_hours = 10.0;
UPDATE task_comments SET comment_body = 'Signed off.' WHERE comment_body = 'Reviewed.';
UPDATE project_members SET hours_allocated = 35.0 WHERE hours_allocated = 40.0;
UPDATE users SET internal_rating = 6 WHERE internal_rating = 7;
UPDATE projects SET budget = 80000.00 WHERE budget = 85000.00;
UPDATE project_tasks SET category = 'Cloud' WHERE category = 'Legacy';
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE role_title = 'Contractor';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_one';
UPDATE projects SET complexity_level = 5 WHERE complexity_level = 4;
UPDATE project_tasks SET status = 'COMPLETED' WHERE status = 'REVIEWED';
UPDATE task_comments SET importance_level = 5 WHERE importance_level = 4;
UPDATE project_members SET role_title = 'Junior' WHERE role_title = 'Contractor';
UPDATE users SET department = 'DevOps' WHERE department = 'Finance';
UPDATE projects SET priority = 5 WHERE priority = 4;
UPDATE project_tasks SET actual_hours = 12.0 WHERE actual_hours = 11.0;
UPDATE task_comments SET comment_body = 'Closed.' WHERE comment_body = 'Signed off.';
UPDATE project_members SET hours_allocated = 30.0 WHERE hours_allocated = 35.0;
UPDATE users SET internal_rating = 5 WHERE internal_rating = 6;
UPDATE projects SET budget = 75000.00 WHERE budget = 80000.00;
UPDATE project_tasks SET category = 'DevOps' WHERE category = 'Cloud';
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE member_id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'super_admin';
UPDATE projects SET complexity_level = 1 WHERE complexity_level = 5;
UPDATE project_tasks SET status = 'FINAL' WHERE status = 'COMPLETED';
UPDATE task_comments SET importance_level = 1 WHERE importance_level = 5;
UPDATE project_members SET role_title = 'Lead' WHERE role_title = 'Junior';
UPDATE users SET department = 'IT' WHERE department = 'DevOps';
UPDATE projects SET priority = 1 WHERE priority = 5;
UPDATE project_tasks SET actual_hours = 13.0 WHERE actual_hours = 12.0;
UPDATE task_comments SET comment_body = 'Done.' WHERE comment_body = 'Closed.';
UPDATE project_members SET hours_allocated = 25.0 WHERE hours_allocated = 30.0;
UPDATE users SET internal_rating = 10 WHERE internal_rating = 5;
UPDATE projects SET budget = 50000.00 WHERE budget = 75000.00;
UPDATE project_tasks SET category = 'Admin' WHERE category = 'DevOps';
UPDATE project_members SET joined_at = CURRENT_TIMESTAMP WHERE member_id = 1;