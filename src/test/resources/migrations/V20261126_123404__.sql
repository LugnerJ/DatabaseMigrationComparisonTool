DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_attachments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    rank_level INTEGER DEFAULT 1,
    contact_phone VARCHAR(50),
    last_login TIMESTAMP,
    user_metadata TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    description TEXT,
    priority INTEGER,
    deadline DATE,
    estimated_hours INTEGER,
    tags TEXT,
    location VARCHAR(200)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    difficulty_score INTEGER,
    start_time TIMESTAMP,
    due_time TIMESTAMP,
    progress_percentage INTEGER,
    category VARCHAR(100),
    external_reference VARCHAR(255)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_level INTEGER
);
CREATE TABLE task_attachments (
    attachment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    file_name VARCHAR(255),
    file_path VARCHAR(500),
    upload_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    uploader_id INTEGER REFERENCES users(user_id),
    file_size_bytes BIGINT,
    mime_type VARCHAR(100)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_attachments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE(status, progress_percentage) ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_factor INTEGER;
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN revision_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_attachments ADD COLUMN checksum_hash VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN exit_date TIMESTAMP;
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
INSERT INTO users (username, email, department, rank_level) VALUES ('admin', 'admin@sys.local', 'IT', 10);
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Initial Deployment', '2023-01-01', 50000.00, 'IN_PROGRESS');
INSERT INTO tasks (title, status, progress_percentage) VALUES ('Setup Database', 'COMPLETED', 100);
INSERT INTO task_comments (content, visibility_level) VALUES ('Base schema initialized', 1);
INSERT INTO project_assignments (role_name, hours_allocated) VALUES ('Architect', 40);
INSERT INTO users (username, email, department, rank_level) VALUES ('dev_user', 'dev@sys.local', 'DEV', 5);
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Cloud Migration', '2023-06-01', 120000.00, 'PLANNING');
INSERT INTO tasks (title, status, progress_percentage) VALUES ('API Gateway Setup', 'PENDING', 0);
INSERT INTO task_comments (content, visibility_level) VALUES ('Migration planning started', 1);
INSERT INTO project_assignments (role_name, hours_allocated) VALUES ('Lead Developer', 80);
INSERT INTO users (username, email, department, rank_level) VALUES ('manager_user', 'manager@sys.local', 'MGMT', 8);
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('UI Refresh', '2023-09-01', 30000.00, 'BACKLOG');
INSERT INTO tasks (title, status, progress_percentage) VALUES ('CSS Refactor', 'PENDING', 0);
INSERT INTO task_comments (content, visibility_level) VALUES ('Designing component library', 1);
INSERT INTO project_assignments (role_name, hours_allocated) VALUES ('UI Designer', 20);