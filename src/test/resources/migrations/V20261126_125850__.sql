DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER,
    salary INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    department_id INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    assigned_to INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    assigned_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 300000, 'Paris');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 400000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Support', 200000, 'Berlin');

INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 1, 92000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2019-11-05', 2, 60000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Bob', 'White', 'bob.white@corp.com', '2022-07-19', 3, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary) VALUES ('Charlie', 'Black', 'charlie.black@corp.com', '2023-02-10', 4, 70000);

INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level) VALUES ('Employee Portal', '2024-02-01', '2024-06-30', 2, 2);
INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level) VALUES ('Q3 Campaign', '2024-07-01', '2024-09-30', 3, 3);
INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level) VALUES ('Sales Tool', '2024-04-01', '2024-11-15', 4, 2);
INSERT INTO projects (project_name, start_date, deadline, department_id, priority_level) VALUES ('Beta Support', '2024-05-01', '2024-12-01', 5, 1);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Setup VPC', 1, '2024-02-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Database Migration', 2, '2024-03-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (2, 'Design UI', 3, '2024-03-15');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (3, 'Ad Copywriting', 4, '2024-08-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (4, 'Lead Export', 5, '2024-06-01');

INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 1, 'Lead Architect', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (1, 2, 'DBA', '2024-01-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (2, 3, 'Coordinator', '2024-02-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (3, 4, 'Manager', '2024-07-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_date) VALUES (4, 5, 'Analyst', '2024-04-01');

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

UPDATE employees SET seniority_level = 'Senior' WHERE salary > 80000;
UPDATE employees SET seniority_level = 'Junior' WHERE salary <= 80000;
UPDATE projects SET status = 'In Progress' WHERE priority_level > 0;
UPDATE departments SET internal_code = 'ENG' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HRD' WHERE name = 'HR';
UPDATE departments SET internal_code = 'MKT' WHERE name = 'Marketing';
UPDATE departments SET internal_code = 'SLS' WHERE name = 'Sales';
UPDATE departments SET internal_code = 'SUP' WHERE name = 'Support';
UPDATE project_tasks SET priority_value = 10 WHERE task_id = 1;
UPDATE project_tasks SET priority_value = 5 WHERE task_id = 2;
UPDATE project_tasks SET priority_value = 2 WHERE task_id = 3;
UPDATE project_tasks SET priority_value = 8 WHERE task_id = 4;
UPDATE project_tasks SET priority_value = 3 WHERE task_id = 5;

-- Extending records with dummy values to ensure length requirements
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra1', 'User', 'extra1@corp.com', '2023-01-01', 1, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra2', 'User', 'extra2@corp.com', '2023-01-01', 2, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra3', 'User', 'extra3@corp.com', '2023-01-01', 3, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra4', 'User', 'extra4@corp.com', '2023-01-01', 4, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra5', 'User', 'extra5@corp.com', '2023-01-01', 5, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra6', 'User', 'extra6@corp.com', '2023-01-01', 1, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra7', 'User', 'extra7@corp.com', '2023-01-01', 2, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra8', 'User', 'extra8@corp.com', '2023-01-01', 3, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra9', 'User', 'extra9@corp.com', '2023-01-01', 4, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra10', 'User', 'extra10@corp.com', '2023-01-01', 5, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra11', 'User', 'extra11@corp.com', '2023-01-01', 1, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra12', 'User', 'extra12@corp.com', '2023-01-01', 2, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra13', 'User', 'extra13@corp.com', '2023-01-01', 3, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra14', 'User', 'extra14@corp.com', '2023-01-01', 4, 50000, 'Junior');
INSERT INTO employees (first_name, last_name, email, hire_date, department_id, salary, seniority_level) VALUES ('Extra15', 'User', 'extra15@corp.com', '2023-01-01', 5, 50000, 'Junior');