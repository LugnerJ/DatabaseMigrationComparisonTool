DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_teams (
    team_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    team_name VARCHAR(100),
    lead_name VARCHAR(100)
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255),
    role_type VARCHAR(20),
    hire_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    task_description TEXT,
    hours_estimated INTEGER,
    status VARCHAR(20) DEFAULT 'open'
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_teams TO manager_user;
GRANT SELECT ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_teams TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);

INSERT INTO departments (dept_id, dept_name, budget, office_location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, budget, office_location) VALUES (2, 'Marketing', 250000.00, 'Building B');
INSERT INTO departments (dept_id, dept_name, budget, office_location) VALUES (3, 'HR', 100000.00, 'Building C');

INSERT INTO projects (project_id, dept_id, title, start_date, end_date, priority) VALUES (101, 1, 'Core Database Migration', '2023-01-01', '2024-01-01', 5);
INSERT INTO projects (project_id, dept_id, title, start_date, end_date, priority) VALUES (102, 1, 'API Refactoring', '2023-06-01', '2023-12-31', 4);
INSERT INTO projects (project_id, dept_id, title, start_date, end_date, priority) VALUES (103, 2, 'Q4 Campaign', '2023-09-01', '2023-11-30', 3);

INSERT INTO user_profiles (user_id, username, email, role_type, hire_date, internal_code) VALUES (1, 'alice_eng', 'alice@company.com', 'admin', '2020-01-01', 'A001');
INSERT INTO user_profiles (user_id, username, email, role_type, hire_date, internal_code) VALUES (2, 'bob_dev', 'bob@company.com', 'user', '2021-03-15', 'B002');
INSERT INTO user_profiles (user_id, username, email, role_type, hire_date, internal_code) VALUES (3, 'charlie_dev', 'charlie@company.com', 'user', '2022-07-20', 'C003');

INSERT INTO project_teams (team_id, project_id, team_name, lead_name) VALUES (1, 101, 'Backend Squad', 'Alice Eng');
INSERT INTO project_teams (team_id, project_id, team_name, lead_name) VALUES (2, 102, 'API Team', 'Bob Dev');

INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, hours_estimated, status) VALUES (1, 101, 2, 'Setup schemas', 20, 'done');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, hours_estimated, status) VALUES (2, 101, 3, 'Index optimization', 40, 'in_progress');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, hours_estimated, status) VALUES (3, 102, 2, 'Write documentation', 10, 'open');

ALTER TABLE projects RENAME COLUMN priority TO importance_level;
ALTER TABLE user_profiles RENAME COLUMN email TO contact_email;
ALTER TABLE project_tasks ALTER COLUMN hours_estimated SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN is_active SET DEFAULT true;

INSERT INTO projects (project_id, dept_id, title, start_date, end_date, importance_level) VALUES (104, 3, 'Recruitment Drive', '2023-10-01', '2023-12-01', 2);
INSERT INTO project_teams (team_id, project_id, team_name, lead_name) VALUES (3, 103, 'Social Media Group', 'Charlie Dev');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, hours_estimated, status) VALUES (4, 103, 3, 'Create Ads', 15, 'open');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, hours_estimated, status) VALUES (5, 104, 1, 'Review Resumes', 30, 'open');

UPDATE projects SET is_active = false WHERE project_id = 101;
UPDATE projects SET importance_level = 5 WHERE project_id = 102;
UPDATE user_profiles SET role_type = 'superuser' WHERE username = 'alice_eng';

ALTER TABLE projects ADD COLUMN total_budget_allocated INTEGER;
ALTER TABLE project_teams ADD COLUMN team_size INTEGER;
ALTER TABLE user_profiles ADD COLUMN active_status BOOLEAN DEFAULT true;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;

INSERT INTO projects (project_id, dept_id, title, start_date, end_date, importance_level) VALUES (105, 1, 'Cloud Migration', '2024-02-01', '2024-06-01', 5);
INSERT INTO project_teams (team_id, project_id, team_name, lead_name) VALUES (4, 105, 'Cloud Ninjas', 'Alice Eng');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, hours_estimated, status) VALUES (6, 105, 1, 'Provision Servers', 50, 'open');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, hours_estimated, status) VALUES (7, 105, 2, 'Migrate DB', 80, 'open');

UPDATE project_tasks SET priority_score = 10 WHERE status = 'done';
UPDATE project_tasks SET priority_score = 5 WHERE status = 'in_progress';
UPDATE project_teams SET team_size = 5 WHERE team_id = 1;
UPDATE project_teams SET team_size = 3 WHERE team_id = 2;
UPDATE project_teams SET team_size = 4 WHERE team_id = 3;
UPDATE project_teams SET team_size = 6 WHERE team_id = 4;

ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(20, 2);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN status TYPE VARCHAR(50);
ALTER TABLE user_profiles ALTER COLUMN internal_code SET DATA TYPE VARCHAR(20);
ALTER TABLE project_teams ALTER COLUMN team_name SET DATA TYPE VARCHAR(200);

DELETE FROM project_tasks WHERE hours_estimated < 5;
DELETE FROM project_teams WHERE team_size = 0;
DELETE FROM projects WHERE importance_level < 1;

UPDATE projects SET total_budget_allocated = 50000 WHERE project_id = 101;
UPDATE projects SET total_budget_allocated = 30000 WHERE project_id = 102;
UPDATE projects SET total_budget_allocated = 20000 WHERE project_id = 103;
UPDATE projects SET total_budget_allocated = 10000 WHERE project_id = 104;
UPDATE projects SET total_budget_allocated = 100000 WHERE project_id = 105;

ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_teams ADD COLUMN objective TEXT;

INSERT INTO user_profiles (user_id, username, contact_email, role_type, hire_date, internal_code) VALUES (4, 'dave_guest', 'dave@external.com', 'guest', '2023-01-01', 'D004');
INSERT INTO projects (project_id, dept_id, title, start_date, end_date, importance_level) VALUES (106, 2, 'Brand Refresh', '2024-01-01', '2024-03-01', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_description, hours_estimated, status) VALUES (8, 106, 4, 'Logo Design', 40, 'open');

UPDATE departments SET region = 'North America' WHERE dept_id = 1;
UPDATE departments SET region = 'EMEA' WHERE dept_id = 2;
UPDATE departments SET region = 'APAC' WHERE dept_id = 3;

ALTER TABLE project_tasks ALTER COLUMN deadline SET DEFAULT CURRENT_DATE;
ALTER TABLE user_profiles ALTER COLUMN contact_email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN importance_level SET DEFAULT 1;
ALTER TABLE project_teams ALTER COLUMN team_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN office_location SET DEFAULT 'HQ';

INSERT INTO project_teams (team_id, project_id, team_name, lead_name) VALUES (5, 106, 'Creative Team', 'Dave Guest');
UPDATE project_teams SET objective = 'Refreshing brand identity' WHERE team_id = 5;
UPDATE project_teams SET objective = 'Migrating database to cloud' WHERE team_id = 4;
UPDATE project_teams SET objective = 'Building microservices' WHERE team_id = 2;

VACUUM ANALYZE departments;
VACUUM ANALYZE projects;
VACUUM ANALYZE user_profiles;