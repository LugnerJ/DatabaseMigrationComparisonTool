DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    department_id INTEGER
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(250),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN office_address VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level VARCHAR(20);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Building B', 150000.00);
INSERT INTO users (username, email, full_name, role_level) VALUES ('admin_user', 'admin@example.com', 'System Admin', 10);
INSERT INTO users (username, email, full_name, role_level) VALUES ('dev_one', 'dev1@example.com', 'Developer One', 2);
INSERT INTO projects (project_name, status, category) VALUES ('Migration Project', 'Active', 'Technical');
INSERT INTO project_tasks (project_id, task_title, priority, complexity_level) VALUES (1, 'Setup DB', 1, 'High');
INSERT INTO project_tasks (project_id, task_title, priority, complexity_level) VALUES (1, 'Schema Design', 2, 'Medium');
INSERT INTO project_tasks (project_id, task_title, priority, complexity_level) VALUES (1, 'Data Migration', 3, 'High');
INSERT INTO project_tasks (project_id, task_title, priority, complexity_level) VALUES (1, 'Testing', 1, 'Medium');
INSERT INTO project_tasks (project_id, task_title, priority, complexity_level) VALUES (1, 'Documentation', 5, 'Low');
INSERT INTO project_tasks (project_id, task_title, priority, complexity_level) VALUES (1, 'Deployment', 1, 'High');
INSERT INTO project_tasks (project_id, task_title, priority, complexity_level) VALUES (1, 'Review Phase', 2, 'Low');
INSERT INTO project_tasks (project_id, task_title, priority, complexity_level) VALUES (1, 'Cleanup', 4, 'Low');
UPDATE projects SET status = 'Completed' WHERE project_name = 'Migration Project';
UPDATE users SET is_active = TRUE WHERE username = 'dev_one';
UPDATE departments SET budget = budget + 10000.00 WHERE dept_name = 'Engineering';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN creation_year INTEGER;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Developer');
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1 AND task_title = 'Setup DB';
UPDATE project_tasks SET completed = TRUE WHERE project_id = 1 AND task_title = 'Schema Design';
UPDATE project_tasks SET complexity_level = 'Extreme' WHERE task_title = 'Data Migration';
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN task_title SET DATA TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE project_members ALTER COLUMN assigned_role SET DATA TYPE VARCHAR(150);
ALTER TABLE users DROP COLUMN phone_number;
ALTER TABLE users DROP COLUMN date_of_birth;
ALTER TABLE users DROP COLUMN office_address;
ALTER TABLE users DROP COLUMN middle_name;
ALTER TABLE users DROP COLUMN nickname;
ALTER TABLE users DROP COLUMN last_login;
ALTER TABLE users DROP COLUMN timezone;
ALTER TABLE users DROP COLUMN language_pref;
ALTER TABLE projects DROP COLUMN priority_score;
ALTER TABLE projects DROP COLUMN audit_trail;
ALTER TABLE projects DROP COLUMN category;
ALTER TABLE projects DROP COLUMN budget_estimate;
ALTER TABLE projects DROP COLUMN tags;
ALTER TABLE projects DROP COLUMN version_number;
ALTER TABLE projects DROP COLUMN is_public;
ALTER TABLE projects DROP COLUMN internal_notes;
ALTER TABLE project_tasks DROP COLUMN due_date;
ALTER TABLE project_tasks DROP COLUMN reviewer_id;
ALTER TABLE project_tasks DROP COLUMN complexity_level;
ALTER TABLE project_tasks DROP COLUMN assigned_user_id;
ALTER TABLE project_tasks DROP COLUMN effort_actual;
ALTER TABLE project_tasks DROP COLUMN blockers;
ALTER TABLE project_tasks DROP COLUMN is_recurring;
ALTER TABLE project_tasks DROP COLUMN tag_list;
ALTER TABLE departments DROP COLUMN contact_email;
ALTER TABLE departments DROP COLUMN manager_name;
ALTER TABLE departments DROP COLUMN building_code;
ALTER TABLE departments DROP COLUMN is_remote;
ALTER TABLE departments DROP COLUMN creation_year