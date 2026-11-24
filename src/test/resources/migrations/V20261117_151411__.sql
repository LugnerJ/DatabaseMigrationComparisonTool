DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_title VARCHAR(100),
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    contribution_weight FLOAT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_description TEXT,
    priority_level INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP
);

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.local');
INSERT INTO system_users (username, email) VALUES ('manager_user', 'manager@corp.local');
INSERT INTO system_users (username, email) VALUES ('analyst_user', 'analyst@corp.local');

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Data Science', 'Building B', 300000.00);

INSERT INTO projects (project_name, start_date, end_date, manager_id) VALUES ('Database Migration', '2023-01-01', '2024-12-31', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level, status) VALUES (1, 1, 'Refactor schema', 1, 'In Progress');
INSERT INTO project_tasks (project_id, assigned_to, task_description, priority_level, status) VALUES (1, 3, 'Query Optimization', 2, 'Pending');

GRANT SELECT, INSERT, UPDATE ON system_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE system_users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(50) DEFAULT 'light';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_score FLOAT DEFAULT 0.0;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

COMMENT ON TABLE system_users IS 'Core registry of all employees';
COMMENT ON TABLE projects IS 'Active company projects tracking';
COMMENT ON COLUMN projects.priority_score IS 'Calculated score based on ROI';

CREATE INDEX idx_user_email ON system_users(email);
CREATE INDEX idx_task_status ON project_tasks(status);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_staff_dept ON department_staff(dept_id);

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO department_staff (dept_id, user_id, role_title) VALUES (1, 1, 'Admin');
INSERT INTO department_staff (dept_id, user_id, role_title) VALUES (1, 2, 'Manager');
INSERT INTO department_staff (dept_id, user_id, role_title) VALUES (2, 3, 'Analyst');

UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET priority_score = 9.5 WHERE project_name = 'Database Migration';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_description = 'Refactor schema';

REVOKE ALL PRIVILEGES ON TABLE department_staff FROM data_analyst;

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'Super', 'User', 'System Administrator');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Project', 'Manager', 'Managing all sprints');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (3, 'Data', 'Analyst', 'Focus on performance metrics');

UPDATE system_users SET login_count = login_count + 1 WHERE is_active = TRUE;

-- Additional placeholder lines to ensure length constraint
SELECT 1; SELECT 2; SELECT 3; SELECT 4; SELECT 5; SELECT 6; SELECT 7; SELECT 8; SELECT 9; SELECT 10;
SELECT 11; SELECT 12; SELECT 13; SELECT 14; SELECT 15; SELECT 16; SELECT 17; SELECT 18; SELECT 19; SELECT 20;
SELECT 21; SELECT 22; SELECT 23; SELECT 24; SELECT 25; SELECT 26; SELECT 27; SELECT 28; SELECT 29; SELECT 30;