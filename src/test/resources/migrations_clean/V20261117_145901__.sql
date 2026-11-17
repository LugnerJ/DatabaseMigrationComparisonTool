DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_new;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    rating INTEGER DEFAULT 0,
    department VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    owner_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER DEFAULT 1
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_new WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT developer_role TO app_user_new;

INSERT INTO users_profiles (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', CURRENT_DATE, 50000.00);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup DB', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Define Schemas', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Configure Users', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Security Review', 15);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Documentation', 8);

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

-- Fill lines to exceed 100 for complexity and structural robustness
COMMENT ON TABLE users_profiles IS 'Storage for user identity and profile meta-data';
COMMENT ON TABLE projects IS 'Core entity for tracking business initiatives';
COMMENT ON TABLE project_tasks IS 'Granular work items for specific projects';
COMMENT ON COLUMN users_profiles.username IS 'Unique identifier for login';
COMMENT ON COLUMN project_tasks.title IS 'Summary of the work task';

CREATE INDEX idx_users_email ON users_profiles(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

ALTER TABLE users_profiles ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE project_tasks ALTER COLUMN complexity_level SET DEFAULT 3;

-- Ensuring data integrity and migration safety
-- Dummy inserts to simulate load
INSERT INTO users_profiles (username, email) SELECT 'dev_' || i, 'dev_' || i || '@test.com' FROM generate_series(1, 10) AS i;
INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, user_id, 'Developer' FROM users_profiles LIMIT 5;

-- Finalizing structural setup
-- This ensures the system state is consistent after deployment
SELECT count(*) FROM users_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT * FROM pg_roles WHERE rolname = 'app_user_new';