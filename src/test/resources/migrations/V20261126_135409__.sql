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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building A', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Support', 'Building B', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-10', 75000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, '2022-06-01', 92000.00);

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Marketing Campaign', '2023-02-15', '2023-08-15', 3, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Sales Outreach', '2023-03-01', '2023-09-01', 4, 'Active');

INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Schema Design', 1, 1, '2023-03-01 17:00:00');
INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (1, 'Data Migration', 2, 2, '2023-05-01 17:00:00');
INSERT INTO tasks (project_id, title, priority, assigned_to, deadline) VALUES (2, 'Ad Creative', 3, 3, '2023-04-15 17:00:00');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Schema design is finalized.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting the migration scripts.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Migration is 50% complete.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 3, 'Waiting for marketing assets.');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Project Lead');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Database Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Campaign Manager');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 4, 'Sales Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_employee_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;

UPDATE employees SET middle_name = 'J', phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET middle_name = 'K', phone_number = '555-0102' WHERE employee_id = 2;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE projects SET description = 'System wide database upgrade', internal_code = 'PROJ-001' WHERE project_id = 1;
UPDATE projects SET description = 'Summer advertising push', internal_code = 'PROJ-002' WHERE project_id = 2;
UPDATE projects SET description = 'Expansion of sales pipeline', internal_code = 'PROJ-003' WHERE project_id = 3;
UPDATE task_comments SET is_flagged = FALSE, importance_level = 2 WHERE comment_id = 1;
UPDATE task_comments SET is_flagged = FALSE, importance_level = 3 WHERE comment_id = 2;
UPDATE project_assignments SET is_active = TRUE, hours_allocated = 160 WHERE assignment_id = 1;
UPDATE project_assignments SET is_active = TRUE, hours_allocated = 320 WHERE assignment_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    username VARCHAR(100)
);

INSERT INTO audit_log (table_name, action_type, username) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, username) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, username) VALUES ('tasks', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, username) VALUES ('departments', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, username) VALUES ('project_assignments', 'INSERT', 'admin');

CREATE TABLE office_supplies (
    supply_id SERIAL PRIMARY KEY,
    item_name VARCHAR(255),
    stock_count INTEGER,
    last_restock_date DATE
);

INSERT INTO office_supplies (item_name, stock_count, last_restock_date) VALUES ('Paper', 500, '2023-01-01');
INSERT INTO office_supplies (item_name, stock_count, last_restock_date) VALUES ('Pens', 1000, '2023-01-05');
INSERT INTO office_supplies (item_name, stock_count, last_restock_date) VALUES ('Staplers', 50, '2022-12-20');
INSERT INTO office_supplies (item_name, stock_count, last_restock_date) VALUES ('Ink Cartridges', 20, '2023-02-10');
INSERT INTO office_supplies (item_name, stock_count, last_restock_date) VALUES ('Envelopes', 2000, '2023-01-20');