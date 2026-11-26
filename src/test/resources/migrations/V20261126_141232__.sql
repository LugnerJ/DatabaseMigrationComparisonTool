DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS report_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    role_level INTEGER DEFAULT 1,
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_role VARCHAR(100),
    allocated_hours INTEGER
);
CREATE ROLE analyst_role;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO report_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 1500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 500000.00);
INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO projects (title, description, status, department_id) VALUES ('Cloud Migration', 'Migrating systems', 'IN_PROGRESS', 1);
INSERT INTO projects (title, description, status, department_id) VALUES ('Winter Campaign', 'Q4 Marketing push', 'PLANNING', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Configure Database', 10);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 1, 'Setup CI/CD', 5);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 2, 'Design Banners', 3);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Database configuration complete.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Schema migrations initiated.');
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (1, 1, 'Lead Architect', 160);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (2, 2, 'Project Manager', 80);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
INSERT INTO users (username, email) VALUES ('charlie_hr', 'charlie@company.com');
INSERT INTO users (username, email) VALUES ('dana_ops', 'dana@company.com');
INSERT INTO users (username, email) VALUES ('eve_sales', 'eve@company.com');
INSERT INTO users (username, email) VALUES ('frank_support', 'frank@company.com');
INSERT INTO users (username, email) VALUES ('grace_finance', 'grace@company.com');
INSERT INTO users (username, email) VALUES ('heidi_legal', 'heidi@company.com');
INSERT INTO users (username, email) VALUES ('ivan_qa', 'ivan@company.com');
INSERT INTO users (username, email) VALUES ('judy_prod', 'judy@company.com');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Optimize Queries', 8);
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Update Documentation', 2);
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'CI/CD pipeline is running.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 2, 'First draft of banners sent.');
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO departments (name, code) VALUES ('Legal', 'LGL');
INSERT INTO departments (name, code) VALUES ('Quality Assurance', 'QA');
INSERT INTO departments (name, code) VALUES ('Product', 'PROD');
INSERT INTO departments (name, code) VALUES ('Security', 'SEC');
INSERT INTO departments (name, code) VALUES ('Customer Support', 'SUP');
INSERT INTO team_members (user_id, department_id, role_level) VALUES (3, 4, 2);
INSERT INTO team_members (user_id, department_id, role_level) VALUES (4, 1, 2);
INSERT INTO team_members (user_id, department_id, role_level) VALUES (5, 5, 1);
INSERT INTO team_members (user_id, department_id, role_level) VALUES (6, 9, 3);
INSERT INTO team_members (user_id, department_id, role_level) VALUES (7, 6, 2);
INSERT INTO team_members (user_id, department_id, role_level) VALUES (8, 8, 4);
INSERT INTO team_members (user_id, department_id, role_level) VALUES (9, 7, 2);
INSERT INTO team_members (user_id, department_id, role_level) VALUES (10, 3, 2);
INSERT INTO projects (title, status) VALUES ('Internal Audit', 'OPEN');
INSERT INTO projects (title, status) VALUES ('Security Patching', 'CRITICAL');
INSERT INTO projects (title, status) VALUES ('Brand Refresh', 'PLANNED');
INSERT INTO projects (title, status) VALUES ('Compliance Review', 'ACTIVE');
INSERT INTO projects (title, status) VALUES ('Market Expansion', 'RESEARCH');
INSERT INTO projects (title, status) VALUES ('API Integration', 'DEVELOPMENT');
INSERT INTO projects (title, status) VALUES ('Server Maintenance', 'ROUTINE');
INSERT INTO projects (title, status) VALUES ('Team Building', 'PLANNED');
INSERT INTO projects (title, status) VALUES ('Data Cleaning', 'IN_PROGRESS');
INSERT INTO projects (title, status) VALUES ('User Training', 'ACTIVE');