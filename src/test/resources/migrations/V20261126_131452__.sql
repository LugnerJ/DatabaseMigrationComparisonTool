DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_departments (
    id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id),
    assigned_date DATE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(500),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (1, 'Engineering', 'US-NY', 5000000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (2, 'HR', 'US-CA', 1200000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (3, 'Marketing', 'US-TX', 2500000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (4, 'Sales', 'US-WA', 3000000.00);
INSERT INTO departments (department_id, department_name, location_code, budget) VALUES (5, 'Operations', 'US-FL', 4000000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@example.com', 85000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Bob', 'Jones', 'bob@example.com', 92000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Charlie', 'Brown', 'charlie@example.com', 75000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'David', 'Davis', 'david@example.com', 68000);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Eve', 'Evans', 'eve@example.com', 95000);

INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (101, 'Migration V1', '2023-01-01', 1);
INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (102, 'Cloud Transition', '2023-02-15', 2);
INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (103, 'Security Audit', '2023-03-10', 1);
INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (104, 'Data Warehouse', '2023-04-05', 3);
INSERT INTO projects (project_id, project_name, start_date, priority_level) VALUES (105, 'Mobile App', '2023-05-20', 2);

INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours) VALUES (1, 101, 'Cleanup', '2023-12-01 09:00:00', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours) VALUES (2, 101, 'Refactor', '2023-12-15 17:00:00', 80);
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours) VALUES (3, 102, 'Setup AWS', '2024-01-10 10:00:00', 120);
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours) VALUES (4, 103, 'PenTest', '2024-02-01 09:00:00', 60);
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, estimated_hours) VALUES (5, 104, 'ETL Design', '2024-03-01 08:00:00', 200);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INT REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE departments ADD COLUMN manager_id INT;

INSERT INTO employee_departments (id, employee_id, department_id, assigned_date) VALUES (1, 1, 1, '2023-01-01');
INSERT INTO employee_departments (id, employee_id, department_id, assigned_date) VALUES (2, 2, 1, '2023-01-01');
INSERT INTO employee_departments (id, employee_id, department_id, assigned_date) VALUES (3, 3, 2, '2023-02-01');
INSERT INTO employee_departments (id, employee_id, department_id, assigned_date) VALUES (4, 4, 3, '2023-03-01');
INSERT INTO employee_departments (id, employee_id, department_id, assigned_date) VALUES (5, 5, 4, '2023-04-01');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 101, 1, 'Lead Dev');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 101, 2, 'Developer');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (3, 102, 3, 'Analyst');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (4, 103, 4, 'Auditor');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (5, 105, 5, 'Manager');