DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS view_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    salary_grade INTEGER,
    office_phone VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at DATE
);

CREATE ROLE manager_role;
CREATE ROLE editor_role;
CREATE USER view_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO view_only_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO editor_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO manager_role;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 150000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'White', 'bob.white@corp.com', 3, '2022-07-10');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Green', 'charlie.green@corp.com', 4, '2023-01-20');

INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Alpha', '2024-01-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Beta', '2024-02-01', 'Planned', 2);
INSERT INTO projects (project_name, start_date, status, manager_id) VALUES ('Gamma', '2024-03-01', 'Delayed', 3);

INSERT INTO tasks (project_id, title, description, estimated_hours) VALUES (1, 'Setup DB', 'Initialize Postgres schema', 10);
INSERT INTO tasks (project_id, title, description, estimated_hours) VALUES (1, 'Design API', 'Create REST endpoints', 20);
INSERT INTO tasks (project_id, title, description, estimated_hours) VALUES (2, 'Draft Docs', 'Write initial requirements', 5);

INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (1, 1, 'Lead', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (1, 2, 'Dev', '2024-01-05');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (2, 3, 'Analyst', '2024-02-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);

UPDATE employees SET middle_name = 'Middle' WHERE id = 1;
UPDATE projects SET internal_code = 'PRJ-001' WHERE id = 1;
UPDATE tasks SET severity = 'High' WHERE id = 1;
UPDATE departments SET contact_email = 'eng@corp.com' WHERE id = 1;

ALTER TABLE employees ALTER COLUMN office_phone SET DATA TYPE VARCHAR(60);
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);

-- Extended dummy operations for length
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM task_comments;
SELECT current_database();
SELECT version();
SELECT now();