DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER,
    owner_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    is_completed BOOLEAN DEFAULT FALSE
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
    role VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000, 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 75000, 'Marketing Specialist');
INSERT INTO projects (name, description, start_date, end_date, status, budget_allocated, owner_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 'In Progress', 150000, 1);
INSERT INTO projects (name, description, start_date, end_date, status, budget_allocated, owner_id) VALUES ('Brand Refresh', 'Update company logo and site', '2023-06-01', '2023-09-01', 'Planned', 50000, 2);
INSERT INTO tasks (project_id, title, priority, due_date, assigned_to, is_completed) VALUES (1, 'Initial Analysis', 1, '2023-02-01', 1, TRUE);
INSERT INTO tasks (project_id, title, priority, due_date, assigned_to, is_completed) VALUES (1, 'Provisioning', 2, '2023-03-01', 1, FALSE);
INSERT INTO tasks (project_id, title, priority, due_date, assigned_to, is_completed) VALUES (2, 'Logo Design', 1, '2023-07-01', 2, FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Completed initial analysis phase.');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Project Lead');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(id);
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Research', 300000, 'Boston', 'R&D-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 400000, 'Seattle', 'SLS-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Finance', 250000, 'London', 'FIN-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Legal', 150000, 'Washington', 'LEG-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('IT Support', 120000, 'Denver', 'ITS-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Design', 220000, 'Austin', 'DSN-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Ops', 350000, 'Miami', 'OPS-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Admin', 90000, 'Phoenix', 'ADM-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Logistics', 180000, 'Dallas', 'LOG-01');
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Support', 110000, 'Atlanta', 'SUP-01');