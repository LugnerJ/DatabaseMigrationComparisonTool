DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20),
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_data TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    lead_user_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    tags TEXT[],
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at DATE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    task_name VARCHAR(255),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    effort_hours INTEGER,
    progress_percentage INTEGER
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_app_user;

INSERT INTO departments (name, budget, description) VALUES ('Engineering', 500000.00, 'Primary technical development team');
INSERT INTO departments (name, budget, description) VALUES ('Marketing', 200000.00, 'Public relations and outreach');
INSERT INTO departments (name, budget, description) VALUES ('Operations', 150000.00, 'Internal business logistics');

INSERT INTO users (username, email, department_id, status) VALUES ('admin_user', 'admin@company.com', 1, 'active');
INSERT INTO users (username, email, department_id, status) VALUES ('dev_one', 'dev1@company.com', 1, 'active');
INSERT INTO users (username, email, department_id, status) VALUES ('dev_two', 'dev2@company.com', 1, 'inactive');

INSERT INTO projects (title, lead_user_id, start_date, priority) VALUES ('Core System Upgrade', 1, '2023-01-01', 1);
INSERT INTO projects (title, lead_user_id, start_date, priority) VALUES ('Cloud Migration', 2, '2023-06-01', 2);

INSERT INTO project_tasks (project_id, assigned_to, task_name, effort_hours) VALUES (1, 2, 'Database Schema Design', 40);
INSERT INTO project_tasks (project_id, assigned_to, task_name, effort_hours) VALUES (1, 3, 'API Integration', 80);
INSERT INTO project_tasks (project_id, assigned_to, task_name, effort_hours) VALUES (2, 2, 'IAM Configuration', 20);

ALTER TABLE users ADD COLUMN age_years INTEGER;
ALTER TABLE users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN office_location VARCHAR(200);

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;

ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_users_department ON users(department_id);
CREATE INDEX idx_projects_lead ON projects(lead_user_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);

UPDATE users SET internal_rank = 1 WHERE username = 'admin_user';
UPDATE projects SET budget_estimate = 75000.00 WHERE title = 'Core System Upgrade';
UPDATE project_tasks SET priority_level = 'High' WHERE task_name = 'Database Schema Design';

