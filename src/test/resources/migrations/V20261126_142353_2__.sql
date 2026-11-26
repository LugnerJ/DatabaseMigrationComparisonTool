DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    rank_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users_profiles(id),
    deadline TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    commenter_id INTEGER REFERENCES users_profiles(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_description TEXT,
    access_level INTEGER
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Data Science', 750000.50);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO users_profiles (username, email, department_id, rank_level) VALUES ('dev_lead', 'lead@company.com', 1, 5);
INSERT INTO users_profiles (username, email, department_id, rank_level) VALUES ('data_analyst', 'analyst@company.com', 2, 3);

INSERT INTO projects (title, description, priority, start_date) VALUES ('System Migration', 'Upgrade DB architecture', 1, '2023-01-01');
INSERT INTO projects (title, description, priority, start_date) VALUES ('Data Warehouse', 'Build analytical cube', 2, '2023-02-01');

INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (1, 'Setup Tables', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to) VALUES (2, 'Clean Data', 'PENDING', 2);

INSERT INTO task_comments (task_id, commenter_id, content) VALUES (1, 1, 'Initial schema definition completed.');
INSERT INTO task_comments (task_id, commenter_id, content) VALUES (2, 2, 'Cleaning scripts are being prepared.');

INSERT INTO project_assignments (project_id, user_id, role_description, access_level) VALUES (1, 1, 'Owner', 10);
INSERT INTO project_assignments (project_id, user_id, role_description, access_level) VALUES (2, 2, 'Contributor', 5);

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN location_city VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE DEFAULT CURRENT_DATE;

UPDATE departments SET location_city = 'New York' WHERE name = 'Engineering';
UPDATE departments SET location_city = 'San Francisco' WHERE name = 'Data Science';
UPDATE users_profiles SET internal_code = 'ENG-001' WHERE username = 'dev_lead';
UPDATE project_tasks SET priority_label = 'HIGH' WHERE status = 'IN_PROGRESS';
UPDATE projects SET is_archived = FALSE WHERE id = 1;
UPDATE task_comments SET importance_score = 5 WHERE id = 1;

INSERT INTO departments (name, budget, location_city) VALUES ('Marketing', 200000, 'Chicago');
INSERT INTO users_profiles (username, email, department_id, rank_level, internal_code) VALUES ('marketer1', 'mkt@company.com', 3, 2, 'MKT-001');

INSERT INTO project_tasks (project_id, task_name, status, assigned_to, priority_label) VALUES (1, 'Code Review', 'OPEN', 1, 'MEDIUM');
INSERT INTO task_comments (task_id, commenter_id, content, importance_score) VALUES (1, 1, 'Waiting for peer review', 3);

INSERT INTO project_assignments (project_id, user_id, role_description, access_level) VALUES (1, 2, 'Reviewer', 3);

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

UPDATE departments SET region = 'North America';
UPDATE users_profiles SET phone_number = '555-0101' WHERE username = 'dev_lead';
UPDATE project_tasks SET is_billable = TRUE WHERE id = 1;
UPDATE projects SET client_name = 'Acme Corp' WHERE id = 1;

INSERT INTO task_comments (task_id, commenter_id, content, importance_score) VALUES (2, 2, 'Data ingestion failed twice.', 4);
INSERT INTO project_assignments (project_id, user_id, role_description, access_level) VALUES (2, 1, 'Consultant', 2);