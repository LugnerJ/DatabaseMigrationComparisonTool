DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    department TEXT,
    bio TEXT
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name TEXT NOT NULL,
    hire_date DATE,
    salary_grade INTEGER,
    office_location TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON team_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;

INSERT INTO users (username, email, department, bio) VALUES ('admin', 'admin@corp.com', 'IT', 'System Administrator');
INSERT INTO users (username, email, department, bio) VALUES ('dev1', 'dev1@corp.com', 'Engineering', 'Backend Developer');

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Project', CURRENT_DATE, 50000.00, 'active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Cleanup Task', CURRENT_DATE, 1000.00, 'completed');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('UI Overhaul', CURRENT_DATE, 25000.00, 'planned');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Database Audit', CURRENT_DATE, 5000.00, 'in-progress');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Security Patching', CURRENT_DATE, 12000.00, 'active');

INSERT INTO tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Initial Setup', 1, 10.5);
INSERT INTO tasks (project_id, task_name, priority, estimated_hours) VALUES (1, 'Data Migration', 1, 40.0);
INSERT INTO tasks (project_id, task_name, priority, estimated_hours) VALUES (2, 'Remove Tables', 3, 2.0);
INSERT INTO tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Redesign Dashboard', 2, 80.0);
INSERT INTO tasks (project_id, task_name, priority, estimated_hours) VALUES (4, 'Check Tables', 2, 5.0);

INSERT INTO team_members (user_id, role_name, hire_date, salary_grade) VALUES (1, 'Lead', '2020-01-01', 5);
INSERT INTO team_members (user_id, role_name, hire_date, salary_grade) VALUES (2, 'Developer', '2021-06-15', 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting phase one');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Received setup instructions');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Migration is heavy');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Cleanup verified');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Patching applied successfully');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (4, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (5, 2);

ALTER TABLE users ADD COLUMN last_updated_by TEXT;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN owner_team TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN review_status TEXT;