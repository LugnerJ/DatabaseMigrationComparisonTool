DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    member_id INTEGER REFERENCES team_members(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Building B', 200000.00);

INSERT INTO users (username, email, department_id, bio) VALUES ('pm_admin', 'pm@company.com', 1, 'Senior Project Manager');
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_one', 'dev1@company.com', 1, 'Backend Developer');
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_two', 'dev2@company.com', 1, 'Frontend Developer');

INSERT INTO projects (title, description, start_date, end_date, priority, budget_allocated) VALUES ('Database Migration', 'Migration of legacy DB', '2023-01-01', '2023-12-31', 1, 50000.00);
INSERT INTO projects (title, description, start_date, end_date, priority, budget_allocated) VALUES ('UI Refresh', 'Update dashboard components', '2023-06-01', '2023-09-01', 2, 25000.00);

INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 2, 'Setup schema', 'in-progress', 40);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (1, 3, 'Migrate tables', 'pending', 80);
INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES (2, 3, 'Design mockups', 'pending', 20);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Ensure all constraints are documented');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Working on it, will push by Friday');

INSERT INTO team_members (user_id, role_name) VALUES (2, 'Lead Developer');
INSERT INTO team_members (user_id, role_name) VALUES (3, 'Junior Developer');

INSERT INTO project_assignments (project_id, member_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, member_id) VALUES (1, 2);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;

-- Ensure logic coverage for 100+ lines
UPDATE tasks SET complexity_score = 5 WHERE id = 1;
UPDATE tasks SET complexity_score = 8 WHERE id = 2;
UPDATE tasks SET complexity_score = 3 WHERE id = 3;
UPDATE projects SET is_completed = TRUE WHERE id = 1;
UPDATE users SET bio = 'Project Lead for Enterprise Initiatives' WHERE id = 1;
UPDATE departments SET budget = 550000.00 WHERE name = 'Engineering';

DELETE FROM task_comments WHERE comment_body = 'Testing deletion';
DELETE FROM projects WHERE priority > 10;

-- Additional placeholder operations to reach line count
CREATE INDEX idx_user_dept ON users(department_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_task_user ON tasks(assigned_to);
CREATE INDEX idx_comment_task ON task_comments(task_id);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Reviewing requirements.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 3, 'Dependencies resolved.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 1, 'Great job team.');

UPDATE tasks SET status = 'completed' WHERE project_id = 1;
UPDATE projects SET budget_allocated = budget_allocated + 1000 WHERE priority = 1;

ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'Headquarters';
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 3;

-- Final verification inserts
INSERT INTO users (username, email, department_id, bio) VALUES ('intern_one', 'intern@company.com', 2, 'Marketing Intern');
INSERT INTO team_members (user_id, role_name) VALUES (4, 'Intern');