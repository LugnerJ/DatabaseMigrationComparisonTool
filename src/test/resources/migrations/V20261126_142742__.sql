DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_account;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_account WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT manager_role TO app_user_account;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Design', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 300000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 400000.00);

INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('alice_dev', 'alice@company.com', 1, 'Senior Developer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('bob_manager', 'bob@company.com', 1, 'Project Manager');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('charlie_des', 'charlie@company.com', 2, 'Lead Designer');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('diana_mkt', 'diana@company.com', 3, 'Marketing Lead');
INSERT INTO user_profiles (username, email, department_id, bio) VALUES ('evan_ops', 'evan@company.com', 5, 'Operations Manager');

INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 2, 'In Progress');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('UI Overhaul', 'Redesign user dashboard', '2023-02-15', 3, 'Planned');
INSERT INTO projects (title, description, start_date, manager_id, status) VALUES ('Campaign Q3', 'Global product launch', '2023-07-01', 4, 'Planned');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) VALUES (1, 1, 'Setup VPC', 1, '2023-01-15 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) VALUES (1, 1, 'Configure RDS', 2, '2023-01-20 17:00:00');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority, deadline) VALUES (2, 3, 'Mockup Home Page', 1, '2023-03-01 12:00:00');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;

UPDATE departments SET internal_code = 'ENG01' WHERE id = 1;
UPDATE departments SET internal_code = 'DES01' WHERE id = 2;
UPDATE departments SET internal_code = 'MKT01' WHERE id = 3;
UPDATE departments SET internal_code = 'HR01' WHERE id = 4;
UPDATE departments SET internal_code = 'OPS01' WHERE id = 5;

UPDATE user_profiles SET preferred_language = 'en' WHERE id = 1;
UPDATE user_profiles SET preferred_language = 'en' WHERE id = 2;
UPDATE user_profiles SET preferred_language = 'fr' WHERE id = 3;
UPDATE user_profiles SET preferred_language = 'es' WHERE id = 4;
UPDATE user_profiles SET preferred_language = 'en' WHERE id = 5;

UPDATE projects SET budget_limit = 100000.00 WHERE id = 1;
UPDATE projects SET budget_limit = 50000.00 WHERE id = 2;
UPDATE projects SET budget_limit = 75000.00 WHERE id = 3;

UPDATE project_tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE id = 2;
UPDATE project_tasks SET estimated_hours = 60 WHERE id = 3;

UPDATE project_members SET hours_allocated = 160;
UPDATE project_tasks SET complexity_score = 5 WHERE id = 1;
UPDATE project_tasks SET complexity_score = 3 WHERE id = 2;
UPDATE project_tasks SET complexity_score = 8 WHERE id = 3;

UPDATE projects SET priority_level = 5 WHERE id = 1;
UPDATE projects SET priority_level = 3 WHERE id = 2;
UPDATE projects SET priority_level = 4 WHERE id = 3;

UPDATE user_profiles SET office_location = 'New York' WHERE id = 1;
UPDATE user_profiles SET office_location = 'London' WHERE id = 2;
UPDATE user_profiles SET office_location = 'Paris' WHERE id = 3;
UPDATE user_profiles SET office_location = 'Madrid' WHERE id = 4;
UPDATE user_profiles SET office_location = 'Tokyo' WHERE id = 5;

SELECT * FROM departments;
SELECT * FROM user_profiles;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_members;