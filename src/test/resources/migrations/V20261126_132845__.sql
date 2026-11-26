DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_records;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(50),
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    description TEXT,
    category_id INTEGER,
    priority_rank INTEGER,
    tags TEXT[],
    git_url VARCHAR(500),
    client_name VARCHAR(255)
);

CREATE TABLE project_records (
    record_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    record_type VARCHAR(100),
    content TEXT,
    severity_level VARCHAR(20),
    author_id INTEGER REFERENCES users(user_id),
    is_verified BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(1024),
    metadata_info TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_scope VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assignee_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    description TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    task_type VARCHAR(50)
);

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_records ADD COLUMN audit_trail TEXT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_records TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_admin;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_records TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO projects (name, status) VALUES ('Project Alpha', 'IN_PROGRESS');
INSERT INTO project_tasks (title, status) VALUES ('Initial Setup', 'TODO');

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_name ON projects(name);
CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_records_project_id ON project_records(project_id);
CREATE INDEX idx_members_user_id ON project_members(user_id);
CREATE INDEX idx_tasks_assignee_id ON project_tasks(assignee_id);
CREATE INDEX idx_projects_owner_id ON projects(owner_id);
CREATE INDEX idx_users_email ON users(email);

COMMENT ON TABLE users IS 'Table for storing system users';
COMMENT ON TABLE projects IS 'Table for managing project metadata';
COMMENT ON TABLE project_records IS 'Table for logging historical records';
COMMENT ON TABLE project_members IS 'Table for linking users to projects';
COMMENT ON TABLE project_tasks IS 'Table for tracking individual work units';

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_records ALTER COLUMN record_type SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;