DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP ROLE IF EXISTS migration_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    years_of_service INTEGER DEFAULT 0,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    priority_level SMALLINT,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(100),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_points INTEGER,
    actual_points INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;
CREATE USER migration_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON user_profiles TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT ON project_members TO worker_role;
GRANT SELECT, UPDATE(is_completed, actual_points) ON project_tasks TO worker_role;

GRANT manager_role TO migration_user;

INSERT INTO departments (dept_id, dept_name, dept_code, office_location, budget_allocation) 
VALUES (1, 'Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, office_location, budget_allocation) 
VALUES (2, 'Marketing', 'MKT', 'Building B', 250000.00);

INSERT INTO user_profiles (user_id, username, email, first_name, last_name, dept_id, hire_date) 
VALUES (101, 'jsmith', 'jsmith@company.com', 'John', 'Smith', 1, '2020-01-15');
INSERT INTO user_profiles (user_id, username, email, first_name, last_name, dept_id, hire_date) 
VALUES (102, 'dray', 'dray@company.com', 'Dave', 'Ray', 1, '2021-03-10');

INSERT INTO projects (project_id, project_name, start_date, manager_id, priority_level, total_estimated_hours) 
VALUES (5001, 'Database Migration', '2023-10-01', 101, 1, 200);

INSERT INTO project_members (member_id, project_id, user_id, role_description) 
VALUES (9001, 5001, 102, 'Developer');

INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, due_date, estimated_points) 
VALUES (8001, 5001, 'Setup Schema', 102, '2023-10-15 17:00:00+00', 5);

ALTER TABLE projects ADD COLUMN project_description TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_code = 'ENG';
UPDATE departments SET contact_email = 'mkt@company.com' WHERE dept_code = 'MKT';
UPDATE user_profiles SET phone_number = '555-0101' WHERE username = 'jsmith';
UPDATE projects SET project_description = 'Migration of legacy data' WHERE project_id = 5001;
UPDATE project_tasks SET priority = 'high' WHERE task_id = 8001;

SELECT count(*) FROM departments;
SELECT count(*) FROM user_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_members;
SELECT count(*) FROM project_tasks;

-- Finalizing infrastructure constraints and metadata
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;

-- End of migration script logic