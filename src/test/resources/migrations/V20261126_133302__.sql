DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(50),
    bio TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    head_user_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    established_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50),
    priority INTEGER DEFAULT 1,
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    created_by INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    severity_level VARCHAR(20)
);

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@corp.com', 'System', 'Administrator');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_user', 'dev@corp.com', 'Developer', 'One');

INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 250000.00);

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_dept ON projects(dept_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN arch_status VARCHAR(20) DEFAULT 'active';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score FLOAT;

INSERT INTO projects (project_name, dept_id, status) VALUES ('Database Migration', 1, 'in-progress');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Marketing Campaign', 2, 'planning');

INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Schema Creation', 2, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (1, 'Data Import', 2, 1);
INSERT INTO project_tasks (project_id, title, assigned_to, created_by) VALUES (2, 'Social Media Post', 1, 1);

UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE users SET is_active = FALSE WHERE username = 'deprecated_user';

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO users (username, email) VALUES ('temp_user', 'temp@corp.com');
DELETE FROM users WHERE username = 'temp_user';

COMMENT ON TABLE users IS 'Core user management table';
COMMENT ON TABLE projects IS 'Internal project tracking table';
COMMENT ON COLUMN users.email IS 'Primary contact email address';

-- Final verification of structure
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;