DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS dev_lead;

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE dev_lead WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location_code TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT,
    last_name TEXT,
    hire_date DATE,
    salary_level INTEGER,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    task_details TEXT,
    status TEXT,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_projects_name ON projects(project_name);

INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@corp.com', 'iAmAHighlySecure!Password!1');
INSERT INTO users (username, email, password_hash) VALUES ('dev_lead', 'dev@corp.com', 'iAmAHighlySecure!Password!1');
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO departments (dept_name, location_code, budget) VALUES ('Design', 'DSN-02', 250000.00);
INSERT INTO projects (project_name, description, priority_level) VALUES ('Alpha System', 'Cloud migration project', 1);
INSERT INTO projects (project_name, description, priority_level) VALUES ('Beta UI', 'Redesigning dashboard', 2);
INSERT INTO employee_profiles (user_id, dept_id, first_name, last_name, salary_level) VALUES (1, 1, 'John', 'Doe', 10);
INSERT INTO employee_profiles (user_id, dept_id, first_name, last_name, salary_level) VALUES (2, 2, 'Jane', 'Smith', 8);
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 1, 'Setup DB', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Refactor API', 'PENDING');
INSERT INTO project_tasks (project_id, assigned_to, title, status) VALUES (2, 2, 'Wireframes', 'COMPLETED');

GRANT USAGE ON SCHEMA public TO admin_user;
GRANT USAGE ON SCHEMA public TO dev_lead;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dev_lead;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO dev_lead;

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE employee_profiles ADD COLUMN internal_rank TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

COMMENT ON TABLE users IS 'Master user table';
COMMENT ON TABLE departments IS 'Department hierarchy storage';
COMMENT ON TABLE projects IS 'Active business projects';
COMMENT ON COLUMN users.password_hash IS 'Sensitive credentials';

INSERT INTO users (username, email, password_hash) VALUES ('support_agent', 'support@corp.com', 'iAmAHighlySecure!Password!1');
INSERT INTO employee_profiles (user_id, dept_id, first_name, last_name) VALUES (3, 1, 'Support', 'User');
INSERT INTO projects (project_name, description) VALUES ('Maintenance', 'Routine updates');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Backup Logs', 'PENDING');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
UPDATE project_tasks SET status = 'COMPLETED' WHERE title = 'Setup DB';

SELECT * FROM users;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM employee_profiles;
SELECT * FROM project_tasks;