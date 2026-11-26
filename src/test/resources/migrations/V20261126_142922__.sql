DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS company_departments;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE company_departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(id),
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE,
    preferences_theme VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(id),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER DEFAULT 0,
    is_urgent BOOLEAN DEFAULT FALSE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;

GRANT SELECT ON company_departments TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO company_departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO company_departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO company_departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO company_departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO company_departments (name, code) VALUES ('Human Resources', 'HR');

INSERT INTO user_profiles (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('ops_lead', 'ops@corp.com', 2);

INSERT INTO projects (title, description, budget, status, manager_id) VALUES ('Database Migration', 'Migrate to PG 16', 50000.00, 'IN_PROGRESS', 1);

INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline) VALUES (1, 1, 'Schema Design', '2024-12-31 23:59:59');
INSERT INTO project_tasks (project_id, assigned_to, task_name, deadline) VALUES (1, 2, 'Data Cleaning', '2024-12-30 18:00:00');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE company_departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN building_name VARCHAR(100);

INSERT INTO company_departments (name, code, location_city) VALUES ('Finance', 'FIN', 'New York');
INSERT INTO user_profiles (username, email, department_id) VALUES ('finance_manager', 'finance@corp.com', 6);

UPDATE user_profiles SET is_locked = TRUE WHERE username = 'admin_user' AND failed_attempts > 5;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET completion_percentage = 100 WHERE completion_percentage > 95;

DELETE FROM project_tasks WHERE project_id IN (SELECT id FROM projects WHERE status = 'ARCHIVED');
DELETE FROM project_members WHERE role = 'GUEST';

COMMENT ON TABLE company_departments IS 'Organizational structure data';
COMMENT ON TABLE projects IS 'Active and historical project tracking';
COMMENT ON TABLE project_tasks IS 'Task breakdown for individual projects';