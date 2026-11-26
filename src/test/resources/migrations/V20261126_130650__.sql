DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS jdoe_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(50),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER jdoe_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO jdoe_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO user_profiles VALUES (101, 'jdoe', 'jdoe@example.com', 1, TRUE, CURRENT_TIMESTAMP, 'Senior Engineer');
INSERT INTO user_profiles VALUES (102, 'asmith', 'asmith@example.com', 2, TRUE, CURRENT_TIMESTAMP, 'Marketing Manager');

INSERT INTO projects VALUES (1, 'Cloud Migration', 101, 1, '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects VALUES (2, 'Q4 Campaign', 102, 2, '2023-10-01', '2023-12-01', 'planned');

INSERT INTO project_members VALUES (1, 1, 101, 'Lead');
INSERT INTO project_members VALUES (2, 2, 102, 'Manager');

INSERT INTO project_tasks VALUES (1, 1, 'Infrastructure Setup', 1, 40, FALSE, '2023-02-01 09:00:00');
INSERT INTO project_tasks VALUES (2, 1, 'Database Migration', 1, 80, FALSE, '2023-03-01 09:00:00');
INSERT INTO project_tasks VALUES (3, 2, 'Ad Creative Design', 2, 20, FALSE, '2023-10-15 17:00:00');
INSERT INTO project_tasks VALUES (4, 2, 'Budget Review', 3, 10, FALSE, '2023-10-20 17:00:00');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN mobile_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE departments SET internal_code = 'ENG-001' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE department_id = 2;

UPDATE user_profiles SET mobile_number = '555-0101' WHERE user_id = 101;
UPDATE user_profiles SET mobile_number = '555-0102' WHERE user_id = 102;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;

UPDATE project_tasks SET notes = 'Focus on high availability' WHERE task_id = 1;
UPDATE project_tasks SET notes = 'Backup existing data' WHERE task_id = 2;
UPDATE project_tasks SET notes = 'Keep design simple' WHERE task_id = 3;
UPDATE project_tasks SET notes = 'Get manager approval' WHERE task_id = 4;

ALTER TABLE departments RENAME COLUMN office_location TO room_number;
ALTER TABLE user_profiles RENAME COLUMN bio TO profile_bio;
ALTER TABLE projects RENAME COLUMN status TO workflow_status;
ALTER TABLE project_tasks RENAME COLUMN completed TO is_done;

-- Verification Queries
SELECT * FROM departments;
SELECT * FROM user_profiles;
SELECT * FROM projects;
SELECT * FROM project_members;
SELECT * FROM project_tasks;

-- Cleanup dummy records to demonstrate flow
DELETE FROM project_tasks WHERE task_id = 4;
DELETE FROM project_members WHERE member_id = 2;

-- Finalizing schema
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;