DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_type VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    body TEXT,
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_logged INTEGER,
    assignment_date DATE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000.00, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000.00, 'Paris');

INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 90000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 95000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Evan', 'Wright', 'evan@company.com', 4, 60000, 'active');

INSERT INTO projects (title, description, budget_allocated, priority) VALUES ('Cloud Migration', 'Migrate servers to cloud', 100000, 1);
INSERT INTO projects (title, description, budget_allocated, priority) VALUES ('Mobile App', 'Develop iOS app', 150000, 2);
INSERT INTO projects (title, description, budget_allocated, priority) VALUES ('Database Audit', 'Security review', 50000, 3);
INSERT INTO projects (title, description, budget_allocated, priority) VALUES ('Customer Portal', 'New web interface', 200000, 1);
INSERT INTO projects (title, description, budget_allocated, priority) VALUES ('Internal Wiki', 'Documentation system', 20000, 4);

INSERT INTO tasks (project_id, title, completion_percentage) VALUES (1, 'Setup VPC', 100);
INSERT INTO tasks (project_id, title, completion_percentage) VALUES (1, 'Data Migration', 50);
INSERT INTO tasks (project_id, title, completion_percentage) VALUES (2, 'Design UI', 80);
INSERT INTO tasks (project_id, title, completion_percentage) VALUES (2, 'API Integration', 20);
INSERT INTO tasks (project_id, title, completion_percentage) VALUES (3, 'Patch Analysis', 90);

INSERT INTO project_members (project_id, employee_id, role_type) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_type) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_type) VALUES (2, 5, 'Designer');
INSERT INTO project_members (project_id, employee_id, role_type) VALUES (3, 4, 'Analyst');
INSERT INTO project_members (project_id, employee_id, role_type) VALUES (4, 1, 'Manager');

ALTER TABLE employees ADD COLUMN personal_note TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code CHAR(5);
ALTER TABLE project_assignments ADD COLUMN approved BOOLEAN DEFAULT FALSE;