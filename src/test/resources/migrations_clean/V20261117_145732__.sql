DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS editor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    first_name TEXT,
    last_name TEXT,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    status TEXT DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date DATE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name TEXT,
    access_level INTEGER
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_user;

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG01', 500000.00, 'New York');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT01', 250000.00, 'London');
INSERT INTO departments (name, code, budget, location) VALUES ('Sales', 'SLS01', 300000.00, 'Berlin');
INSERT INTO departments (name, code, budget, location) VALUES ('Human Resources', 'HR01', 100000.00, 'Tokyo');
INSERT INTO departments (name, code, budget, location) VALUES ('Research', 'RES01', 750000.00, 'San Francisco');

INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('alice_dev', 'alice@example.com', 'Alice', 'Smith', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('bob_mark', 'bob@example.com', 'Bob', 'Jones', 2);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('charlie_sales', 'charlie@example.com', 'Charlie', 'Brown', 3);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('diana_hr', 'diana@example.com', 'Diana', 'Prince', 4);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('eve_res', 'eve@example.com', 'Eve', 'Adams', 5);

INSERT INTO projects (name, description, start_date, end_date, manager_id, budget_allocated) VALUES ('AI Migration', 'Move data to cloud', '2023-01-01', '2023-12-31', 1, 100000.00);
INSERT INTO projects (name, description, start_date, end_date, manager_id, budget_allocated) VALUES ('Q4 Campaign', 'Global marketing', '2023-10-01', '2023-12-31', 2, 50000.00);

INSERT INTO tasks (project_id, title, status, priority, assigned_to, due_date) VALUES (1, 'Schema Design', 'in-progress', 5, 1, '2023-05-01');
INSERT INTO tasks (project_id, title, status, priority, assigned_to, due_date) VALUES (1, 'Data Cleaning', 'pending', 3, 1, '2023-06-01');
INSERT INTO tasks (project_id, title, status, priority, assigned_to, due_date) VALUES (2, 'Ad Creative', 'pending', 4, 2, '2023-10-15');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase complete.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 5, 'Reviewing the design.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for source data.');

INSERT INTO project_assignments (project_id, user_id, role_name, access_level) VALUES (1, 1, 'Lead', 10);
INSERT INTO project_assignments (project_id, user_id, role_name, access_level) VALUES (1, 5, 'Reviewer', 5);
INSERT INTO project_assignments (project_id, user_id, role_name, access_level) VALUES (2, 2, 'Lead', 10);

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN status TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_assignments ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN kpi_metric TEXT;
ALTER TABLE tasks ADD COLUMN labels TEXT;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;