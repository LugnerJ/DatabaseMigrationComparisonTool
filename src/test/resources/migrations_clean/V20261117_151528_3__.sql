DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS report_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_user;

GRANT SELECT ON TABLE users TO report_user;
GRANT SELECT ON TABLE projects TO report_user;
GRANT SELECT ON TABLE tasks TO report_user;
GRANT SELECT ON TABLE task_assignments TO report_user;
GRANT SELECT ON TABLE project_members TO report_user;

INSERT INTO users (username, email, department) VALUES ('alice', 'alice@example.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('bob', 'bob@example.com', 'HR');
INSERT INTO users (username, email, department) VALUES ('charlie', 'charlie@example.com', 'Finance');
INSERT INTO users (username, email, department) VALUES ('dave', 'dave@example.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('eve', 'eve@example.com', 'Marketing');

INSERT INTO projects (project_name, budget, status) VALUES ('Apollo', 50000, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Zeus', 75000, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Hermes', 25000, 'planned');

INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Design UI', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Audit Finance', 1, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Draft Reports', 3, 15);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Auditor');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN tags VARCHAR(200);

-- Extended dummy data insertions to increase length
INSERT INTO users (username, email, department) VALUES ('user6', 'u6@test.com', 'Sales');
INSERT INTO users (username, email, department) VALUES ('user7', 'u7@test.com', 'Sales');
INSERT INTO users (username, email, department) VALUES ('user8', 'u8@test.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('user9', 'u9@test.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('user10', 'u10@test.com', 'Engineering');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Task A', 1, 5);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Task B', 2, 5);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Task C', 3, 5);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Task D', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Task E', 2, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Task F', 3, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Task G', 1, 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Task H', 2, 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (3, 'Task I', 3, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 4);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 3);
INSERT INTO task_assignments (task_id, user_id) VALUES (4, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (5, 4);
INSERT INTO task_assignments (task_id, user_id) VALUES (6, 3);
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 5, 'Consultant');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 2, 'Coordinator');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Admin');