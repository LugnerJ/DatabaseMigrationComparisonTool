DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_role;

CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users_app(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    department VARCHAR(100)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_primary_contact BOOLEAN DEFAULT FALSE,
    workload_percentage INTEGER DEFAULT 100
);

GRANT SELECT, INSERT, UPDATE ON users_app TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_role;

INSERT INTO users_app (username, email, full_name) VALUES ('admin_user', 'admin@corp.local', 'System Administrator');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Infrastructure Migration', 'Moving internal servers to cloud', 1);

CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_members_user ON project_members(user_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

ALTER TABLE users_app ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 1;

INSERT INTO tasks (task_name, project_id, status) VALUES ('Setup VPC', 1, 'in-progress');
INSERT INTO tasks (task_name, project_id, status) VALUES ('Configure Security Groups', 1, 'todo');
INSERT INTO tasks (task_name, project_id, status) VALUES ('Migrate Database', 1, 'todo');
INSERT INTO tasks (task_name, project_id, status) VALUES ('Update Documentation', 1, 'todo');
INSERT INTO tasks (task_name, project_id, status) VALUES ('Verify Backups', 1, 'todo');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started working on VPC configuration.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'VPC subnet created successfully.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Reviewing firewall rules.');
INSERT INTO project_assignments (task_id, user_id, workload_percentage) VALUES (1, 1, 50);
INSERT INTO project_assignments (task_id, user_id, workload_percentage) VALUES (2, 1, 25);
INSERT INTO project_assignments (task_id, user_id, workload_percentage) VALUES (3, 1, 100);
INSERT INTO project_assignments (task_id, user_id, workload_percentage) VALUES (4, 1, 10);
INSERT INTO project_assignments (task_id, user_id, workload_percentage) VALUES (5, 1, 30);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Security Audit', 'Reviewing internal security protocols', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Software Update', 'Updating internal tools', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Hardware Refresh', 'Purchasing new laptop models', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('HR Portal Upgrade', 'Enhancing employee self-service', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Network Optimization', 'Reducing latency across sites', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Storage Upgrade', 'Scaling storage arrays', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Cloud Integration', 'Connecting local to cloud', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Backup Strategy', 'Optimizing off-site backups', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Performance Review', 'Analyzing system bottlenecks', 1);
INSERT INTO projects (project_name, description, owner_id) VALUES ('Training Session', 'Conducting devops workshops', 1);