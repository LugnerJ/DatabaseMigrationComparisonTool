DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_data VARCHAR(500)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text VARCHAR(4000),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;

GRANT SELECT ON users TO app_read_only;
GRANT SELECT ON projects TO app_read_only;
GRANT SELECT ON project_members TO app_read_only;
GRANT SELECT ON project_tasks TO app_read_only;
GRANT SELECT ON task_comments TO app_read_only;
GRANT SELECT ON project_assignments TO app_read_only;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Alpha Project', 1, 50000.00, 'OPEN');
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Initial Setup', 'Initialize the database schema', 1);

UPDATE users SET department = 'Management' WHERE username = 'admin_user';
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Alpha Project';

INSERT INTO users (username, email, department) VALUES ('dev_lead', 'lead@corp.com', 'Development');
INSERT INTO users (username, email, department) VALUES ('qa_tester', 'qa@corp.com', 'Quality Assurance');
INSERT INTO users (username, email, department) VALUES ('project_mgr', 'pm@corp.com', 'Management');
INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Beta Project', 2, 75000.00, 'OPEN');
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Frontend Design', 'Develop UI mockups', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial task seems clear.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Make sure to follow the style guide.');

ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'DRAFT';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Lead');

UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Initial Setup';
UPDATE project_tasks SET estimated_hours = 80 WHERE title = 'Frontend Design';

INSERT INTO users (username, email, department) VALUES ('intern_01', 'intern@corp.com', 'Internship');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 4);

DELETE FROM task_comments WHERE comment_text = 'Delete this comment';
UPDATE task_comments SET comment_text = 'Updated comment text' WHERE comment_id = 1;

ALTER TABLE users ADD COLUMN temporary_access BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(200);

-- Final set of dummy data to ensure stability
INSERT INTO users (username, email) VALUES ('temp_user', 'temp@corp.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Gamma Project', 5);
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Review documentation');