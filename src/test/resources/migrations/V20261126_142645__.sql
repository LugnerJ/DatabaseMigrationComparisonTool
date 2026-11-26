DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS auditor_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE project_details (
    project_id INTEGER PRIMARY KEY REFERENCES projects(id),
    description TEXT,
    priority_level INTEGER,
    client_name VARCHAR(255),
    notes TEXT
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    estimated_hours INTEGER,
    status VARCHAR(50),
    deadline DATE
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_details TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 75000);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Alpha Platform', 500000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Beta Security', 750000.00, '2023-06-01', 1);
INSERT INTO project_details (project_id, description, priority_level, client_name) VALUES (1, 'Cloud infrastructure migration', 1, 'Global Corp');
INSERT INTO project_details (project_id, description, priority_level, client_name) VALUES (2, 'Security audit and patch', 2, 'Tech Solutions');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'Lead');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status, deadline) VALUES (1, 'Requirement analysis', 40, 'Completed', '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status, deadline) VALUES (1, 'Architecture design', 80, 'In Progress', '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, status, deadline) VALUES (2, 'Vulnerability scan', 20, 'Pending', '2023-07-01');
ALTER TABLE employees ADD COLUMN hire_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
UPDATE employees SET hire_date = '2022-01-01', phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET hire_date = '2022-05-15', phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET hire_date = '2023-02-10', phone_number = '555-0103' WHERE id = 3;
UPDATE project_tasks SET priority_value = 1 WHERE task_name = 'Requirement analysis';
UPDATE project_tasks SET priority_value = 2 WHERE task_name = 'Architecture design';
UPDATE project_tasks SET priority_value = 3 WHERE task_name = 'Vulnerability scan';
UPDATE departments SET budget_cap = 2000000.00 WHERE name = 'Engineering';
UPDATE departments SET budget_cap = 500000.00 WHERE name = 'Human Resources';
UPDATE departments SET budget_cap = 1000000.00 WHERE name = 'Finance';
ALTER TABLE project_tasks RENAME TO tasks;
ALTER TABLE projects RENAME TO active_projects;
ALTER TABLE active_projects RENAME COLUMN title TO project_name;
ALTER TABLE employees RENAME COLUMN salary TO annual_salary;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE tasks RENAME COLUMN task_name TO description_label;
ALTER TABLE employees ALTER COLUMN annual_salary SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE tasks ALTER COLUMN estimated_hours SET NOT NULL;
ALTER TABLE active_projects ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN active SET DEFAULT TRUE;