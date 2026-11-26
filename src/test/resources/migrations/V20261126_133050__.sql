DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(500)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO users (username, email, profile_data) VALUES ('admin', 'admin@sys.local', 'System Administrator Account');
INSERT INTO projects (project_name, budget) VALUES ('Migration Alpha', 50000.00);
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Initialize Schema', 'Initial setup of relational structure');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, department) VALUES ('dev_user_01', 'dev01@company.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev_user_02', 'dev02@company.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev_user_03', 'dev03@company.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev_user_04', 'dev04@company.com', 'QA');
INSERT INTO users (username, email, department) VALUES ('dev_user_05', 'dev05@company.com', 'QA');

INSERT INTO project_assignments (user_id, project_id, is_lead) VALUES (2, 1, TRUE);
INSERT INTO project_assignments (user_id, project_id, is_lead) VALUES (3, 1, FALSE);
INSERT INTO project_assignments (user_id, project_id, is_lead) VALUES (4, 1, FALSE);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting the implementation phase now.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 3, 'Reviewed the schema requirements.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 4, 'Ready for unit testing.');

UPDATE tasks SET estimated_hours = 10, completed = TRUE WHERE task_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 1;

ALTER TABLE task_comments ALTER COLUMN comment_text SET DATA TYPE VARCHAR(2000);
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Refactor DB', 'Review indices and constraints', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Clean logs', 'Remove old audit logs', 1);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Update docs', 'Documentation for migration', 3);

ALTER TABLE users ALTER COLUMN profile_data SET DEFAULT 'New user profile';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 0;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'High priority task.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 5, 'Will handle this during the weekend.');

ALTER TABLE projects RENAME COLUMN budget TO project_budget;
ALTER TABLE tasks RENAME COLUMN title TO task_title;

ALTER TABLE users ALTER COLUMN email TYPE VARCHAR(320);

INSERT INTO users (username, email, department) VALUES ('monitor_01', 'monitor@sys.local', 'Ops');
INSERT INTO users (username, email, department) VALUES ('monitor_02', 'monitor2@sys.local', 'Ops');

ALTER TABLE projects ADD COLUMN category VARCHAR(50) DEFAULT 'General';

UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 6, 'Monitoring enabled.');

ALTER TABLE tasks ALTER COLUMN description TYPE TEXT;

INSERT INTO users (username, email, department) VALUES ('extern_01', 'ext1@vendor.com', 'External');
INSERT INTO users (username, email, department) VALUES ('extern_02', 'ext2@vendor.com', 'External');

ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;

UPDATE projects SET confidential = TRUE WHERE project_id = 1;

INSERT INTO tasks (project_id, task_title, description) VALUES (1, 'Finalize Security', 'Review permissions');

ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';

UPDATE task_comments SET visibility = 'internal' WHERE author_id = 1;

INSERT INTO users (username, email, department) VALUES ('arch_01', 'arch@company.com', 'Architecture');
INSERT INTO users (username, email, department) VALUES ('arch_02', 'arch2@company.com', 'Architecture');

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'queued';

INSERT INTO tasks (project_id, task_title, description) VALUES (1, 'Deploy Patch', 'Roll out fix to prod');

ALTER TABLE projects ADD COLUMN created_by VARCHAR(50) DEFAULT 'system';

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 7, 'Deployment scheduled for midnight.');

ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO users (username, email, department) VALUES ('hr_01', 'hr@company.com', 'HR');

ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);

UPDATE tasks SET tags = 'urgent,fix' WHERE task_id = 2;

ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Adding tags for tracking.');

ALTER TABLE project_assignments ADD COLUMN end_date TIMESTAMP;

UPDATE project_assignments SET end_date = CURRENT_TIMESTAMP + INTERVAL '1 month' WHERE assignment_id = 1;

ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';

INSERT INTO users (username, email, department) VALUES ('test_runner', 'test@company.com', 'QA');

ALTER TABLE tasks ALTER COLUMN task_title TYPE VARCHAR(500);

ALTER TABLE project_assignments ADD COLUMN note VARCHAR(1000);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 8, 'Final documentation update.');