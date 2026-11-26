DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES project_members(member_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;

GRANT developer_role TO junior_dev;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Berlin', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Tokyo', 400000.00);

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('david', 'david@company.com', 3);
INSERT INTO user_profiles (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('UI Refresh', '2023-02-01', 2);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Market Research', '2023-03-01', 3);

INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (1, 'Setup AWS', 'Configure VPC and subnets', 1, 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (1, 'Deploy DB', 'RDS postgresql instance', 2, 2);
INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (2, 'Design System', 'Create components', 3, 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (3, 'Analyze Trends', 'Look at competitors', 4, 3);
INSERT INTO project_tasks (project_id, title, description, assigned_to, priority) VALUES (2, 'Update Assets', 'Icons and images', 5, 2);

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting now');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Wait for approval');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'DB running');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Drafting colors');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'Ready to review');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;

UPDATE departments SET internal_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HRS' WHERE name = 'HR';
UPDATE departments SET internal_code = 'SLS' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'OPS' WHERE name = 'Operations';

UPDATE user_profiles SET hire_date = '2020-01-01';
UPDATE projects SET status = 'IN_PROGRESS';
UPDATE project_tasks SET estimated_hours = 10;
UPDATE task_comments SET is_flagged = FALSE;
UPDATE project_assignments SET role_description = 'Member';

ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE departments SET active_flag = TRUE;
UPDATE user_profiles SET phone_number = '555-0101';
UPDATE projects SET priority_level = 1;
UPDATE project_tasks SET complexity_score = 5;
UPDATE task_comments SET reaction_code = 'LIKE';
UPDATE project_assignments SET active_status = TRUE;

ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER REFERENCES user_profiles(user_id);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN security_clearance INTEGER;

UPDATE departments SET region_id = 1;
UPDATE user_profiles SET manager_id = 1 WHERE user_id != 1;
UPDATE projects SET owner_team_id = 1;
UPDATE project_tasks SET labels = 'backend';
UPDATE task_comments SET severity_level = 'LOW';
UPDATE project_assignments SET security_clearance = 1;