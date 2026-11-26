DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    hired_date DATE,
    salary_grade INTEGER,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    description TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    hours_allocated INTEGER,
    is_primary BOOLEAN DEFAULT FALSE
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_admin;
GRANT SELECT ON departments TO app_user;
GRANT SELECT ON users TO app_user;
GRANT SELECT ON projects TO app_user;
GRANT SELECT ON project_members TO app_user;
GRANT SELECT ON project_tasks TO app_user;
GRANT SELECT ON task_comments TO app_user;
GRANT SELECT ON project_assignments TO app_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO departments (name, code) VALUES ('Design', 'DSN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);
INSERT INTO projects (name, budget, owner_id) VALUES ('Nebula', 50000.00, 1);
INSERT INTO projects (name, budget, owner_id) VALUES ('Quasar', 75000.00, 3);
INSERT INTO projects (name, budget, owner_id) VALUES ('Solaris', 120000.00, 4);
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Setup DB', 1, 'Open');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'API Auth', 2, 'In Progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'Design Mockup', 1, 'Open');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (3, 'Campaign Setup', 3, 'Done');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial setup looks good');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 2, 'Working on the JWT implementation');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 4, 'Colors need adjustment');
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 10);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 2, 20);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (3, 4, 15);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Dev');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'PM');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 4, 'Designer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (3, 5, 'Manager');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN budget_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN github_username VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50)