DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    member_id INTEGER REFERENCES team_members(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, member_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO staff_member;
GRANT SELECT ON users TO staff_member;
GRANT SELECT ON projects TO staff_member;
GRANT SELECT, UPDATE ON tasks TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('dev_user', 'dev@company.com', 1);
INSERT INTO projects (name, description, department_id) VALUES ('Cloud Migration', 'Migrating services to cloud', 1);
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Setup VPC', 1, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Configure Database', 2, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Migrate User Data', 1, 'Pending');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Still waiting for access');

ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN assigned_to_user_id INTEGER REFERENCES users(id);

INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR', 100000.00, 'Floor 1');
INSERT INTO departments (name, code, budget, location) VALUES ('Finance', 'FIN', 300000.00, 'Floor 2');
INSERT INTO departments (name, code, budget, location) VALUES ('Sales', 'SLS', 200000.00, 'Floor 3');
INSERT INTO departments (name, code, budget, location) VALUES ('Research', 'RND', 400000.00, 'Floor 4');
INSERT INTO departments (name, code, budget, location) VALUES ('Legal', 'LEG', 150000.00, 'Floor 5');

INSERT INTO users (username, email, department_id, phone_number) VALUES ('hr_lead', 'hr@company.com', 3, '555-0101');
INSERT INTO users (username, email, department_id, phone_number) VALUES ('fin_lead', 'fin@company.com', 4, '555-0102');
INSERT INTO users (username, email, department_id, phone_number) VALUES ('sales_lead', 'sales@company.com', 5, '555-0103');
INSERT INTO users (username, email, department_id, phone_number) VALUES ('research_lead', 'rnd@company.com', 6, '555-0104');
INSERT INTO users (username, email, department_id, phone_number) VALUES ('legal_lead', 'legal@company.com', 7, '555-0105');

UPDATE tasks SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET status = 'In Progress' WHERE id = 2;
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP WHERE status = 'Completed';
UPDATE projects SET is_completed = TRUE WHERE id = 1;

INSERT INTO projects (name, description, department_id) VALUES ('New Office Setup', 'Renovating floor 5', 7);
INSERT INTO projects (name, description, department_id) VALUES ('Budget Audit', 'Annual review', 4);
INSERT INTO projects (name, description, department_id) VALUES ('Market Expansion', 'EU branch', 5);
INSERT INTO projects (name, description, department_id) VALUES ('Patent Filing', 'New discovery', 6);
INSERT INTO projects (name, description, department_id) VALUES ('Policy Update', 'Corporate guidelines', 3);

INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Paint walls', 3, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (3, 'Review ledger', 1, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (4, 'Analyze competitors', 2, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (5, 'Document research', 2, 'Pending');
INSERT INTO tasks (project_id, title, priority, status) VALUES (6, 'Write policy', 3, 'Pending');

DELETE FROM task_comments WHERE id = 2;
DELETE FROM tasks WHERE priority > 5;
DELETE FROM users WHERE username = 'non_existent_user';

ALTER TABLE team_members ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);