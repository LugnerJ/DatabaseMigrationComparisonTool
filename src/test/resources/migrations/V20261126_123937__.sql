DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;

GRANT manager_role TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Building E');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', 80000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Johnson', 'alice.j@example.com', 60000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Brown', 'bob.b@example.com', 55000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@example.com', 95000, 4);

INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Cloud Integration', '2023-06-01', '2024-06-01', 2, 'Planning');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Marketing Campaign', '2023-03-01', '2023-09-01', 3, 'Active');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('UI Redesign', '2023-04-01', '2023-10-01', 2, 'Active');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Security Audit', '2023-07-01', '2023-08-01', 1, 'Pending');

INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Schema Design', 'Create ER diagram', 1, '2023-02-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Data Migration', 'Migrate production data', 2, '2023-03-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (2, 'API Auth', 'Implement OAuth2', 1, '2023-07-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (3, 'Copywriting', 'Draft email blast', 3, '2023-04-01');
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (4, 'Wireframes', 'Create Figma mockups', 2, '2023-05-01');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial design complete');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Looks good, proceeding');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Started script');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 1, 'Blocked by infra');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 2, 'Waiting for feedback');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Data Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Security Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Content Strategist');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 2, 'UX Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;

UPDATE projects SET budget_estimate = 50000 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 150000 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 25000 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 40000 WHERE project_id = 4;
UPDATE projects SET budget_estimate = 10000 WHERE project_id = 5;

UPDATE tasks SET severity_level = 'High' WHERE task_id = 1;
UPDATE tasks SET severity_level = 'Critical' WHERE task_id = 2;
UPDATE tasks SET severity_level = 'Medium' WHERE task_id = 3;
UPDATE tasks SET severity_level = 'Low' WHERE task_id = 4;
UPDATE tasks SET severity_level = 'High' WHERE task_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'FIN-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'SLS-05' WHERE department_id = 5;