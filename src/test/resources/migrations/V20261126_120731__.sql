DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocated INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary_level INTEGER,
    status VARCHAR(50)
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    role_title VARCHAR(100),
    joined_date TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority_level INTEGER,
    budget_total INTEGER,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE,
    allocation_percentage INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO team_lead;
GRANT SELECT, UPDATE ON tasks TO team_lead;
GRANT SELECT, INSERT ON task_comments TO team_lead;
INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Sales', 'Chicago', 250000);
INSERT INTO departments (name, office_location, budget_allocated) VALUES ('Marketing', 'San Francisco', 300000);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 5);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('Bob', 'Johnson', 'bob@example.com', 1, 4);
INSERT INTO employees (first_name, last_name, email, department_id, salary_level) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, 3);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Alpha', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, manager_id, priority_level) VALUES ('Beta', '2023-02-01', 2, 2);
INSERT INTO tasks (project_id, assigned_to, task_name, description, status) VALUES (1, 1, 'Database Design', 'Create schema', 'Open');
INSERT INTO tasks (project_id, assigned_to, task_name, description, status) VALUES (1, 2, 'API Implementation', 'Write controllers', 'In Progress');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Design looks solid');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Need more time for testing');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE team_members ADD COLUMN security_clearance INTEGER;
INSERT INTO team_members (employee_id, role_title, is_lead) VALUES (1, 'Lead Architect', TRUE);
INSERT INTO team_members (employee_id, role_title, is_lead) VALUES (2, 'Developer', FALSE);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, employee_id, allocation_percentage) VALUES (1, 2, 50);