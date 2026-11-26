DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user_role;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS app_service_account;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    hours_allocated INTEGER DEFAULT 0
);

CREATE ROLE analyst_role;
CREATE ROLE app_user_role;

CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_role;

GRANT analyst_role TO report_viewer;
GRANT app_user_role TO app_service_account;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO projects (project_name, budget) VALUES ('Alpha Phase', 50000.00);
INSERT INTO project_tasks (project_id, title) VALUES (1, 'Initial Setup');

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100) DEFAULT 'internal';
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);

-- Extended dummy data injection simulation
INSERT INTO users (username, email) VALUES ('user1', 'u1@ex.com'), ('user2', 'u2@ex.com'), ('user3', 'u3@ex.com'), ('user4', 'u4@ex.com'), ('user5', 'u5@ex.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Build', 75000.00, 'active'), ('Gamma Research', 120000.00, 'pending');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Frontend Logic', 40), (2, 'API Integration', 60), (3, 'Data Cleaning', 120);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe'), (3, 'Jane', 'Smith');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial check complete'), (2, 2, 'Pending external data');

-- Adding more structure to ensure depth
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN assigned_to_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users ADD COLUMN access_level INTEGER DEFAULT 1;

-- Verification of table existence and indexes
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_member_project ON project_members(project_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_profile_user ON user_profiles(user_id);
CREATE INDEX idx_projects_manager ON projects(project_manager_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to_user_id);