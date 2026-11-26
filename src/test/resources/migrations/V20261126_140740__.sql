DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_auth;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS data_manager;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users_auth (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users_auth(user_id),
    start_date DATE NOT NULL,
    deadline DATE,
    priority_level INTEGER DEFAULT 1,
    project_code VARCHAR(20) UNIQUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_auth(user_id),
    status VARCHAR(50),
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_auth(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_auth(user_id),
    role_description VARCHAR(255),
    allocated_percentage NUMERIC(5, 2)
);

CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_generator;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO data_manager;

INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Engineering', 'Building A', 101);
INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Marketing', 'Building B', 102);
INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('HR', 'Building C', 103);
INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Finance', 'Building D', 104);
INSERT INTO departments (dept_name, office_location, budget_code) VALUES ('Sales', 'Building E', 105);

INSERT INTO users_auth (username, email, password_hash, role, dept_id) VALUES ('admin', 'admin@corp.com', 'hash_val_1', 'admin', 1);
INSERT INTO users_auth (username, email, password_hash, role, dept_id) VALUES ('user1', 'u1@corp.com', 'hash_val_2', 'user', 1);
INSERT INTO users_auth (username, email, password_hash, role, dept_id) VALUES ('user2', 'u2@corp.com', 'hash_val_3', 'user', 2);
INSERT INTO users_auth (username, email, password_hash, role, dept_id) VALUES ('user3', 'u3@corp.com', 'hash_val_4', 'user', 2);
INSERT INTO users_auth (username, email, password_hash, role, dept_id) VALUES ('user4', 'u4@corp.com', 'hash_val_5', 'user', 3);

INSERT INTO projects (project_name, owner_id, start_date, project_code) VALUES ('Alpha', 1, '2023-01-01', 'PRJ-001');
INSERT INTO projects (project_name, owner_id, start_date, project_code) VALUES ('Beta', 2, '2023-02-01', 'PRJ-002');
INSERT INTO projects (project_name, owner_id, start_date, project_code) VALUES ('Gamma', 2, '2023-03-01', 'PRJ-003');

INSERT INTO project_tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Initial Design', 2, 'Completed', 40.5);
INSERT INTO project_tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (1, 'Database Schema', 1, 'In Progress', 25.0);
INSERT INTO project_tasks (project_id, title, assigned_to, status, estimated_hours) VALUES (2, 'Market Analysis', 3, 'Pending', 15.0);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Great job on the initial design');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Thanks, moving to next phase');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Need more index coverage');

INSERT INTO project_assignments (project_id, user_id, role_description, allocated_percentage) VALUES (1, 2, 'Lead Developer', 100.00);
INSERT INTO project_assignments (project_id, user_id, role_description, allocated_percentage) VALUES (1, 3, 'QA Tester', 50.00);
INSERT INTO project_assignments (project_id, user_id, role_description, allocated_percentage) VALUES (2, 3, 'Researcher', 50.00);

ALTER TABLE users_auth ADD COLUMN mobile_number VARCHAR(20);
ALTER TABLE users_auth ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;