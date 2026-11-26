DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(255),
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
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    address TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_user_id INTEGER REFERENCES users(id)
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT ON departments TO intern_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_role;

INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, location, budget) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mgr', 'bob@company.com', 1);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Alice', 'Engineer');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Bob', 'Manager');
INSERT INTO projects (title, description, priority, status) VALUES ('Database Migration', 'Migrate to PostgreSQL 16', 1, 'in-progress');
INSERT INTO project_tasks (project_id, title, assigned_user_id) VALUES (1, 'Setup Schema', 1);
INSERT INTO project_tasks (project_id, title, assigned_user_id) VALUES (1, 'Implement Roles', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial schema design complete.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Roles configured successfully.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Project Manager');
INSERT INTO departments (name, code, location, budget) VALUES ('HR', 'HR', 'Building C', 100000.00);
INSERT INTO users (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Charlie', 'Recruiter');
INSERT INTO projects (title, description, priority, status) VALUES ('Hiring Spree', 'Recruit new talent', 2, 'planned');
INSERT INTO project_tasks (project_id, title, assigned_user_id) VALUES (2, 'Interview Candidates', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Scheduling interviews.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'Hiring Lead');
INSERT INTO departments (name, code, location, budget) VALUES ('Sales', 'SAL', 'Building D', 300000.00);
INSERT INTO users (username, email, department_id) VALUES ('dave_sales', 'dave@company.com', 4);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Dave', 'Salesman');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 4, 'Sales Liaison');
INSERT INTO task_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO task_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO task_assignments (task_id, user_id) VALUES (3, 3);
INSERT INTO departments (name, code, location, budget) VALUES ('Research', 'RND', 'Building E', 1000000.00);
INSERT INTO users (username, email, department_id) VALUES ('eve_research', 'eve@company.com', 5);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Eve', 'Researcher');
INSERT INTO projects (title, description, priority, status) VALUES ('New Product R&D', 'Innovation project', 3, 'planned');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Ideation phase');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 5, 'Brainstorming session scheduled.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 5, 'Lead Researcher');
INSERT INTO departments (name, code, location, budget) VALUES ('Finance', 'FIN', 'Building F', 400000.00);
INSERT INTO users (username, email, department_id) VALUES ('frank_fin', 'frank@company.com', 6);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (6, 'Frank', 'Accountant');
INSERT INTO projects (title, description, priority, status) VALUES ('Budget Review', 'End of year review', 2, 'planned');
INSERT INTO project_tasks (project_id, title) VALUES (4, 'Prepare annual report');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 6, 'Gathering financial data.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (4, 6, 'Finance Auditor');
INSERT INTO task_assignments (task_id, user_id) VALUES (4, 5);
INSERT INTO task_assignments (task_id, user_id) VALUES (5, 6);
INSERT INTO departments (name, code, location, budget) VALUES ('Operations', 'OPS', 'Building G', 200000.00);
INSERT INTO users (username, email, department_id) VALUES ('grace_ops', 'grace@company.com', 7);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (7, 'Grace', 'Operator');
INSERT INTO projects (title, description, priority, status) VALUES ('Maintenance', 'System updates', 1, 'in-progress');
INSERT INTO project_tasks (project_id, title) VALUES (5, 'Server patching');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 7, 'Patching starting at midnight.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (5, 7, 'Sysadmin');
INSERT INTO task_assignments (task_id, user_id) VALUES (6, 7);
INSERT INTO departments (name, code, location, budget) VALUES ('Legal', 'LGL', 'Building H', 150000.00);
INSERT INTO users (username, email, department_id) VALUES ('hank_legal', 'hank@company.com', 8);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (8, 'Hank', 'Lawyer');
INSERT INTO projects (title, description, priority, status) VALUES ('Contract Review', 'Legal compliance', 1, 'in-progress');
INSERT INTO project_tasks (project_id, title) VALUES (6, 'Review vendor contracts');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 8, 'Contract pending review.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (6, 8, 'Counsel');
INSERT INTO task_assignments (task_id, user_id) VALUES (7, 8);
INSERT INTO departments (name, code, location, budget) VALUES ('IT', 'IT', 'Building I', 350000.00);
INSERT INTO users (username, email, department_id) VALUES ('ivy_it', 'ivy@company.com', 9);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (9, 'Ivy', 'Support');
INSERT INTO projects (title, description, priority, status) VALUES ('Hardware Upgrade', 'Desktop refresh', 3, 'planned');
INSERT INTO project_tasks (project_id, title) VALUES (7, 'Ordering workstations');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 9, 'Quote requested.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (7, 9, 'IT Support Lead');
INSERT INTO task_assignments (task_id, user_id) VALUES (8, 9);
INSERT INTO departments (name, code, location, budget) VALUES ('Security', 'SEC', 'Building J', 550000.00);
INSERT INTO users (username, email, department_id) VALUES ('jack_sec', 'jack@company.com', 10);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (10, 'Jack', 'Officer');
INSERT INTO projects (title, description, priority, status) VALUES ('Security Audit', 'Penetration testing', 1, 'in-progress');
INSERT INTO project_tasks (project_id, title) VALUES (8, 'Vulnerability scan');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 10, 'Testing started.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (8, 10, 'Security Officer');
INSERT INTO task_assignments (task_id, user_id) VALUES (9, 10)