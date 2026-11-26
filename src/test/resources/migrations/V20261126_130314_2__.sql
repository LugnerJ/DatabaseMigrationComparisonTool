DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_role;
CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences VARCHAR(1000)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);
CREATE TABLE project_metadata (
    metadata_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    key_name VARCHAR(100),
    key_value VARCHAR(500),
    updated_at TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    assigned_user_id INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP,
    completion_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_on TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_role;
ALTER TABLE users ADD COLUMN department_code VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN security_level INTEGER;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN archived BOOLEAN;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_complexity INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_rights VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN temporary_access BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assignment_notes VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN status_code VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN data_format VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN validation_rules VARCHAR(500);
ALTER TABLE project_metadata ADD COLUMN is_indexed BOOLEAN;
ALTER TABLE project_metadata ADD COLUMN storage_engine VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN sync_status VARCHAR(50);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_user ON project_tasks(assigned_user_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_metadata_project ON project_metadata(project_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_status ON project_tasks(status);
CREATE INDEX idx_comments_user ON task_comments(user_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_metadata_key ON project_metadata(key_name);
CREATE INDEX idx_projects_budget ON projects(budget);
CREATE INDEX idx_tasks_deadline ON project_tasks(deadline);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_projects_category ON projects(category);
CREATE INDEX idx_tasks_flagged ON project_tasks(is_flagged);
CREATE INDEX idx_comments_created ON task_comments(created_at);
CREATE INDEX idx_assignments_role ON project_assignments(role_name);
CREATE INDEX idx_metadata_updated ON project_metadata(updated_at);
CREATE INDEX idx_projects_region ON projects(region);
CREATE INDEX idx_tasks_complexity ON project_tasks(task_complexity);
CREATE INDEX idx_users_department ON users(department_code);
CREATE INDEX idx_projects_archived ON projects(archived);
CREATE INDEX idx_tasks_completion ON project_tasks(completion_percentage);
CREATE INDEX idx_comments_thread ON task_comments(thread_id);
CREATE INDEX idx_assignments_status ON project_assignments(status_code);
CREATE INDEX idx_metadata_indexed ON project_metadata(is_indexed)