DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    priority_level INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    status TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    task_details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES user_profiles(id),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date DATE
);

GRANT SELECT ON departments TO guest_user;
GRANT SELECT ON user_profiles TO guest_user;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON project_tasks TO guest_user;

GRANT SELECT, INSERT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;

INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Design', 'Building B', 1002);
INSERT INTO departments (department_name, office_location, budget_code) VALUES ('Management', 'Building C', 1003);

INSERT INTO user_profiles (username, email, department_id, metadata_info) VALUES ('admin_user', 'admin@corp.com', 3, 'System Administrator');
INSERT INTO user_profiles (username, email, department_id, metadata_info) VALUES ('dev_one', 'dev1@corp.com', 1, 'Senior Developer');
INSERT INTO user_profiles (username, email, department_id, metadata_info) VALUES ('dev_two', 'dev2@corp.com', 1, 'Junior Developer');

INSERT INTO projects (project_name, description, priority_level, start_date, status, manager_id) 
VALUES ('Migration Alpha', 'Complex Database Migration', 1, '2023-01-01', 'ACTIVE', 1);
INSERT INTO projects (project_name, description, priority_level, start_date, status, manager_id) 
VALUES ('Beta Portal', 'Internal Web Application', 2, '2023-02-15', 'PLANNED', 1);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, due_date) 
VALUES (1, 'Schema Design', 20, 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, due_date) 
VALUES (1, 'Data Validation', 15, 3, '2023-03-05');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_to, due_date) 
VALUES (2, 'Frontend Layout', 40, 2, '2023-04-01');

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN project_lead_email TEXT;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;

INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (1, 3, 'QA Engineer');
INSERT INTO project_members (project_id, user_id, role_description) VALUES (2, 2, 'Full Stack Developer');

UPDATE projects SET progress_percentage = 25.50 WHERE id = 1;
UPDATE projects SET progress_percentage = 10.00 WHERE id = 2;
UPDATE user_profiles SET internal_rank = 1 WHERE username = 'admin_user';
UPDATE user_profiles SET internal_rank = 5 WHERE username = 'dev_one';
UPDATE user_profiles SET internal_rank = 10 WHERE username = 'dev_two';
UPDATE departments SET phone_extension = 5501 WHERE department_name = 'Engineering';
UPDATE departments SET phone_extension = 5502 WHERE department_name = 'Design';
UPDATE departments SET phone_extension = 5503 WHERE department_name = 'Management';

INSERT INTO project_tasks (project_id, task_name, task_details, estimated_hours, assigned_to, priority_label)
SELECT p.id, 'Routine Maintenance', 'Quarterly database checkup', 5, u.id, 'LOW'
FROM projects p, user_profiles u
WHERE p.project_name = 'Migration Alpha' AND u.username = 'dev_one';

SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks WHERE is_completed = FALSE;
SELECT p.project_name, u.username FROM projects p JOIN user_profiles u ON p.manager_id = u.id;

ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN division_head TEXT;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2) DEFAULT 0;

UPDATE departments SET division_head = 'John Doe' WHERE department_name = 'Engineering';
UPDATE departments SET division_head = 'Jane Smith' WHERE department_name = 'Design';
UPDATE departments SET division_head = 'Robert Brown' WHERE department_name = 'Management';

SELECT * FROM projects WHERE priority_level < 3;
SELECT DISTINCT role_description FROM project_members;
SELECT department_name, office_location FROM departments WHERE budget_code > 1000;

COMMIT;