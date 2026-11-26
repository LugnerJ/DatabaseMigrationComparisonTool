DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employee_details(employee_id),
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employee_details(employee_id),
    task_name VARCHAR(255),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'London', 250000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Berlin', 100000);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Tokyo', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Paris', 200000);

INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-10', 95000);
INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2019-05-22', 88000);
INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Robert', 'Brown', 'r.brown@corp.com', 1, '2021-03-15', 92000);
INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Emily', 'Davis', 'e.davis@corp.com', 3, '2022-07-01', 75000);
INSERT INTO employee_details (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Michael', 'Wilson', 'm.wilson@corp.com', 4, '2018-11-12', 105000);

INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Cloud Migration', 'Migrate data to cloud', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Global Branding', 'Rebrand for EU market', '2023-02-01', 2, 'Planning');
INSERT INTO projects (title, description, start_date, department_id, status) VALUES ('Audit 2023', 'Annual financial audit', '2023-03-01', 4, 'Pending');

INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, priority) VALUES (1, 1, 'Setup environment', '2023-02-10', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, priority) VALUES (1, 3, 'Migrate databases', '2023-03-05', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, priority) VALUES (2, 2, 'Logo design', '2023-04-10', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, priority) VALUES (3, 5, 'Financial report', '2023-05-15', 1);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employee_details TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;

UPDATE departments SET internal_code = 'ENG-01', manager_name = 'Alice Johnson' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01', manager_name = 'Bob Miller' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR-01', manager_name = 'Charlie Day' WHERE name = 'Human Resources';
UPDATE departments SET internal_code = 'FIN-01', manager_name = 'Dana White' WHERE name = 'Finance';
UPDATE projects SET progress_percentage = 50, priority_level = 'High' WHERE title = 'Cloud Migration';
UPDATE projects SET progress_percentage = 10, priority_level = 'Medium' WHERE title = 'Global Branding';
UPDATE project_tasks SET estimated_hours = 40, actual_hours = 10, notes = 'Initial setup' WHERE task_name = 'Setup environment';
UPDATE project_tasks SET estimated_hours = 80, actual_hours = 0, notes = 'Pending' WHERE task_name = 'Migrate databases';

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 2, 'Designer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (3, 5, 'Auditor');

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action VARCHAR(50),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);

INSERT INTO audit_log (table_name, action, user_name) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action, user_name) VALUES ('employee_details', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action, user_name) VALUES ('departments', 'UPDATE', 'manager_user');