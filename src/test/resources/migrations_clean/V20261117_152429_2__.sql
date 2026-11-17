DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE REFERENCES employees(employee_id),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(18, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees, departments, projects, project_tasks, project_members, employee_details TO service_app;

INSERT INTO departments (department_name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC-01');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Human Resources', 150000.00, 'LON-02');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Sales', 300000.00, 'TOK-03');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Marketing', 250000.00, 'BER-04');
INSERT INTO departments (department_name, budget, location_code) VALUES ('Operations', 400000.00, 'SYD-05');

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Jones', 'bob.jones@corp.com', '2021-03-22', 72000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@corp.com', '2019-06-10', 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Diana', 'Prince', 'diana.prince@corp.com', '2022-09-01', 110000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Edward', 'Norton', 'edward.norton@corp.com', '2023-01-10', 68000.00);

INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Office Renovation', '2024-03-01', '2024-06-30', 2, 'Planning');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Sales Campaign', '2024-02-15', '2024-08-15', 3, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Brand Refresh', '2024-04-01', '2024-10-01', 4, 'Active');
INSERT INTO projects (project_name, start_date, end_date, department_id, status) VALUES ('Supply Chain Optimization', '2024-05-01', '2025-05-01', 5, 'Planning');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup AWS environment', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Data migration testing', 2, 3);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Procure furniture', 3, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (3, 'Define lead targets', 1, 4);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (4, 'Select design agency', 2, 5);

UPDATE employees SET salary = salary * 1.05 WHERE hire_date < '2022-01-01';
UPDATE departments SET budget = budget * 1.10 WHERE department_name = 'Engineering';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE projects SET priority_level = 1 WHERE department_id = 1;
UPDATE projects SET priority_level = 2 WHERE department_id = 3;
UPDATE employees SET is_active = FALSE WHERE email LIKE '%@oldcorp.com';
UPDATE employee_details SET city = 'San Francisco' WHERE city IS NULL;
UPDATE projects SET status = 'Critical' WHERE project_name = 'Cloud Migration';
UPDATE departments SET manager_id = 1 WHERE department_name = 'Engineering';
UPDATE departments SET manager_id = 4 WHERE department_name = 'Sales';

INSERT INTO employee_details (employee_id, address_line_1, city, postal_code) VALUES (1, '123 Tech Lane', 'San Francisco', '94105');
INSERT INTO employee_details (employee_id, address_line_1, city, postal_code) VALUES (2, '456 HR Blvd', 'London', 'EC1A');
INSERT INTO employee_details (employee_id, address_line_1, city, postal_code) VALUES (3, '789 Sales Way', 'Tokyo', '100-0001');
INSERT INTO employee_details (employee_id, address_line_1, city, postal_code) VALUES (4, '101 Marketing Rd', 'Berlin', '10115');
INSERT INTO employee_details (employee_id, address_line_1, city, postal_code) VALUES (5, '202 Ops St', 'Sydney', '2000');