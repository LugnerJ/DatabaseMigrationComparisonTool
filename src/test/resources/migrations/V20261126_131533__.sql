DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Building D');

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Alice', 'Johnson', 'alice.j@company.com', '2019-07-10', 75000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Bob', 'Brown', 'bob.b@company.com', '2022-05-12', 60000);

INSERT INTO projects (name, start_date, status, priority, description) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 1, 'Move infrastructure to cloud');
INSERT INTO projects (name, start_date, status, priority, description) VALUES ('Website Redesign', '2023-02-15', 'Planned', 2, 'Update company frontend');
INSERT INTO projects (name, start_date, status, priority, description) VALUES ('App Development', '2023-03-01', 'In Progress', 1, 'Mobile application for clients');

INSERT INTO tasks (project_id, title, estimated_hours, completed) VALUES (1, 'Server Setup', 40, TRUE);
INSERT INTO tasks (project_id, title, estimated_hours, completed) VALUES (1, 'Database Migration', 80, FALSE);
INSERT INTO tasks (project_id, title, estimated_hours, completed) VALUES (2, 'Design Mockups', 20, TRUE);
INSERT INTO tasks (project_id, title, estimated_hours, completed) VALUES (3, 'API Documentation', 30, FALSE);

INSERT INTO project_assignments (emp_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (emp_id, project_id, role) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (emp_id, project_id, role) VALUES (3, 2, 'Designer');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

UPDATE departments SET internal_code = 'ENG01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT01' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'HR01' WHERE name = 'HR';
UPDATE departments SET internal_code = 'FIN01' WHERE name = 'Finance';
UPDATE departments SET internal_code = 'SAL01' WHERE name = 'Sales';

UPDATE projects SET budget_estimate = 100000 WHERE name = 'Cloud Migration';
UPDATE projects SET budget_estimate = 50000 WHERE name = 'Website Redesign';
UPDATE projects SET budget_estimate = 75000 WHERE name = 'App Development';

UPDATE tasks SET priority_level = 1 WHERE estimated_hours > 50;
UPDATE tasks SET priority_level = 2 WHERE estimated_hours <= 50;

UPDATE project_assignments SET hourly_rate = 150.00 WHERE role = 'Lead';
UPDATE project_assignments SET hourly_rate = 100.00 WHERE role = 'Developer';
UPDATE project_assignments SET hourly_rate = 120.00 WHERE role = 'Designer';

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM project_assignments;
SELECT name, budget FROM departments WHERE budget > 200000;
SELECT first_name, last_name, salary FROM employees WHERE salary > 70000;
SELECT title, estimated_hours FROM tasks WHERE completed = FALSE;
SELECT role, hourly_rate FROM project_assignments WHERE hourly_rate > 100;

COMMIT;