DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT NOT NULL,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON task_comments TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON users_profiles TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;
GRANT SELECT ON task_comments TO intern_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building A', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Legal', 'Building D', 300000.00);

INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('alice', 'alice@company.com', 1, 'Senior Engineer');
INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('bob', 'bob@company.com', 1, 'Junior Developer');
INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('charlie', 'charlie@company.com', 2, 'Marketing Lead');
INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('dave', 'dave@company.com', 3, 'Sales Executive');
INSERT INTO users_profiles (username, email, department_id, bio) VALUES ('eve', 'eve@company.com', 4, 'HR Specialist');

INSERT INTO projects (title, status, owner_id) VALUES ('Project Alpha', 'IN_PROGRESS', 1);
INSERT INTO projects (title, status, owner_id) VALUES ('Project Beta', 'PLANNED', 1);
INSERT INTO projects (title, status, owner_id) VALUES ('Project Gamma', 'COMPLETED', 3);

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize Postgres', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Write Queries', 'Migration scripts', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Design API', 'Define endpoints', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Campaign Launch', 'Social media ads', 3);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on this.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Do you need help?');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'This is a complex task.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 3, 'Make sure to check the KPIs.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Contributor');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 1, 'Manager');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'Manager');

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE departments ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN department_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);