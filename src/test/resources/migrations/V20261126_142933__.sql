DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE,
    department VARCHAR(100),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES users(user_id),
    description TEXT,
    is_archived BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    verification_code VARCHAR(10),
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_manager;

GRANT SELECT ON users TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;

ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(512);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(512);
ALTER TABLE tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(512);

INSERT INTO users (user_id, username, email, department, job_title) VALUES (1, 'admin', 'admin@system.local', 'IT', 'Administrator');
INSERT INTO users (user_id, username, email, department, job_title) VALUES (2, 'manager', 'mgr@system.local', 'Management', 'Project Lead');

INSERT INTO projects (project_id, project_name, budget, status, owner_id) VALUES (101, 'Migration Alpha', 50000.00, 'ACTIVE', 2);

INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5001, 101, 1, 'Schema Initialization', 3);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5002, 101, 2, 'User Authorization', 2);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5003, 101, 1, 'Data Consistency', 5);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5004, 101, 2, 'Logging Implementation', 3);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5005, 101, 1, 'Backup Verification', 4);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5006, 101, 2, 'UI Refinement', 2);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5007, 101, 1, 'API Documentation', 1);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5008, 101, 2, 'Integration Test', 5);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5009, 101, 1, 'Performance Tuning', 4);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, difficulty_level) VALUES (5010, 101, 2, 'Deploy to Staging', 3);

INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (1, 5001, 2, 'Initial commit of the schema.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (2, 5002, 1, 'Added role-based access control.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (3, 5003, 2, 'Ensuring foreign key constraints.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (4, 5004, 1, 'Log rotation enabled.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (5, 5005, 2, 'Backup successful.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (6, 5006, 1, 'Adjusting CSS for better readability.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (7, 5007, 2, 'Swagger docs generated.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (8, 5008, 1, 'Tests passing on CI.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (9, 5009, 2, 'Optimized index usage.');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (10, 5010, 1, 'Ready for deployment.');