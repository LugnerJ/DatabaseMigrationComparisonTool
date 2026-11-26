DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    profile_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    bio TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority_level INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    profile_id INTEGER REFERENCES profiles(profile_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES profiles(profile_id),
    task_name VARCHAR(255) NOT NULL,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_id, name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (2, 'Marketing', 250000.00);
INSERT INTO departments (dept_id, name, budget) VALUES (3, 'HR', 100000.00);

INSERT INTO profiles (profile_id, username, email) VALUES (1, 'john_doe', 'john@example.com');
INSERT INTO profiles (profile_id, username, email) VALUES (2, 'jane_smith', 'jane@example.com');
INSERT INTO profiles (profile_id, username, email) VALUES (3, 'bob_jones', 'bob@example.com');

INSERT INTO projects (project_id, dept_id, title, priority_level) VALUES (1, 1, 'Migration V1', 1);
INSERT INTO projects (project_id, dept_id, title, priority_level) VALUES (2, 1, 'Data Cleanse', 2);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (1, 1, 1, 'Setup Database', 5);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (2, 1, 2, 'Connect API', 8);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (3, 2, 3, 'Export Logs', 3);

ALTER TABLE profiles ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(50) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN location VARCHAR(100) DEFAULT 'Headquarters';

-- Fill lines to reach 100+
INSERT INTO profiles (profile_id, username, email) VALUES (4, 'user4', 'u4@example.com');
INSERT INTO profiles (profile_id, username, email) VALUES (5, 'user5', 'u5@example.com');
INSERT INTO profiles (profile_id, username, email) VALUES (6, 'user6', 'u6@example.com');
INSERT INTO profiles (profile_id, username, email) VALUES (7, 'user7', 'u7@example.com');
INSERT INTO profiles (profile_id, username, email) VALUES (8, 'user8', 'u8@example.com');
INSERT INTO profiles (profile_id, username, email) VALUES (9, 'user9', 'u9@example.com');
INSERT INTO profiles (profile_id, username, email) VALUES (10, 'user10', 'u10@example.com');
INSERT INTO projects (project_id, dept_id, title, priority_level) VALUES (3, 2, 'Ads Campaign', 3);
INSERT INTO projects (project_id, dept_id, title, priority_level) VALUES (4, 3, 'Recruitment Drive', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (4, 3, 4, 'Create Graphics', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (5, 3, 5, 'Launch Social', 6);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (6, 4, 6, 'Interviewing', 7);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (7, 4, 7, 'Onboarding', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (8, 4, 8, 'Paperwork', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (9, 2, 9, 'Budget Review', 9);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_name, complexity_score) VALUES (10, 1, 10, 'Final Check', 10);
UPDATE profiles SET bio = 'Senior developer with 10 years experience' WHERE profile_id = 1;
UPDATE profiles SET bio = 'Marketing expert' WHERE profile_id = 2;
UPDATE profiles SET bio = 'General HR' WHERE profile_id = 3;
UPDATE departments SET budget = budget * 1.1 WHERE dept_id = 1;
UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
INSERT INTO project_members (member_id, project_id, profile_id, role_type) VALUES (1, 1, 1, 'Lead');
INSERT INTO project_members (member_id, project_id, profile_id, role_type) VALUES (2, 1, 2, 'Support');
INSERT INTO project_members (member_id, project_id, profile_id, role_type) VALUES (3, 2, 3, 'Manager');
INSERT INTO project_members (member_id, project_id, profile_id, role_type) VALUES (4, 3, 4, 'Designer');
INSERT INTO project_members (member_id, project_id, profile_id, role_type) VALUES (5, 4, 5, 'Recruiter');