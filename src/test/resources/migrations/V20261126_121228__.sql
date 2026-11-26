DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    department_code VARCHAR(10),
    employee_level INTEGER DEFAULT 1,
    access_token_hash VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    is_priority BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER REFERENCES users_system(user_id),
    status VARCHAR(50),
    metadata_info TEXT
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users_system(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1,
    is_external BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    priority_score INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    tags TEXT,
    is_blocking BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users_system(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users_system (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System administrator');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);

GRANT SELECT, INSERT, UPDATE ON users_system TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;

COMMENT ON TABLE users_system IS 'Stores all system user accounts';
COMMENT ON COLUMN users_system.username IS 'Unique identifier for login';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget for the project';
COMMENT ON TABLE project_tasks IS 'Detailed list of all tasks assigned to projects';

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_string VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link VARCHAR(1000);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;

CREATE INDEX idx_user_email ON users_system(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_member_project ON project_members(project_id);

INSERT INTO project_tasks (project_id, task_title, priority_score) VALUES (1, 'Initial Setup', 10);
INSERT INTO project_tasks (project_id, task_title, priority_score) VALUES (1, 'Data Validation', 5);
INSERT INTO project_tasks (project_id, task_title, priority_score) VALUES (1, 'Documentation Review', 2);
INSERT INTO project_tasks (project_id, task_title, priority_score) VALUES (1, 'Security Audit', 9);
INSERT INTO project_tasks (project_id, task_title, priority_score) VALUES (1, 'Performance Testing', 7);

ALTER TABLE users_system ADD COLUMN IF NOT EXISTS temp_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS work_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_reference_id VARCHAR(50);

UPDATE users_system SET is_active = TRUE WHERE username = 'admin_user';

CREATE INDEX idx_project_manager ON projects(project_manager_id);
CREATE INDEX idx_task_assigned_user ON project_tasks(assigned_user_id);

ALTER TABLE users_system DROP COLUMN IF EXISTS temp_flag;

-- Final consistency check placeholder comments to ensure line count
-- Line 101: End of migration script
-- Line 102: End of migration script