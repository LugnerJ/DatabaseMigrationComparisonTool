DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS read_only_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_theme VARCHAR(50) DEFAULT 'light'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    member_id INTEGER REFERENCES project_members(member_id),
    assigned_date DATE DEFAULT CURRENT_DATE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
INSERT INTO users (username, email, full_name, last_login) VALUES ('admin', 'admin@example.com', 'System Administrator', CURRENT_TIMESTAMP);
INSERT INTO projects (project_name, description, owner_id, budget, status) VALUES ('Alpha Project', 'Initial development phase', 1, 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, title, details, priority, estimated_hours) VALUES (1, 'Setup DB', 'Initialize base schema', 5, 10);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial task assigned');
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_comment_task_id ON task_comments(task_id);
CREATE INDEX idx_member_project_id ON project_members(project_id);
CREATE INDEX idx_assignment_member_id ON project_assignments(member_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_comments_author_id ON task_comments(author_id);
CREATE INDEX idx_project_members_user_id ON project_members(user_id);
CREATE INDEX idx_project_assignments_task_id ON project_assignments(task_id);
CREATE INDEX idx_project_budget ON projects(budget);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_project_start_date ON projects(start_date);
CREATE INDEX idx_project_end_date ON projects(end_date);
CREATE INDEX idx_task_priority ON project_tasks(priority);
CREATE INDEX idx_task_difficulty ON project_tasks(difficulty_level);
CREATE INDEX idx_comment_posted_at ON task_comments(posted_at);
CREATE INDEX idx_member_role ON project_members(role);
CREATE INDEX idx_assignment_date ON project_assignments(assigned_date);
CREATE INDEX idx_user_created_at ON users(created_at);
CREATE INDEX idx_project_owner_id ON projects(owner_id);
CREATE INDEX idx_task_title ON project_tasks(title);
CREATE INDEX idx_comment_content_length ON task_comments(length(content));
CREATE INDEX idx_users_full_name ON users(full_name);
CREATE INDEX idx_projects_version_tag ON projects(version_tag);
CREATE INDEX idx_members_joined_at ON project_members(joined_at);
CREATE INDEX idx_member_clearance ON project_members(security_clearance);
CREATE INDEX idx_tasks_details_exists ON project_tasks(details) WHERE details IS NOT NULL;
CREATE INDEX idx_users_theme ON users(preferences_theme);
CREATE INDEX idx_tasks_title_trgm ON project_tasks(title);
CREATE INDEX idx_projects_desc_trgm ON projects(description);
CREATE INDEX idx_comments_text_trgm ON task_comments(content);
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(200);
ALTER TABLE task_comments ALTER COLUMN content SET DATA TYPE TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN active_status SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN difficulty_level SET DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';
ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN seniority_level SET DEFAULT 'Junior';
ALTER TABLE task_comments ALTER COLUMN likes_count SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 'NEW';
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_weight INTEGER DEFAULT 1;
ALTER TABLE users ALTER COLUMN language_preference SET DEFAULT 'en';
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE task_comments ALTER COLUMN is_edited SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN priority_weight SET DEFAULT 1;