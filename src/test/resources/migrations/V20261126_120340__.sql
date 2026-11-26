DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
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
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Research', 750000.00, 'Paris');

INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Brown', 'alice.brown@example.com', 2, 80000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'Wilson', 'bob.wilson@example.com', 3, 75000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Charlie', 'Davis', 'charlie.davis@example.com', 4, 85000, 'Active');

INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Alpha', 'Legacy migration', '2023-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Beta', 'Cloud transition', '2023-02-15', 2, 2);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Gamma', 'Market research', '2023-03-10', 3, 3);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Delta', 'Sales optimization', '2023-04-05', 5, 2);
INSERT INTO projects (title, description, start_date, manager_id, priority) VALUES ('Epsilon', 'Internal training', '2023-05-20', 2, 1);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 1, 10);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Refactor API', 2, 20);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Setup AWS', 1, 15);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Run Surveys', 4, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (4, 'Client CRM', 5, 30);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Refactoring in progress');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Waiting for credentials');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 4, 'Data collection started');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 5, 'CRM integration pending');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN twitter_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN github_username VARCHAR(100);
ALTER TABLE employees ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN department_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN status_label VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;