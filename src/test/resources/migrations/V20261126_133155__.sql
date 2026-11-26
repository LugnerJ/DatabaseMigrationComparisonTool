DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS auditor_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_employees (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    department_id INTEGER REFERENCES departments(department_id),
    role VARCHAR(50),
    start_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated INTEGER
);

GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON department_employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;

GRANT SELECT ON employees TO auditor_user;
GRANT SELECT ON departments TO auditor_user;
GRANT SELECT ON department_employees TO auditor_user;
GRANT SELECT ON projects TO auditor_user;
GRANT SELECT ON project_tasks TO auditor_user;
GRANT SELECT ON project_assignments TO auditor_user;

INSERT INTO departments (department_name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (department_name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (department_name, budget, location) VALUES ('Human Resources', 150000.00, 'Chicago');
INSERT INTO departments (department_name, budget, location) VALUES ('Sales', 300000.00, 'Austin');
INSERT INTO departments (department_name, budget, location) VALUES ('Operations', 400000.00, 'Seattle');

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2019-03-22', 92000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Michael', 'Brown', 'michael.brown@company.com', '2021-06-10', 78000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Emily', 'Davis', 'emily.davis@company.com', '2018-11-05', 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Chris', 'Wilson', 'chris.wilson@company.com', '2022-02-14', 72000.00);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('New Website', '2023-06-01', '2024-06-01', 'Planned');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Security Audit', '2023-09-01', '2023-11-01', 'Completed');

INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'Database Design', 1, 1);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (1, 'API Development', 2, 2);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (2, 'Frontend Mockups', 3, 3);
INSERT INTO project_tasks (project_id, task_name, priority, assigned_to) VALUES (3, 'Penetration Testing', 1, 4);

INSERT INTO department_employees (employee_id, department_id, role, start_date) VALUES (1, 1, 'Architect', '2020-01-15');
INSERT INTO department_employees (employee_id, department_id, role, start_date) VALUES (2, 1, 'Developer', '2019-03-22');
INSERT INTO department_employees (employee_id, department_id, role, start_date) VALUES (3, 2, 'Designer', '2021-06-10');
INSERT INTO department_employees (employee_id, department_id, role, start_date) VALUES (4, 3, 'Manager', '2018-11-05');
INSERT INTO department_employees (employee_id, department_id, role, start_date) VALUES (5, 4, 'Consultant', '2022-02-14');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE department_employees ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE department_employees ADD COLUMN clearance_level INTEGER DEFAULT 1;