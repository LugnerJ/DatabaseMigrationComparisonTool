DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    job_title VARCHAR(50),
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_archived BOOLEAN DEFAULT FALSE,
    client_name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated INTEGER DEFAULT 0,
    performance_rating INTEGER,
    notes TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(20) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    edit_count INTEGER DEFAULT 0,
    attachment_path VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assignment_type VARCHAR(50),
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level VARCHAR(20),
    assigned_by INTEGER REFERENCES users(user_id),
    archived_at TIMESTAMP WITH TIME ZONE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO team_member;

INSERT INTO users (username, email, full_name, department, job_title) VALUES 
('admin_user', 'admin@org.com', 'Admin User', 'IT', 'Administrator'),
('pm_user', 'pm@org.com', 'Project Manager', 'Operations', 'PM'),
('dev_user', 'dev@org.com', 'Developer', 'Engineering', 'Software Engineer');

INSERT INTO projects (name, description, budget, status, manager_id) VALUES 
('Alpha Project', 'Internal infrastructure', 50000.00, 'active', 2),
('Beta Project', 'Client website revamp', 75000.00, 'planning', 2);

INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES 
(1, 2, 'Project Manager', TRUE),
(1, 3, 'Backend Developer', FALSE),
(2, 2, 'Project Manager', TRUE);

INSERT INTO tasks (project_id, assigned_to, title, status, estimated_hours) VALUES 
(1, 3, 'Set up database', 'in_progress', 10),
(1, 3, 'Create API endpoints', 'todo', 20),
(2, 3, 'UI Wireframes', 'todo', 15);

INSERT INTO task_comments (task_id, user_id, content, is_internal) VALUES 
(1, 2, 'Please ensure indices are created', TRUE),
(1, 3, 'Indices added as requested', FALSE);

INSERT INTO project_assignments (project_id, task_id, assignment_type, assigned_by) VALUES 
(1, 1, 'Development', 2),
(1, 2, 'Development', 2);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'active' WHERE name = 'Beta Project';
UPDATE tasks SET status = 'completed' WHERE title = 'Set up database';
UPDATE project_members SET performance_rating = 5 WHERE user_id = 3;
UPDATE task_comments SET edit_count = 1 WHERE comment_id = 1;
UPDATE project_assignments SET is_completed = TRUE WHERE task_id = 1;

COMMIT;