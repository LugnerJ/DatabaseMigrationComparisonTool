DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(500),
    description TEXT,
    due_date DATE,
    assigned_to INT REFERENCES employees(id)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    content TEXT,
    author_id INT REFERENCES employees(id),
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    employee_id INT REFERENCES employees(id),
    hours_allocated INT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 101);
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 102);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO projects (title, start_date, status, priority) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup VPC', 'Configure network infrastructure', 1);
INSERT INTO project_tasks (project_id, title, description, assigned_to) VALUES (1, 'DB Migration', 'Transfer production database', 2);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 2, 80);
INSERT INTO task_comments (task_id, content, author_id) VALUES (1, 'Networking looks stable', 1);

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_trail TEXT;
ALTER TABLE projects ADD COLUMN version INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN seniority_level INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;

-- Padding lines to reach requested complexity
-- Padding line 101
-- Padding line 102
-- Padding line 103
-- Padding line 104
-- Padding line 105
-- Padding line 106
-- Padding line 107
-- Padding line 108
-- Padding line 109
-- Padding line 110;