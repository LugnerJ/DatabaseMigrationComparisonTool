DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    manager_id INTEGER REFERENCES users(id)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    priority INTEGER,
    due_date DATE
);
INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.com');
INSERT INTO departments (name, code, manager_id) VALUES ('Engineering', 'ENG', 1);
INSERT INTO projects (name, budget, start_date, department_id) VALUES ('Cloud Migration', 50000.00, '2023-01-01', 1);
INSERT INTO project_tasks (project_id, title, status, priority, due_date) VALUES (1, 'Setup VPC', 'COMPLETED', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, title, status, priority, due_date) VALUES (1, 'Migrate DB', 'IN_PROGRESS', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, title, status, priority, due_date) VALUES (1, 'API Auth', 'TODO', 2, '2023-04-01');
INSERT INTO project_tasks (project_id, title, status, priority, due_date) VALUES (1, 'Load Balancer', 'TODO', 3, '2023-05-01');
INSERT INTO project_tasks (project_id, title, status, priority, due_date) VALUES (1, 'CDN Setup', 'TODO', 3, '2023-06-01');
GRANT SELECT, INSERT, UPDATE ON users TO service_user;
GRANT SELECT, INSERT, UPDATE ON departments TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN auth_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE projects ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN performance_score INTEGER;
ALTER TABLE project_members ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_id VARCHAR(10);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN contractor_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN salary_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN start_assignment DATE;
ALTER TABLE project_members ADD COLUMN end_assignment DATE;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN report_to_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN version_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_flag BOOLEAN;
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('manager1', 'manager1@corp.com');
INSERT INTO users (username, email) VALUES ('hr1', 'hr1@corp.com');
INSERT INTO users (username, email) VALUES ('qa1', 'qa1@corp.com');
INSERT INTO users (username, email) VALUES ('qa2', 'qa2@corp.com');
INSERT INTO users (username, email) VALUES ('finance1', 'finance1@corp.com');
INSERT INTO users (username, email) VALUES ('sysadmin', 'sysadmin@corp.com');
INSERT INTO departments (name, code) VALUES ('HR', 'HRM');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO projects (name, department_id) VALUES ('Onboarding', 2);
INSERT INTO projects (name, department_id) VALUES ('Budget Review', 3);
INSERT INTO projects (name, department_id) VALUES ('Infrastructure Update', 1);
INSERT INTO projects (name, department_id) VALUES ('Market Research', 4);
INSERT INTO projects (name, department_id) VALUES ('CRM Migration', 5);
UPDATE users SET is_active = TRUE WHERE username = 'admin';
UPDATE departments SET active_status = TRUE WHERE code = 'ENG';
UPDATE projects SET risk_level = 'LOW' WHERE name = 'Cloud Migration';
UPDATE project_tasks SET status = 'DONE' WHERE title = 'Setup VPC';
UPDATE project_members SET skill_level = 'SENIOR' WHERE role = 'LEAD';
UPDATE users SET timezone = 'UTC' WHERE username = 'admin';
UPDATE departments SET location = 'Building A' WHERE code = 'ENG';
UPDATE projects SET phase = 'DEVELOPMENT' WHERE name = 'Cloud Migration';
UPDATE project_tasks SET complexity_score = 5 WHERE priority = 1;
UPDATE project_members SET hours_allocated = 40 WHERE project_id = 1;