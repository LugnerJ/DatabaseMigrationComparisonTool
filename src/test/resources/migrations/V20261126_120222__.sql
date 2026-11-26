DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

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
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    profile_data TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON users TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO app_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);

INSERT INTO projects (title, description, owner_id, budget, start_date) 
VALUES ('Cloud Migration', 'Migrate all services to cloud', 1, 50000.00, '2023-01-01');
INSERT INTO projects (title, description, owner_id, budget, start_date) 
VALUES ('Q1 Campaign', 'Launch new marketing campaign', 3, 20000.00, '2023-02-01');

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 1, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 2, 40);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Social Media Post', 3, 5);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;

INSERT INTO users (username, email, department_id) VALUES ('dave', 'dave@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('frank', 'frank@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('grace', 'grace@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('heidi', 'heidi@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('ivan', 'ivan@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('judy', 'judy@company.com', 1);

INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Auth Integration', 4, 20);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'API Design', 8, 15);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Email Blast', 7, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Copywriting', 9, 8);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Testing', 10, 30);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Documentation', 4, 12);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Graphics', 6, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Client Review', 3, 5);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Refactoring', 5, 25);
INSERT INTO project_tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Deployment', 1, 5);

UPDATE projects SET status = 'in-progress' WHERE id = 1;
UPDATE project_tasks SET completed = TRUE WHERE project_id = 2 AND id < 10;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 6, 'Designer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 7, 'Writer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 8, 'Architect');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 9, 'Editor');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 10, 'QA');

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id IN (1, 2, 3, 4);
UPDATE departments SET is_active = FALSE WHERE name = 'Operations';

ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN title TYPE VARCHAR(500);

SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM departments;
SELECT * FROM project_members;