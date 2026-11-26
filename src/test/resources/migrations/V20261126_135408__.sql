DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(500),
    details TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    commented_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_history (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    changed_by INTEGER REFERENCES employees(id),
    field_name VARCHAR(100),
    old_value TEXT,
    new_value TEXT,
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_history TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON task_history TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 2500000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 1500000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 3000000.00, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000, 'Active');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, status) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000, 'Active');

INSERT INTO projects (name, start_date, end_date, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Move all services to cloud');
INSERT INTO projects (name, start_date, end_date, priority, description) VALUES ('Website Redesign', '2023-06-01', '2023-09-30', 2, 'Update company portal look and feel');

INSERT INTO tasks (project_id, assigned_to, title, details, deadline, is_completed) VALUES (1, 1, 'Setup VPC', 'Configure network infrastructure', '2023-02-01 17:00:00', TRUE);
INSERT INTO tasks (project_id, assigned_to, title, details, deadline, is_completed) VALUES (1, 2, 'Database Migration', 'Migrate production database', '2023-03-01 17:00:00', FALSE);
INSERT INTO tasks (project_id, assigned_to, title, details, deadline, is_completed) VALUES (2, 1, 'Design Mockups', 'Create Figma mockups for front end', '2023-07-01 17:00:00', FALSE);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'VPC setup is complete.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Still working on data schema mapping.');

INSERT INTO task_history (task_id, changed_by, field_name, old_value, new_value) VALUES (1, 1, 'is_completed', 'FALSE', 'TRUE');

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Database Admin');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 1, 'Designer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_history ADD COLUMN comment TEXT;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE departments SET internal_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'SLS' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'MKT' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'FIN' WHERE name = 'Finance';

UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Bob';
UPDATE employees SET phone_number = '555-0103' WHERE first_name = 'Charlie';

UPDATE projects SET manager_id = 1 WHERE name = 'Cloud Migration';
UPDATE projects SET manager_id = 1 WHERE name = 'Website Redesign';

UPDATE tasks SET estimated_hours = 40 WHERE id = 1;
UPDATE tasks SET estimated_hours = 120 WHERE id = 2;
UPDATE tasks SET estimated_hours = 80 WHERE id = 3;

UPDATE task_comments SET is_flagged = FALSE WHERE id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE id = 2;

UPDATE task_history SET comment = 'Completed task ahead of schedule' WHERE id = 1;

UPDATE project_assignments SET is_active = TRUE WHERE id = 1;
UPDATE project_assignments SET is_active = TRUE WHERE id = 2;
UPDATE project_assignments SET is_active = TRUE WHERE id = 3;