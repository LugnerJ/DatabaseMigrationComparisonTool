DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(20) DEFAULT 'read'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;

GRANT SELECT ON TABLE users TO auditor_user;
GRANT SELECT ON TABLE projects TO auditor_user;
GRANT SELECT ON TABLE project_members TO auditor_user;
GRANT SELECT ON TABLE project_tasks TO auditor_user;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_user', 'dev@example.com', 'user');

INSERT INTO projects (name, description, budget, owner_id, status) 
VALUES ('Apollo', 'Deep space communication', 1500000.00, 1, 'active');

INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours)
VALUES (1, 'Develop transmission protocol', 5, 2, 120);

INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours)
VALUES (1, 'Design encryption module', 4, 2, 80);

INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours)
VALUES (1, 'Unit testing for core', 3, 2, 40);

ALTER TABLE users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'admin');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 2, 'write');

UPDATE projects SET budget = budget * 1.10 WHERE status = 'active';
UPDATE project_tasks SET priority = priority + 1 WHERE estimated_hours > 50;

INSERT INTO project_tasks (project_id, title, priority, assigned_to, estimated_hours)
SELECT project_id, 'Generic Task ' || id, 1, 1, 10 
FROM generate_series(1, 10) AS id, projects;

DELETE FROM project_tasks WHERE title LIKE 'Generic Task 10';

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;

ALTER TABLE users RENAME COLUMN department TO team_name;
ALTER TABLE projects RENAME COLUMN budget TO total_funding;
ALTER TABLE project_tasks RENAME COLUMN completed TO is_finished;

INSERT INTO users (username, email, role) VALUES ('tester_one', 'test1@test.com', 'guest');
INSERT INTO users (username, email, role) VALUES ('tester_two', 'test2@test.com', 'guest');

UPDATE users SET is_active = FALSE WHERE role = 'guest';

COMMIT;