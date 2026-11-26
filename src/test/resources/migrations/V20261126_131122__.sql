DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE office_locations (
    location_id SERIAL PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location_id INTEGER REFERENCES office_locations(location_id),
    head_of_dept VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(200),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assigned VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 3,
    assigned_to INTEGER REFERENCES users(user_id),
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES departments(dept_id),
    allocation_percentage NUMERIC(5, 2)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO office_locations (city, country, floor_count) VALUES ('Berlin', 'Germany', 5);
INSERT INTO office_locations (city, country, floor_count) VALUES ('Paris', 'France', 3);
INSERT INTO office_locations (city, country, floor_count) VALUES ('Tokyo', 'Japan', 10);
INSERT INTO office_locations (city, country, floor_count) VALUES ('New York', 'USA', 20);
INSERT INTO office_locations (city, country, floor_count) VALUES ('London', 'UK', 12);

INSERT INTO departments (name, budget, location_id, head_of_dept) VALUES ('Engineering', 5000000.00, 1, 'Alice Smith');
INSERT INTO departments (name, budget, location_id, head_of_dept) VALUES ('Marketing', 2000000.00, 2, 'Bob Jones');
INSERT INTO departments (name, budget, location_id, head_of_dept) VALUES ('HR', 1000000.00, 4, 'Charlie Brown');

INSERT INTO users (username, email, full_name, dept_id) VALUES ('jdoe', 'jdoe@example.com', 'John Doe', 1);
INSERT INTO users (username, email, full_name, dept_id) VALUES ('asmith', 'asmith@example.com', 'Alice Smith', 1);

INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Cloud Migration', '2023-01-01', 2);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Data Pipeline', '2023-06-01', 2);

INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'Database Schema Setup', 1, 1);
INSERT INTO tasks (project_id, title, priority, assigned_to) VALUES (1, 'API Design', 2, 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Looks good, proceeding to next phase');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE project_assignments ADD COLUMN note TEXT;

INSERT INTO office_locations (city, country) VALUES ('Madrid', 'Spain');
INSERT INTO office_locations (city, country) VALUES ('Rome', 'Italy');
INSERT INTO office_locations (city, country) VALUES ('Oslo', 'Norway');
INSERT INTO office_locations (city, country) VALUES ('Dublin', 'Ireland');
INSERT INTO office_locations (city, country) VALUES ('Vienna', 'Austria');

INSERT INTO departments (name, budget) VALUES ('Finance', 3000000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 1500000.00);
INSERT INTO departments (name, budget) VALUES ('R&D', 8000000.00);
INSERT INTO departments (name, budget) VALUES ('Customer Support', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Legal', 200000.00);

INSERT INTO users (username, email, full_name) VALUES ('rblack', 'rblack@example.com', 'Robert Black');
INSERT INTO users (username, email, full_name) VALUES ('swhite', 'swhite@example.com', 'Susan White');
INSERT INTO users (username, email, full_name) VALUES ('gblue', 'gblue@example.com', 'George Blue');
INSERT INTO users (username, email, full_name) VALUES ('kpink', 'kpink@example.com', 'Karen Pink');
INSERT INTO users (username, email, full_name) VALUES ('cyellow', 'cyellow@example.com', 'Charlie Yellow');

INSERT INTO projects (project_name, start_date) VALUES ('Website Redesign', '2024-02-01');
INSERT INTO projects (project_name, start_date) VALUES ('Mobile App Alpha', '2024-03-15');
INSERT INTO projects (project_name, start_date) VALUES ('Internal Security Audit', '2024-04-10');
INSERT INTO projects (project_name, start_date) VALUES ('Client CRM Update', '2024-05-01');
INSERT INTO projects (project_name, start_date) VALUES ('Q3 Financial Report', '2024-07-01');

INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Review Access Logs', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (3, 'Update Firewall Policies', 1);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Fix Bug 404', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (4, 'Optimize Query Performance', 3);
INSERT INTO tasks (project_id, title, priority) VALUES (5, 'Prepare Quarterly Data', 1);