INSERT INTO departments (name, budget, description) SELECT 'Data Science', 300000.00, 'Advanced analytics' WHERE NOT EXISTS (SELECT 1 FROM departments WHERE name = 'Data Science');
UPDATE users SET bio = 'Senior Systems Architect' WHERE username = 'admin_user';
UPDATE projects SET client_name = 'Acme Corp' WHERE title = 'Core System Upgrade';
UPDATE project_tasks SET effort_hours = effort_hours + 5 WHERE project_id = 1;
INSERT INTO users (username, email, department_id, status) VALUES ('temp_user', 'temp@test.com', 2, 'inactive');
DELETE FROM users WHERE username = 'temp_user';
UPDATE projects SET milestone_count = 5 WHERE milestone_count = 0;
UPDATE project_tasks SET is_billable = FALSE WHERE effort_hours < 10;
INSERT INTO project_tasks (project_id, task_name, effort_hours) VALUES (2, 'Cleanup', 1);
DELETE FROM project_tasks WHERE task_name = 'Cleanup';
UPDATE departments SET is_active = FALSE WHERE name = 'Operations' AND budget < 200000;
UPDATE users SET office_location = 'New York' WHERE department_id = 1;
UPDATE users SET office_location = 'London' WHERE department_id = 2;
UPDATE users SET office_location = 'Remote' WHERE office_location IS NULL;
UPDATE projects SET currency_code = 'EUR' WHERE client_name = 'Acme Corp';
UPDATE projects SET tags = ARRAY['urgent', 'internal'] WHERE priority = 1;
UPDATE project_tasks SET progress_percentage = 50 WHERE project_id = 1;
UPDATE project_tasks SET progress_percentage = 0 WHERE project_id = 2;
INSERT INTO departments (name, budget, description) VALUES ('QA', 100000.00, 'Testing department');
UPDATE departments SET budget = 120000.00 WHERE name = 'QA';
DELETE FROM departments WHERE name = 'QA' AND budget < 150000;
UPDATE projects SET end_date = '2024-12-31' WHERE title = 'Core System Upgrade';
UPDATE users SET status = 'active' WHERE username = 'dev_two';
UPDATE project_tasks SET details = 'Full database schema refactoring' WHERE task_name = 'Database Schema Design';
UPDATE project_tasks SET details = 'Migrate microservices' WHERE task_name = 'API Integration';
UPDATE project_tasks SET details = 'OAuth2 setup' WHERE task_name = 'IAM Configuration';
UPDATE users SET nickname = 'Admin' WHERE username = 'admin_user';
UPDATE users SET nickname = 'D1' WHERE username = 'dev_one';
UPDATE users SET nickname = 'D2' WHERE username = 'dev_two';
UPDATE projects SET tags = ARRAY['cloud', 'scale'] WHERE title = 'Cloud Migration';
UPDATE projects SET is_completed = TRUE WHERE title = 'Cloud Migration' AND end_date IS NOT NULL;
INSERT INTO projects (title, priority) VALUES ('Dummy Project', 99);
DELETE FROM projects WHERE title = 'Dummy Project';
UPDATE departments SET updated_at = CURRENT_TIMESTAMP WHERE is_active = TRUE;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE status = 'active';
UPDATE project_tasks SET due_date = '2023-12-31' WHERE effort_hours > 30;
UPDATE project_tasks SET due_date = '2023-06-30' WHERE effort_hours <= 30;
UPDATE projects SET budget_estimate = budget_estimate * 1.1 WHERE priority = 1;
UPDATE project_tasks SET progress_percentage = 100 WHERE project_id = 2 AND effort_hours < 25;
UPDATE users SET is_verified = TRUE WHERE username = 'admin_user';
UPDATE projects SET milestone_count = 10 WHERE title = 'Core System Upgrade';
UPDATE projects SET milestone_count = 3 WHERE title = 'Cloud Migration';
UPDATE users SET bio = 'Lead Dev' WHERE username = 'dev_one';
UPDATE users SET bio = 'Support Dev' WHERE username = 'dev_two';
UPDATE project_tasks SET dependency_id = 1 WHERE task_name = 'API Integration';
UPDATE project_tasks SET is_billable = TRUE WHERE effort_hours >= 10;
DELETE FROM project_tasks WHERE effort_hours < 5;
UPDATE departments SET description = 'Main Engineering' WHERE name = 'Engineering';
UPDATE departments SET description = 'Global Marketing' WHERE name = 'Marketing';
UPDATE departments SET description = 'Logistics and Support' WHERE name = 'Operations';
UPDATE users SET status = 'on-leave' WHERE username = 'dev_two';
UPDATE projects SET tags = array_append(tags, 'beta') WHERE title = 'Core System Upgrade';
UPDATE projects SET tags = array_remove(tags, 'internal') WHERE priority = 1;
UPDATE project_tasks SET task_name = 'Database Schema v2' WHERE task_name = 'Database Schema Design';
UPDATE users SET internal_rank = 5 WHERE username = 'dev_one';
UPDATE users SET internal_rank = 2 WHERE username = 'dev_two';
UPDATE projects SET client_name = 'Global Tech' WHERE title = 'Cloud Migration';
UPDATE projects SET currency_code = 'GBP' WHERE client_name = 'Global Tech';
UPDATE project_tasks SET effort_hours = 45 WHERE task_name = 'Database Schema v2';
UPDATE project_tasks SET progress_percentage = 60 WHERE task_name = 'Database Schema v2';
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_name = 'API Integration';
UPDATE project_tasks SET priority_level = 'Low' WHERE task_name = 'IAM Configuration';
UPDATE departments SET budget = 550000.00 WHERE name = 'Engineering';
UPDATE departments SET budget = 250000.00 WHERE name = 'Marketing';
UPDATE departments SET budget = 160000.00 WHERE name = 'Operations';
UPDATE users SET profile_data = '[]' WHERE profile_data IS NULL;
UPDATE projects SET tags = ARRAY['legacy', 'core'] WHERE title = 'Core System Upgrade';
UPDATE projects SET tags = ARRAY['cloud', 'migration'] WHERE title = 'Cloud Migration';
UPDATE project_tasks SET due_date = '2024-01-15' WHERE task_name = 'Database Schema v2';
UPDATE project_tasks SET due_date = '2024-02-01' WHERE task_name = 'API Integration';
UPDATE project_tasks SET due_date = '2024-03-01' WHERE task_name = 'IAM Configuration';
UPDATE users SET is_verified = TRUE WHERE username = 'dev_one';
UPDATE users SET is_verified = FALSE WHERE username = 'dev_two';
UPDATE projects SET milestone_count = 12 WHERE title = 'Core System Upgrade';
UPDATE projects SET milestone_count = 4 WHERE title = 'Cloud Migration';
UPDATE projects SET is_completed = FALSE WHERE title = 'Core System Upgrade';
UPDATE projects SET is_completed = FALSE WHERE title = 'Cloud Migration';
UPDATE departments SET is_active = TRUE WHERE name = 'Engineering';
UPDATE departments SET is_active = TRUE WHERE name = 'Marketing';
UPDATE departments SET is_active = TRUE WHERE name = 'Operations';
UPDATE project_tasks SET is_billable = TRUE WHERE task_name = 'Database Schema v2';
UPDATE project_tasks SET is_billable = TRUE WHERE task_name = 'API Integration';
UPDATE project_tasks SET is_billable = TRUE WHERE task_name = 'IAM Configuration';
UPDATE users SET office_location = 'San Francisco' WHERE username = 'admin_user';
UPDATE users SET office_location = 'Remote' WHERE username = 'dev_one';
UPDATE users SET office_location = 'Chicago' WHERE username = 'dev_two'