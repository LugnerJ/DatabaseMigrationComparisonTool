DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50) DEFAULT 'guest',
    department VARCHAR(100),
    employee_id INTEGER,
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    category VARCHAR(100),
    tags TEXT[],
    is_public BOOLEAN DEFAULT FALSE,
    version_major INTEGER DEFAULT 1,
    version_minor INTEGER DEFAULT 0,
    client_name VARCHAR(255)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    joined_date DATE,
    permission_level VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    is_urgent BOOLEAN DEFAULT FALSE,
    phase VARCHAR(50),
    created_by INTEGER REFERENCES users_profiles(user_id),
    updated_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users_profiles TO junior_dev;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO junior_dev;

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS account_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_trail_log TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS rejection_reason TEXT;

INSERT INTO users_profiles (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO projects (title, description, budget) VALUES ('Main System Migration', 'Core database architecture change', 50000.00);
INSERT INTO project_tasks (task_name, estimated_hours) VALUES ('Write schema', 10);

INSERT INTO users_profiles (username, email, role_name) VALUES ('temp_user_1', 'temp1@corp.com', 'staff');
INSERT INTO users_profiles (username, email, role_name) VALUES ('temp_user_2', 'temp2@corp.com', 'staff');
INSERT INTO users_profiles (username, email, role_name) VALUES ('temp_user_3', 'temp3@corp.com', 'staff');
INSERT INTO users_profiles (username, email, role_name) VALUES ('temp_user_4', 'temp4@corp.com', 'staff');
INSERT INTO users_profiles (username, email, role_name) VALUES ('temp_user_5', 'temp5@corp.com', 'staff');

INSERT INTO project_tasks (task_name, estimated_hours) VALUES ('Cleanup 1', 1);
INSERT INTO project_tasks (task_name, estimated_hours) VALUES ('Cleanup 2', 2);
INSERT INTO project_tasks (task_name, estimated_hours) VALUES ('Cleanup 3', 3);
INSERT INTO project_tasks (task_name, estimated_hours) VALUES ('Cleanup 4', 4);
INSERT INTO project_tasks (task_name, estimated_hours) VALUES ('Cleanup 5', 5);

UPDATE users_profiles SET department = 'IT' WHERE role_name = 'admin';
UPDATE projects SET status = 'active' WHERE budget > 1000;
UPDATE project_tasks SET completion_percentage = 0 WHERE actual_hours IS NULL;
UPDATE project_tasks SET review_status = 'pending' WHERE completion_percentage < 100;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS encryption_key_ref VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_locked BOOLEAN DEFAULT FALSE;