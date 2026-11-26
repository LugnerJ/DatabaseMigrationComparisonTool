DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Product', 400000.00);

INSERT INTO users (username, email) VALUES ('alice_eng', 'alice@company.com');
INSERT INTO users (username, email) VALUES ('bob_mkt', 'bob@company.com');
INSERT INTO users (username, email) VALUES ('charlie_hr', 'charlie@company.com');
INSERT INTO users (username, email) VALUES ('diana_sales', 'diana@company.com');
INSERT INTO users (username, email) VALUES ('eve_prod', 'eve@company.com');

INSERT INTO projects (department_id, title, description, status) VALUES (1, 'Cloud Migration', 'Migrate to AWS', 'in_progress');
INSERT INTO projects (department_id, title, description, status) VALUES (2, 'Brand Refresh', 'New logo and assets', 'planned');
INSERT INTO projects (department_id, title, description, status) VALUES (5, 'Mobile App', 'New React Native app', 'in_progress');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 1, 'Configure DB', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (3, 5, 'Design UI', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (3, 5, 'Develop API', 2);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged INTEGER DEFAULT 0;

INSERT INTO users (username, email) VALUES ('fiona_fin', 'fiona@company.com');
INSERT INTO users (username, email) VALUES ('george_it', 'george@company.com');
INSERT INTO users (username, email) VALUES ('hannah_ux', 'hannah@company.com');
INSERT INTO users (username, email) VALUES ('ian_dev', 'ian@company.com');
INSERT INTO users (username, email) VALUES ('julia_qa', 'julia@company.com');

INSERT INTO projects (department_id, title, description, status) VALUES (1, 'Data Security', 'Implement mTLS', 'planned');
INSERT INTO projects (department_id, title, description, status) VALUES (3, 'Employee Portal', 'New HR software', 'planned');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (4, 7, 'Firewall rules', 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (5, 3, 'Draft forms', 1);

UPDATE projects SET status = 'completed' WHERE title = 'Cloud Migration';
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Engineering';
UPDATE users SET is_active = FALSE WHERE username = 'bob_mkt';
UPDATE project_tasks SET is_completed = TRUE WHERE task_name = 'Setup VPC';

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email) VALUES ('kevin_legal', 'kevin@company.com');
INSERT INTO users (username, email) VALUES ('linda_ops', 'linda@company.com');
INSERT INTO users (username, email) VALUES ('mike_support', 'mike@company.com');
INSERT INTO users (username, email) VALUES ('nina_dev', 'nina@company.com');
INSERT INTO users (username, email) VALUES ('oscar_qa', 'oscar@company.com');

INSERT INTO projects (department_id, title, description, status) VALUES (4, 'Q4 Campaign', 'Drive Q4 sales', 'planned');
INSERT INTO projects (department_id, title, description, status) VALUES (2, 'Video Ads', 'Marketing promo video', 'in_progress');

INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (6, 4, 'Sales forecasting', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (7, 2, 'Script writing', 1);

UPDATE departments SET office_location = 'New York' WHERE id = 1;
UPDATE departments SET office_location = 'London' WHERE id = 2;
UPDATE departments SET office_location = 'San Francisco' WHERE id = 3;
UPDATE departments SET office_location = 'Berlin' WHERE id = 4;
UPDATE departments SET office_location = 'Tokyo' WHERE id = 5;

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN role TYPE VARCHAR(100);

DELETE FROM users WHERE username = 'hannah_ux';
DELETE FROM projects WHERE status = 'archived';
DELETE FROM project_tasks WHERE priority > 5;
DELETE FROM departments WHERE budget = 0;
DELETE FROM project_members WHERE id < 0;

INSERT INTO users (username, email) VALUES ('paul_admin', 'paul@company.com');
INSERT INTO users (username, email) VALUES ('quinn_dev', 'quinn@company.com');
INSERT INTO users (username, email) VALUES ('rachel_data', 'rachel@company.com');
INSERT INTO users (username, email) VALUES ('sam_dev', 'sam@company.com');
INSERT INTO users (username, email) VALUES ('tina_qa', 'tina@company.com');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'paul_admin';
UPDATE projects SET status = 'in_progress' WHERE status = 'planned' AND title LIKE 'Q4%';
UPDATE project_tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE project_id = 2;
UPDATE project_tasks SET estimated_hours = 80 WHERE project_id = 3;

ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;

INSERT INTO users (username, email) VALUES ('uma_ux', 'uma@company.com');
INSERT INTO users (username, email) VALUES ('victor_dev', 'victor@company.com');
INSERT INTO users (username, email) VALUES ('wendy_ops', 'wendy@company.com');
INSERT INTO users (username, email) VALUES ('xander_qa', 'xander@company.com');
INSERT INTO users (username, email) VALUES ('yara_data', 'yara@company.com');

UPDATE departments SET is_remote = TRUE WHERE office_location = 'San Francisco';
UPDATE users SET department_id = 1 WHERE username LIKE '%_eng';
UPDATE projects SET client_name = 'Internal' WHERE client_name IS NULL;
UPDATE project_tasks SET complexity_level = 'High' WHERE priority = 1;
UPDATE project_tasks SET complexity_level = 'Low' WHERE priority = 3;

ALTER TABLE users ALTER COLUMN joined_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN hours_logged SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

COMMIT;