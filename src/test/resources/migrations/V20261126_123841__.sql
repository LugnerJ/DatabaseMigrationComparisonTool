DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS data_analyst;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    access_level VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO user_profiles (username, email, dept_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('bob_hr', 'bob@company.com', 2);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('charlie_fin', 'charlie@company.com', 3);

INSERT INTO projects (title, budget, status) VALUES ('Cloud Migration', 50000.00, 'in_progress');
INSERT INTO projects (title, budget, status) VALUES ('Payroll System', 25000.00, 'planning');

INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Refactor Auth Module', 5, 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup Kubernetes Cluster', 4, 80);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Migrate DB Schemas', 3, 20);

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location VARCHAR(100);

COMMENT ON TABLE projects IS 'Main registry for company initiatives';
COMMENT ON COLUMN projects.budget IS 'Budget in USD';

-- Additional complex structure padding
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    user_performed VARCHAR(100),
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(255),
    is_locked BOOLEAN
);

INSERT INTO system_settings VALUES ('max_connections', '100', false);
INSERT INTO system_settings VALUES ('maintenance_mode', 'false', true);

-- Finalizing sequence usage for internal logic simulation
SELECT nextval(pg_get_serial_sequence('user_profiles', 'id'));
SELECT nextval(pg_get_serial_sequence('projects', 'id'));
SELECT nextval(pg_get_serial_sequence('departments', 'id'));