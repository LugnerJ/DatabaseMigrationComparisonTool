DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_role_admin;
DROP USER IF EXISTS app_user_role_guest;

CREATE USER app_user_role_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_role_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    profile_bio TEXT,
    phone_number VARCHAR(50),
    preferred_language VARCHAR(10) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_role_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_role_guest;

ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(255);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN account_tier VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(50);
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);

ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_url VARCHAR(500);

ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO users (username, email, account_tier) VALUES ('admin_user', 'admin@sys.local', 'gold');
INSERT INTO users (username, email, account_tier) VALUES ('guest_user', 'guest@sys.local', 'bronze');

INSERT INTO projects (project_name, budget, owner_id) VALUES ('Alpha Project', 50000.00, 1);
INSERT INTO projects (project_name, budget, owner_id) VALUES ('Beta Project', 75000.00, 1);

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Schema Design', 'in_progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'API Integration', 'pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Frontend Mockups', 'completed');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'User Auth Implementation', 'in_progress');

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting the database migration process.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Looks good, keep going.');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');

UPDATE users SET account_tier = 'platinum' WHERE username = 'admin_user';
UPDATE projects SET progress_percentage = 25 WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET status = 'completed' WHERE title = 'Database Schema Design';
UPDATE task_comments SET content = 'Updating schema status to completed.' WHERE comment_id = 1;

DELETE FROM task_comments WHERE comment_id = 2;
DELETE FROM project_assignments WHERE assignment_id = -1;