DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hired_date DATE,
    salary_grade INTEGER,
    bio TEXT,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES user_profiles(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES user_profiles(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Design', 'DSN');

INSERT INTO user_profiles (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('dev_one', 'dev1@corp.com', 1);

INSERT INTO projects (project_name, owner_id, budget, status) VALUES ('Migration Project', 1, 50000.00, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup DB Schema', 1, 10);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Write Migrations', 1, 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Run Tests', 2, 15);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Deploy App', 1, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Clean up', 3, 2);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(id);
ALTER TABLE project_tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES user_profiles(id);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE departments SET budget_limit = 100000.00 WHERE code = 'ENG';
UPDATE departments SET budget_limit = 80000.00 WHERE code = 'PROD';
UPDATE departments SET budget_limit = 60000.00 WHERE code = 'DSN';

INSERT INTO projects (project_name, owner_id, budget, status, complexity_score) VALUES ('Alpha', 1, 1000.00, 'Planned', 5);
INSERT INTO projects (project_name, owner_id, budget, status, complexity_score) VALUES ('Beta', 2, 2000.00, 'Active', 8);
INSERT INTO projects (project_name, owner_id, budget, status, complexity_score) VALUES ('Gamma', 2, 1500.00, 'Done', 3);

ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 0;
ALTER TABLE user_profiles ALTER COLUMN is_admin SET DEFAULT FALSE;
ALTER TABLE user_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;

UPDATE project_tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE completed = FALSE;
UPDATE project_tasks SET task_notes = 'High priority task requiring immediate attention' WHERE priority = 1;
UPDATE project_tasks SET task_notes = 'Standard task' WHERE priority = 2;
UPDATE project_tasks SET task_notes = 'Low priority background task' WHERE priority = 3;

ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN head_count INTEGER;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');

UPDATE projects SET priority_label = 'HIGH' WHERE complexity_score > 7;
UPDATE projects SET priority_label = 'MEDIUM' WHERE complexity_score BETWEEN 4 AND 7;
UPDATE projects SET priority_label = 'LOW' WHERE complexity_score < 4;

ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER REFERENCES project_tasks(id);
ALTER TABLE user_profiles ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);

INSERT INTO project_tasks (project_id, title, priority, estimated_hours, difficulty_rating) VALUES (1, 'Refactor Legacy Code', 1, 40, 5);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, difficulty_rating) VALUES (2, 'Design API', 2, 25, 4);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours, difficulty_rating) VALUES (3, 'Write Docs', 3, 10, 1);

UPDATE user_profiles SET primary_skill = 'SQL' WHERE username = 'admin_user';
UPDATE user_profiles SET primary_skill = 'Python' WHERE username = 'dev_one';
UPDATE departments SET sector = 'Corporate' WHERE code = 'ENG';
UPDATE departments SET sector = 'Productivity' WHERE code = 'PROD';
UPDATE departments SET sector = 'Creative' WHERE code = 'DSN';

ALTER TABLE user_profiles ADD COLUMN status VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN vacation_days INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;

UPDATE user_profiles SET status = 'ACTIVE', vacation_days = 20;
UPDATE projects SET completion_percentage = 0, project_type = 'INTERNAL';
UPDATE project_tasks SET is_milestone = TRUE WHERE priority = 1 AND estimated_hours > 20;

ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN visibility VARCHAR(10);
ALTER TABLE departments ADD COLUMN location_code VARCHAR(5);

UPDATE projects SET risk_level = 'LOW', visibility = 'PUBLIC';
UPDATE project_tasks SET review_status = 'PENDING', qa_passed = FALSE;
UPDATE departments SET location_code = 'HQ1';