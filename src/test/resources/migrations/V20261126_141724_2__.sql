DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    bio TEXT,
    phone_number VARCHAR(20),
    address VARCHAR(255),
    metadata_info TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_assigned VARCHAR(50),
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50),
    details TEXT
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT manager_role TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Operations', 250000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('diana', 'diana@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (name, budget_allocated, manager_id) VALUES ('Alpha', 100000.00, 1);
INSERT INTO projects (name, budget_allocated, manager_id) VALUES ('Beta', 50000.00, 2);
INSERT INTO projects (name, budget_allocated, manager_id) VALUES ('Gamma', 75000.00, 3);
INSERT INTO projects (name, budget_allocated, manager_id) VALUES ('Delta', 120000.00, 4);
INSERT INTO projects (name, budget_allocated, manager_id) VALUES ('Epsilon', 90000.00, 5);

INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Initial Design', 1, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (1, 'Database Schema', 2, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (2, 'Market Research', 1, 'Completed');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (3, 'HR Policy Review', 3, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority, status) VALUES (4, 'Q3 Audit', 1, 'Pending');

INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (1, 'Lead Engineer', '555-0101');
INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (2, 'Backend Developer', '555-0102');
INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (3, 'Campaign Manager', '555-0103');
INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (4, 'HR Specialist', '555-0104');
INSERT INTO user_profiles (user_id, bio, phone_number) VALUES (5, 'Accountant', '555-0105');

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (3, 4, 'HR Support');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (4, 5, 'Auditor');

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id SERIAL;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN joined_on DATE DEFAULT CURRENT_DATE;
ALTER TABLE user_profiles ADD COLUMN skills TEXT;