DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS read_only_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    bio_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users_profiles(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE read_only_role;

CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

GRANT developer_role TO service_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');

INSERT INTO users_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users_profiles (username, email, department_id) VALUES ('dave', 'dave@company.com', 2);
INSERT INTO users_profiles (username, email, department_id) VALUES ('eve', 'eve@company.com', 3);

INSERT INTO projects (name, budget, status, department_id) VALUES ('Cloud Migration', 50000.00, 'Active', 1);
INSERT INTO projects (name, budget, status, department_id) VALUES ('New App Design', 25000.00, 'Planning', 2);
INSERT INTO projects (name, budget, status, department_id) VALUES ('Q4 Campaign', 10000.00, 'Active', 3);

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Refactor Auth Module', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Update Database Schema', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Wireframe Homepage', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Email Blast Setup', 3);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting this now.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Need more info on the API.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Almost finished with migration.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Backend Dev');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'Designer');

ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_users_email ON users_profiles(email);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_dept ON projects(department_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE users_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

-- End of migration script block.