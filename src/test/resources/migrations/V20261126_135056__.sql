DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_viewer;
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    CONSTRAINT fk_users FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES application_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES application_users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    task_title VARCHAR(250) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_task FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT fk_user_task FOREIGN KEY (assigned_to) REFERENCES application_users(user_id)
);
INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@company.com');
INSERT INTO projects (project_name, description, owner_id, budget) VALUES ('Alpha Project', 'Database Migration', 1, 50000.00);
INSERT INTO projects (project_name, description, owner_id, budget) VALUES ('Beta Project', 'UI Refactor', 1, 25000.50);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Schema design', 3);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (1, 'Data normalization', 2);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (2, 'CSS cleanup', 1);
INSERT INTO project_tasks (project_id, task_title, priority) VALUES (2, 'React components', 3);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_viewer;
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS secondary_email VARCHAR(255);
ALTER TABLE application_users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS actual_hours INTEGER;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS avatar_url TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS preferences TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS permissions_mask INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS reports_to INTEGER;
CREATE INDEX idx_user_email ON application_users(email);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'manager');
UPDATE application_users SET login_count = login_count + 1 WHERE username = 'admin_user';
UPDATE projects SET status = 'in-progress' WHERE project_name = 'Alpha Project';
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 3;
UPDATE project_tasks SET completed = TRUE WHERE task_title = 'CSS cleanup';
DELETE FROM project_tasks WHERE task_title = 'Temporary Task';
COMMIT;