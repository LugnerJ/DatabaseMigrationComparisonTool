DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    employee_code INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON task_comments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT manager_role TO alice_admin;
GRANT developer_role TO bob_dev;

INSERT INTO users (username, email, department, employee_code) VALUES ('Alice Admin', 'alice@company.com', 'IT', 1001);
INSERT INTO users (username, email, department, employee_code) VALUES ('Bob Dev', 'bob@company.com', 'Dev', 1002);
INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Phase', 50000.00, 'Active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Phase', 75000.00, 'Planning');
INSERT INTO tasks (project_id, task_title, description, priority, estimated_hours) VALUES (1, 'Setup DB', 'Initialize PostgreSQL', 1, 10);
INSERT INTO tasks (project_id, task_title, description, priority, estimated_hours) VALUES (1, 'Create Schemas', 'Define tables', 2, 8);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Contributor');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Working on schema designs');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN assignee_id INTEGER REFERENCES users(user_id);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);

-- Extended dummy data / complex structure padding
INSERT INTO users (username, email) VALUES ('User_3', 'u3@test.com');
INSERT INTO users (username, email) VALUES ('User_4', 'u4@test.com');
INSERT INTO users (username, email) VALUES ('User_5', 'u5@test.com');
INSERT INTO users (username, email) VALUES ('User_6', 'u6@test.com');
INSERT INTO users (username, email) VALUES ('User_7', 'u7@test.com');
INSERT INTO users (username, email) VALUES ('User_8', 'u8@test.com');
INSERT INTO users (username, email) VALUES ('User_9', 'u9@test.com');
INSERT INTO users (username, email) VALUES ('User_10', 'u10@test.com');
INSERT INTO projects (project_name, budget) VALUES ('Legacy Migration', 100000);
INSERT INTO tasks (project_id, task_title) VALUES (2, 'Review requirements');
INSERT INTO tasks (project_id, task_title) VALUES (2, 'Draft proposal');
INSERT INTO tasks (project_id, task_title) VALUES (3, 'Infrastructure setup');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 2, 'Awaiting approval');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (4, 1, 'Proposal accepted');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Observer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 1, 'Project Manager');