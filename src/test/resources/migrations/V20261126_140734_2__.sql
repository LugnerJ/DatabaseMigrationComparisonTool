DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    internal_code VARCHAR(10),
    manager_id INTEGER,
    floor_number INTEGER
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE,
    middle_name VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority_level INTEGER,
    client_name VARCHAR(100),
    budget_estimate NUMERIC(15, 2)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    status VARCHAR(20),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    complexity_score INTEGER,
    tags VARCHAR(255),
    is_flagged BOOLEAN DEFAULT FALSE,
    review_status VARCHAR(20),
    audit_log TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    supervisor_id INTEGER,
    contract_type VARCHAR(50),
    is_primary_project BOOLEAN DEFAULT TRUE,
    department_reference INTEGER,
    cost_center VARCHAR(20)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE (task_description, status) ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 'ENG-01', 101, 2);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, 'HR-01', 103, 1);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 85000, '2020-01-15', 'Middle', TRUE, '555-0101');
INSERT INTO projects VALUES (1, 'Apollo', '2023-01-01', '2023-12-31', 'Active', 1, 'Client A', 100000.00);
INSERT INTO tasks VALUES (1, 1, 'Design Database Schema', 'In Progress', 1, 101, '2023-02-01 17:00:00', NULL, 5, 'Critical', FALSE, 'Pending', NULL);
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', CURRENT_TIMESTAMP, 40, 101, 'FT', TRUE, 1, 'CC-101');

SELECT count(*) FROM employees WHERE salary > 70000;
SELECT project_name, status FROM projects WHERE status = 'Active';
SELECT task_description FROM tasks WHERE priority = 1;
SELECT e.first_name, d.department_name FROM employees e JOIN departments d ON e.department_id = d.department_id;
SELECT p.project_name, e.last_name FROM project_assignments pa JOIN projects p ON pa.project_id = p.project_id JOIN employees e ON pa.employee_id = e.employee_id;
SELECT d.department_name, sum(e.salary) FROM departments d LEFT JOIN employees e ON d.department_id = e.department_id GROUP BY d.department_name;
SELECT task_id, task_description FROM tasks WHERE due_date > '2023-01-01';
SELECT count(*) FROM projects p JOIN tasks t ON p.project_id = t.project_id WHERE p.project_name = 'Apollo';
SELECT employee_id, count(*) FROM project_assignments GROUP BY employee_id HAVING count(*) > 0;
SELECT project_id, avg(complexity_score) FROM tasks GROUP BY project_id;