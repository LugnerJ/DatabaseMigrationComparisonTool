DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS senior_dev;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER senior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO project_manager;
GRANT developer_role TO senior_dev;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES user_profiles(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_role;

INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin');
INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('dev_user', 'dev@corp.com', 'John', 'Doe');

INSERT INTO projects (project_name, budget, start_date, end_date, status, department_code) VALUES ('Alpha', 50000.00, '2023-01-01', '2023-12-31', 'ACTIVE', 'ENG');
INSERT INTO projects (project_name, budget, start_date, end_date, status, department_code) VALUES ('Beta', 75000.00, '2023-06-01', '2024-06-01', 'PLANNING', 'RND');

INSERT INTO project_members (user_id, project_id, role_assigned) VALUES (1, 1, 'LEAD');
INSERT INTO project_members (user_id, project_id, role_assigned) VALUES (2, 1, 'MEMBER');

INSERT INTO project_tasks (project_id, assigned_user_id, title, description, priority, due_date) VALUES (1, 2, 'Setup DB', 'Initialize base schema', 1, '2023-02-01 12:00:00');
INSERT INTO project_tasks (project_id, assigned_user_id, title, description, priority, due_date) VALUES (1, 2, 'Auth Module', 'Create login service', 2, '2023-03-01 12:00:00');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

COMMENT ON TABLE projects IS 'Stores corporate project data';
COMMENT ON COLUMN projects.budget IS 'Total project funding';
COMMENT ON TABLE user_profiles IS 'Employee user accounts';

CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_task_project ON project_tasks(project_id);

ALTER TABLE user_profiles ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;

INSERT INTO user_profiles (username, email) VALUES ('temp_user', 'temp@corp.com');
UPDATE user_profiles SET is_active = FALSE WHERE username = 'temp_user';
DELETE FROM user_profiles WHERE username = 'temp_user';

UPDATE project_tasks SET priority = priority + 1 WHERE priority < 5;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;

ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;

CREATE INDEX idx_project_department ON projects(department_code);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_user_id);
CREATE INDEX idx_membership_user ON project_members(user_id);

GRANT ALL PRIVILEGES ON TABLE user_profiles TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_members TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;

INSERT INTO user_profiles (username, email, first_name, last_name) VALUES ('consultant_1', 'con1@corp.com', 'Jane', 'Smith');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma', 100000.00, 'ON_HOLD');
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Design Phase', 1);

UPDATE projects SET budget = budget * 1.1 WHERE status = 'ACTIVE';
UPDATE project_tasks SET estimated_hours = 40 WHERE title LIKE '%Module%';

ALTER TABLE projects ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;

ALTER TABLE user_profiles RENAME COLUMN first_name TO given_name;
ALTER TABLE user_profiles RENAME COLUMN last_name TO family_name;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN title TO task_title;

CREATE INDEX idx_project_region ON projects(region_id);
CREATE INDEX idx_user_department ON user_profiles(department_id);
CREATE INDEX idx_task_complexity ON project_tasks(complexity_score);

REVOKE ALL PRIVILEGES ON TABLE projects FROM developer_role;
GRANT SELECT ON projects TO developer_role;