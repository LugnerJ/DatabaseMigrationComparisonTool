DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assigned VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (name, location, budget) VALUES ('Finance', 'Building D', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building E', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Developer');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, 'Marketing Lead');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 80000, 'HR Manager');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_title) VALUES (4, 'Edward', 'Norton', 'edward@company.com', 90000, 'Financial Analyst');

INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (2, 'Brand Refresh', '2023-02-01', 'Planned', 2);
INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (1, 'Mobile App', '2023-03-01', 'In Progress', 1);
INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (3, 'Recruitment Drive', '2023-04-01', 'Planned', 3);
INSERT INTO projects (department_id, project_name, start_date, status, priority_level) VALUES (4, 'Audit Q1', '2023-05-01', 'Completed', 2);

INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, completed) VALUES (1, 'Architecture Design', 'Design the cloud infrastructure', '2023-06-01', 40, TRUE);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, completed) VALUES (1, 'Implement Auth', 'Setup OIDC authentication', '2023-07-01', 80, FALSE);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, completed) VALUES (2, 'Design Logo', 'Create new company logo', '2023-08-01', 20, FALSE);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, completed) VALUES (3, 'API Integration', 'Integrate backend endpoints', '2023-09-01', 120, FALSE);
INSERT INTO project_tasks (project_id, task_name, description, deadline, estimated_hours, completed) VALUES (5, 'Prepare Reports', 'Compile financial statements', '2023-05-30', 60, TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine St' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch St' WHERE employee_id = 5;

UPDATE projects SET manager_id = 1, budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET manager_id = 3, budget_estimate = 20000.00 WHERE project_id = 2;
UPDATE projects SET manager_id = 1, budget_estimate = 75000.00 WHERE project_id = 3;
UPDATE projects SET manager_id = 4, budget_estimate = 10000.00 WHERE project_id = 4;
UPDATE projects SET manager_id = 5, budget_estimate = 5000.00 WHERE project_id = 5;

UPDATE project_tasks SET priority = 'High' WHERE task_id = 1;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 2;
UPDATE project_tasks SET priority = 'Medium' WHERE task_id = 3;
UPDATE project_tasks SET priority = 'High' WHERE task_id = 4;
UPDATE project_tasks SET priority = 'Low' WHERE task_id = 5;

GRANT manager_role TO analyst_user;
GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;

SELECT * FROM employees WHERE salary > 80000;
SELECT project_name, status FROM projects WHERE status = 'In Progress';
SELECT task_name, deadline FROM project_tasks WHERE completed = FALSE;
SELECT department_id, count(*) FROM employees GROUP BY department_id;
SELECT d.name, avg(e.salary) FROM employees e JOIN departments d ON e.department_id = d.department_id GROUP BY d.name;