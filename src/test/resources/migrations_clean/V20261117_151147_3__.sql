DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE (is_completed) ON project_tasks TO developer_role;

GRANT manager_role TO employee_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Alice', 'Brown', 'alice.b@corp.com', 2, 70000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Bob', 'White', 'bob.w@corp.com', 3, 65000, 'active');
INSERT INTO employees (first_name, last_name, email, department_id, salary, status) VALUES ('Charlie', 'Green', 'charlie.g@corp.com', 4, 75000, 'active');

INSERT INTO projects (title, description, start_date, department_id, priority) VALUES ('Cloud Migration', 'Migrate legacy infrastructure', '2023-01-01', 1, 1);
INSERT INTO projects (title, description, start_date, department_id, priority) VALUES ('Q1 Recruitment', 'Hire new staff', '2023-02-01', 2, 2);
INSERT INTO projects (title, description, start_date, department_id, priority) VALUES ('Annual Campaign', 'Marketing outreach', '2023-03-01', 3, 3);

INSERT INTO project_tasks (project_id, task_name, deadline, estimated_hours) VALUES (1, 'Define Architecture', '2023-02-01', 40);
INSERT INTO project_tasks (project_id, task_name, deadline, estimated_hours) VALUES (1, 'Migrate Database', '2023-03-01', 80);
INSERT INTO project_tasks (project_id, task_name, deadline, estimated_hours) VALUES (2, 'Review Resumes', '2023-02-15', 20);
INSERT INTO project_tasks (project_id, task_name, deadline, estimated_hours) VALUES (3, 'Create Graphics', '2023-03-15', 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;

UPDATE projects SET budget_estimate = 100000.00 WHERE id = 1;
UPDATE projects SET budget_estimate = 20000.00 WHERE id = 2;
UPDATE projects SET budget_estimate = 50000.00 WHERE id = 3;

UPDATE project_tasks SET priority_level = 1 WHERE id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE id = 2;
UPDATE project_tasks SET priority_level = 1 WHERE id = 3;
UPDATE project_tasks SET priority_level = 3 WHERE id = 4;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_proj_dept ON projects(department_id);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_emp_email ON employees(email);

SELECT count(*) FROM employees WHERE salary > 70000;
SELECT avg(salary) FROM employees;
SELECT name, budget FROM departments WHERE budget > 200000;
SELECT title, priority FROM projects ORDER BY priority ASC;
SELECT task_name, deadline FROM project_tasks WHERE is_completed = FALSE;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM employee_user;
GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;
GRANT USAGE ON SCHEMA public TO employee_user;