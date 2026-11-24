DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_alpha;
DROP ROLE IF EXISTS db_user_beta;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_rating NUMERIC(5, 2),
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(id),
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    priority_level INTEGER DEFAULT 1,
    project_metadata TEXT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_description VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    deadline TIMESTAMP,
    complexity_points INTEGER,
    task_notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE db_user_alpha WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE db_user_beta WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT manager_role TO db_user_alpha;
GRANT analyst_role TO db_user_beta;

INSERT INTO departments (name, office_location, budget_code) VALUES ('Engineering', 'Building A', 1001);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Marketing', 'Building B', 1002);
INSERT INTO departments (name, office_location, budget_code) VALUES ('Sales', 'Building C', 1003);
INSERT INTO users_profiles (username, email, department_id, internal_rating) VALUES ('alice', 'alice@company.com', 1, 9.5);
INSERT INTO users_profiles (username, email, department_id, internal_rating) VALUES ('bob', 'bob@company.com', 2, 8.2);
INSERT INTO projects (title, owner_id, start_date, priority_level) VALUES ('Cloud Migration', 1, '2023-01-01', 5);
INSERT INTO projects (title, owner_id, start_date, priority_level) VALUES ('Brand Refresh', 2, '2023-02-01', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, complexity_points) VALUES (1, 1, 'Setup Database', 'Completed', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, complexity_points) VALUES (1, 1, 'Configure Auth', 'In Progress', 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, complexity_points) VALUES (2, 2, 'Draft Logos', 'Pending', 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, status, complexity_points) VALUES (2, 2, 'Content Strategy', 'Pending', 7);

ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN years_of_experience INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 1;

UPDATE users_profiles SET years_of_experience = 5 WHERE username = 'alice';
UPDATE users_profiles SET years_of_experience = 3 WHERE username = 'bob';
UPDATE projects SET progress_percentage = 25.50 WHERE id = 1;
UPDATE projects SET is_confidential = TRUE WHERE priority_level > 4;
UPDATE project_tasks SET priority_rank = 2 WHERE complexity_points > 8;

INSERT INTO project_members (project_id, user_id, role_description) SELECT id, owner_id, 'Lead' FROM projects;

CREATE INDEX idx_user_dept ON users_profiles(department_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_project_owner ON projects(owner_id);

ALTER TABLE users_profiles ALTER COLUMN username SET STATISTICS 100;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE departments ALTER COLUMN name SET STORAGE EXTENDED;

ANALYZE departments;
ANALYZE users_profiles;
ANALYZE projects;
ANALYZE project_tasks;