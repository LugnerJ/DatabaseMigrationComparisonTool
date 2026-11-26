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
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    status VARCHAR(50),
    priority_rank INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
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
    assignment_date DATE,
    role_title VARCHAR(100)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT ALL PRIVILEGES ON departments TO manager_user;
GRANT ALL PRIVILEGES ON employees TO manager_user;
GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON tasks TO manager_user;
GRANT ALL PRIVILEGES ON task_comments TO manager_user;
GRANT ALL PRIVILEGES ON project_assignments TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_level) VALUES (1, 'John', 'Doe', 'j.doe@example.com', '2022-01-15', 85000.00, 3);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, role_level) VALUES (1, 'Jane', 'Smith', 'j.smith@example.com', '2023-03-22', 92000.00, 4);
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, priority_rank) VALUES ('Database Migration', 'Migrate legacy data to PG16', '2024-01-01', '2024-12-31', 100000.00, 'In Progress', 1);
INSERT INTO projects (name, description, start_date, end_date, budget_allocated, status, priority_rank) VALUES ('API Redesign', 'Refactor endpoints for scalability', '2024-02-01', '2024-06-01', 50000.00, 'Planned', 2);
INSERT INTO tasks (project_id, assigned_to, title, details, deadline, estimated_hours, actual_hours, completion_percentage) VALUES (1, 1, 'Schema Design', 'Define normalized tables', '2024-03-01 17:00:00', 40, 35, 100);
INSERT INTO tasks (project_id, assigned_to, title, details, deadline, estimated_hours, actual_hours, completion_percentage) VALUES (1, 2, 'Migration Scripting', 'Write SQL migration files', '2024-04-01 17:00:00', 80, 20, 25);
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_title) VALUES (1, 1, '2024-01-01', 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, assignment_date, role_title) VALUES (1, 2, '2024-01-01', 'Senior Developer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema design complete');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Looks good to me');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;