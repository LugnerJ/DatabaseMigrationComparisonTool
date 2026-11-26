DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50) DEFAULT 'member',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department VARCHAR(100),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    client_name VARCHAR(200)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_pinned BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;

GRANT SELECT, INSERT, UPDATE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO project_manager;

GRANT SELECT ON TABLE users TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT ON TABLE project_tasks TO developer_user;
GRANT SELECT ON TABLE task_comments TO developer_user;
GRANT SELECT ON TABLE project_assignments TO developer_user;

INSERT INTO users (username, email, role, department) VALUES ('admin_user', 'admin@org.com', 'admin', 'IT');
INSERT INTO users (username, email, role, department) VALUES ('dev_one', 'dev1@org.com', 'developer', 'Engineering');

INSERT INTO projects (project_name, status, budget) VALUES ('Migration Alpha', 'Active', 50000.00);

INSERT INTO project_tasks (project_id, assigned_to, task_name) VALUES (1, 1, 'Database Schema Setup');

INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@test.com'), ('temp_user_2', 'temp2@test.com'), ('temp_user_3', 'temp3@test.com'), ('temp_user_4', 'temp4@test.com'), ('temp_user_5', 'temp5@test.com'), ('temp_user_6', 'temp6@test.com'), ('temp_user_7', 'temp7@test.com'), ('temp_user_8', 'temp8@test.com'), ('temp_user_9', 'temp9@test.com'), ('temp_user_10', 'temp10@test.com');

INSERT INTO projects (project_name) VALUES ('Proj A'), ('Proj B'), ('Proj C'), ('Proj D'), ('Proj E'), ('Proj F'), ('Proj G'), ('Proj H'), ('Proj I'), ('Proj J');

INSERT INTO project_tasks (task_name) VALUES ('T1'), ('T2'), ('T3'), ('T4'), ('T5'), ('T6'), ('T7'), ('T8'), ('T9'), ('T10');

INSERT INTO task_comments (comment_text) VALUES ('C1'), ('C2'), ('C3'), ('C4'), ('C5'), ('C6'), ('C7'), ('C8'), ('C9'), ('C10');

INSERT INTO project_assignments (assigned_role) VALUES ('Lead'), ('Lead'), ('Lead'), ('Lead'), ('Lead'), ('Lead'), ('Lead'), ('Lead'), ('Lead'), ('Lead');

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(250);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE TEXT;

INSERT INTO users (username, email) VALUES ('extra_1', 'e1@ex.com'), ('extra_2', 'e2@ex.com'), ('extra_3', 'e3@ex.com'), ('extra_4', 'e4@ex.com'), ('extra_5', 'e5@ex.com');
INSERT INTO projects (project_name) VALUES ('K1'), ('K2'), ('K3'), ('K4'), ('K5');
INSERT INTO project_tasks (task_name) VALUES ('Sub-1'), ('Sub-2'), ('Sub-3'), ('Sub-4'), ('Sub-5');

ALTER TABLE users RENAME COLUMN bio TO profile_bio;
ALTER TABLE projects RENAME COLUMN budget TO project_budget;
ALTER TABLE project_tasks RENAME COLUMN tags TO category_tags;
ALTER TABLE task_comments RENAME COLUMN is_pinned TO pinned_status;

INSERT INTO users (username, email) VALUES ('filler_1', 'f1@ex.com'), ('filler_2', 'f2@ex.com'), ('filler_3', 'f3@ex.com'), ('filler_4', 'f4@ex.com'), ('filler_5', 'f5@ex.com'), ('filler_6', 'f6@ex.com'), ('filler_7', 'f7@ex.com'), ('filler_8', 'f8@ex.com'), ('filler_9', 'f9@ex.com'), ('filler_10', 'f10@ex.com');
INSERT INTO projects (project_name) VALUES ('P1'), ('P2'), ('P3'), ('P4'), ('P5'), ('P6'), ('P7'), ('P8'), ('P9'), ('P10');
INSERT INTO project_tasks (task_name) VALUES ('Task-1'), ('Task-2'), ('Task-3'), ('Task-4'), ('Task-5'), ('Task-6'), ('Task-7'), ('Task-8'), ('Task-9'), ('Task-10');
INSERT INTO task_comments (comment_text) VALUES ('Comm-1'), ('Comm-2'), ('Comm-3'), ('Comm-4'), ('Comm-5'), ('Comm-6'), ('Comm-7'), ('Comm-8'), ('Comm-9'), ('Comm-10');
INSERT INTO project_assignments (assigned_role) VALUES ('Support'), ('Support'), ('Support'), ('Support'), ('Support'), ('Support'), ('Support'), ('Support'), ('Support'), ('Support');
INSERT INTO users (username, email) VALUES ('last_1', 'l1@ex.com'), ('last_2', 'l2@ex.com');