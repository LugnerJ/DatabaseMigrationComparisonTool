DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    profile_data VARCHAR(1000)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    description VARCHAR(2000)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo',
    deadline TIMESTAMP
);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@example.com', 1);
INSERT INTO projects (title, owner_id, budget, description) VALUES ('Alpha Project', 1, 50000.00, 'Main development project');
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority) VALUES (1, 1, 'Database Migration', 3);
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS internal_code VARCHAR(10);
ALTER TABLE users ADD COLUMN IF NOT EXISTS bio VARCHAR(500);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 0;
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_one', 'dev1@example.com', 1, 'Senior Developer');
INSERT INTO users (username, email, department_id, bio) VALUES ('dev_two', 'dev2@example.com', 1, 'Junior Developer');
INSERT INTO users (username, email, department_id, bio) VALUES ('marketer_one', 'mkt1@example.com', 2, 'Content Manager');
INSERT INTO projects (title, owner_id, budget, description) VALUES ('Beta Campaign', 2, 25000.00, 'Marketing drive');
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, complexity_score) VALUES (2, 4, 'Social Media Post', 2, 5);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, complexity_score) VALUES (2, 4, 'Email Blast', 1, 10);
UPDATE users SET status = 'inactive' WHERE username = 'admin_user';
UPDATE projects SET budget = budget + 5000.00 WHERE title = 'Alpha Project';
UPDATE project_tasks SET status = 'in_progress' WHERE task_name = 'Database Migration';
ALTER TABLE departments ALTER COLUMN code SET DATA TYPE VARCHAR(100);
ALTER TABLE users ALTER COLUMN username SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('R&D', 'RND');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Design', 'DES');
INSERT INTO departments (name, code) VALUES ('IT', 'IT_DEPT');
INSERT INTO users (username, email, department_id, bio) VALUES ('hr_lead', 'hr@example.com', 3, 'HR Lead');
INSERT INTO users (username, email, department_id, bio) VALUES ('sales_rep', 'sales@example.com', 4, 'Sales Rep');
INSERT INTO users (username, email, department_id, bio) VALUES ('finance_mgr', 'finance@example.com', 5, 'Finance Mgr');
INSERT INTO users (username, email, department_id, bio) VALUES ('ops_coord', 'ops@example.com', 6, 'Ops Coord');
INSERT INTO users (username, email, department_id, bio) VALUES ('legal_counsel', 'legal@example.com', 7, 'Legal Counsel');
INSERT INTO users (username, email, department_id, bio) VALUES ('support_rep', 'support@example.com', 8, 'Support Rep');
INSERT INTO users (username, email, department_id, bio) VALUES ('researcher', 'rnd@example.com', 9, 'Researcher');
INSERT INTO users (username, email, department_id, bio) VALUES ('product_mgr', 'prod@example.com', 10, 'Product Mgr');
INSERT INTO users (username, email, department_id, bio) VALUES ('designer', 'design@example.com', 11, 'Designer');
INSERT INTO users (username, email, department_id, bio) VALUES ('it_admin', 'it@example.com', 12, 'IT Admin');
INSERT INTO projects (title, owner_id, budget, description) VALUES ('HR System Audit', 5, 10000.00, 'Annual audit');
INSERT INTO projects (title, owner_id, budget, description) VALUES ('Sales Pipeline', 6, 15000.00, 'Q4 expansion');
INSERT INTO projects (title, owner_id, budget, description) VALUES ('Budget Review', 7, 5000.00, 'Fiscal review');
INSERT INTO projects (title, owner_id, budget, description) VALUES ('Cloud Infrastructure', 14, 100000.00, 'Server migration');
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, complexity_score) VALUES (3, 5, 'Update Policy', 1, 2);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, complexity_score) VALUES (4, 6, 'Call Clients', 2, 8);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, complexity_score) VALUES (5, 7, 'Analyze Expenses', 3, 12);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, complexity_score) VALUES (6, 14, 'Upgrade AWS', 3, 20);
INSERT INTO project_tasks (project_id, assignee_id, task_name, priority, complexity_score) VALUES (6, 14, 'Rotate Keys', 2, 3);
UPDATE project_tasks SET status = 'completed' WHERE priority = 1;
UPDATE projects SET is_active = FALSE WHERE budget < 8000;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS audit_log VARCHAR(1000);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE status = 'active';
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer'), (1, 3, 'Junior Dev'), (2, 4, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 5, 'Auditor'), (4, 6, 'Lead Sales'), (6, 14, 'Admin');
UPDATE project_tasks SET audit_log = 'Task initialized at ' || CURRENT_TIMESTAMP;
UPDATE projects SET description = description || ' - Priority Review Pending' WHERE budget > 20000;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM service_user;
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
SELECT COUNT(*) FROM users;
SELECT MAX(budget) FROM projects;
SELECT MIN(complexity_score) FROM project_tasks;
SELECT AVG(estimated_hours) FROM project_tasks WHERE status = 'todo'