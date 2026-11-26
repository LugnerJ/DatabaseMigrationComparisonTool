DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    role_type VARCHAR(20) DEFAULT 'member',
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER DEFAULT 1,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    owner_id INTEGER REFERENCES users(id)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(id),
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    project_id INTEGER REFERENCES projects(id),
    hours_allocated INTEGER,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON users TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, department_id) VALUES ('alice_manager', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_analyst', 'bob@company.com', 2);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Cloud Migration', 'Migrate on-prem servers', 50000.00, 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Initial Audit', 3, 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Started the audit');
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (2, 1, 20);
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Research', 'RSH');
INSERT INTO users (username, email, department_id) VALUES ('charlie_dev', 'charlie@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dave_hr', 'dave@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('eve_marketing', 'eve@company.com', 3);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('AI Research', 'Develop new models', 100000.00, 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Define scope', 2, 3);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (2, 'Data gathering', 1, 3);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (3, 2, 100);
UPDATE users SET phone_number = '555-0101' WHERE username = 'alice_manager';
UPDATE projects SET progress_percentage = 10 WHERE title = 'Cloud Migration';
UPDATE tasks SET estimated_hours = 20 WHERE title = 'Initial Audit';
UPDATE task_comments SET visibility_level = 'public' WHERE comment_text = 'Started the audit';
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('IT Support', 'ITS');
INSERT INTO users (username, email, department_id) VALUES ('frank_legal', 'frank@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('grace_finance', 'grace@company.com', 5);
INSERT INTO users (username, email, department_id) VALUES ('heidi_it', 'heidi@company.com', 6);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Fiscal Audit', 'Annual budget check', 25000.00, 2);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Collect invoices', 3, 5);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (3, 'Review tax docs', 2, 5);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (5, 3, 60);
UPDATE projects SET category = 'Operations' WHERE title = 'Cloud Migration';
UPDATE projects SET category = 'Research' WHERE title = 'AI Research';
UPDATE projects SET category = 'Finance' WHERE title = 'Fiscal Audit';
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
INSERT INTO departments (name, code) VALUES ('Logistics', 'LOG');
INSERT INTO departments (name, code) VALUES ('Facility', 'FAC');
INSERT INTO departments (name, code) VALUES ('Publicity', 'PUB');
INSERT INTO users (username, email, department_id) VALUES ('ivan_log', 'ivan@company.com', 7);
INSERT INTO users (username, email, department_id) VALUES ('judy_fac', 'judy@company.com', 8);
INSERT INTO users (username, email, department_id) VALUES ('kevin_pub', 'kevin@company.com', 9);
INSERT INTO projects (title, description, budget, owner_id) VALUES ('Supply Chain', 'Optimization of routes', 75000.00, 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (4, 'Map routes', 1, 7);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (4, 'Vendor contact', 2, 7);
INSERT INTO project_assignments (user_id, project_id, hours_allocated) VALUES (7, 4, 30);
UPDATE tasks SET review_status = 'pending' WHERE project_id = 4;
UPDATE tasks SET review_status = 'approved' WHERE project_id = 3;
UPDATE tasks SET review_status = 'in_progress' WHERE project_id = 2;
UPDATE task_comments SET reaction_count = 0 WHERE task_id > 0;
UPDATE project_assignments SET bonus_tier = 1 WHERE user_id > 0;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_audience VARCHAR(100);
ALTER TABLE tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;