DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS department_access;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_access (
    access_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    access_level VARCHAR(20),
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_grade INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT manager_role TO app_user;

INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (1, 'Engineering', 'ENG', 500000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (2, 'Marketing', 'MKT', 250000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (3, 'Sales', 'SLS', 300000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (4, 'HR', 'HRM', 150000.00);
INSERT INTO departments (dept_id, dept_name, dept_code, budget) VALUES (5, 'Operations', 'OPS', 400000.00);

INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('jdoe', 'jdoe@corp.com', 'John', 'Doe', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('asmith', 'asmith@corp.com', 'Alice', 'Smith', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('bwayne', 'bwayne@corp.com', 'Bruce', 'Wayne', 2);
INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('ckent', 'ckent@corp.com', 'Clark', 'Kent', 3);
INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('dprince', 'dprince@corp.com', 'Diana', 'Prince', 5);

INSERT INTO projects (project_name, description, status, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers', 'In Progress', 1);
INSERT INTO projects (project_name, description, status, manager_id) VALUES ('Global Launch', 'Marketing campaign', 'Planned', 3);
INSERT INTO projects (project_name, description, status, manager_id) VALUES ('Security Audit', 'System audit', 'Pending', 5);

INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'Database Schema update', 1, 1, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (1, 'App server config', 2, 2, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, priority, estimated_hours) VALUES (2, 'Ad creation', 3, 1, 15);

ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE department_access ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE project_members ADD COLUMN assigned_role_weight INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;

INSERT INTO department_access (dept_id, access_level) VALUES (1, 'Admin');
INSERT INTO department_access (dept_id, access_level) VALUES (2, 'Read');
INSERT INTO department_access (dept_id, access_level) VALUES (3, 'Write');
INSERT INTO department_access (dept_id, access_level) VALUES (4, 'Read');
INSERT INTO department_access (dept_id, access_level) VALUES (5, 'Admin');

INSERT INTO project_members (project_id, user_id, role, joined_date) VALUES (1, 1, 'Lead', '2023-01-01');
INSERT INTO project_members (project_id, user_id, role, joined_date) VALUES (1, 2, 'Developer', '2023-01-05');
INSERT INTO project_members (project_id, user_id, role, joined_date) VALUES (2, 3, 'Manager', '2023-02-01');
INSERT INTO project_members (project_id, user_id, role, joined_date) VALUES (3, 5, 'Security Lead', '2023-03-01');

UPDATE user_profiles SET office_location = 'New York' WHERE dept_id = 1;
UPDATE user_profiles SET office_location = 'London' WHERE dept_id = 2;
UPDATE user_profiles SET office_location = 'Tokyo' WHERE dept_id = 3;
UPDATE user_profiles SET office_location = 'Paris' WHERE dept_id = 4;
UPDATE user_profiles SET office_location = 'Berlin' WHERE dept_id = 5;

UPDATE projects SET priority_level = 1, category = 'IT' WHERE project_id = 1;
UPDATE projects SET priority_level = 2, category = 'Marketing' WHERE project_id = 2;
UPDATE projects SET priority_level = 1, category = 'Security' WHERE project_id = 3;

UPDATE project_tasks SET deadline = '2023-12-31' WHERE project_id = 1;
UPDATE project_tasks SET deadline = '2023-11-30' WHERE project_id = 2;
UPDATE project_tasks SET deadline = '2024-01-15' WHERE project_id = 3;

ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_trail VARCHAR(255);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN access_badge_number INTEGER;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN physical_address TEXT;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;