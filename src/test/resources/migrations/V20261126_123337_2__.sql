DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS report_user;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority VARCHAR(50),
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    assigned_date DATE,
    role_description TEXT
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    log_date DATE,
    hours_worked NUMERIC(5, 2),
    task_description TEXT
);

CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_assignments TO report_user;
GRANT SELECT ON work_logs TO report_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON work_logs TO dev_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Human Resources', 150000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'Marketing', 250000.00, 'Building C');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Support', 200000.00, 'Building E');

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 1, 'Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 92000, 1, 'Senior Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (3, 'Alice', 'Brown', 'alice.brown@example.com', '2019-11-05', 70000, 2, 'HR Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (4, 'Bob', 'Johnson', 'bob.johnson@example.com', '2022-07-10', 65000, 3, 'Marketing Lead');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES (5, 'Charlie', 'Davis', 'charlie.davis@example.com', '2023-01-20', 60000, 4, 'Sales Associate');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (1, 'System Migration', '2023-01-01', '2023-12-31', 'High', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (2, 'Cloud Transition', '2023-06-01', '2024-06-01', 'Medium', 'Pending');
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, status) VALUES (3, 'Internal Portal', '2023-02-01', '2023-08-01', 'Low', 'Completed');

INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role_description) VALUES (1, 1, 1, '2023-01-05', 'Backend Lead');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role_description) VALUES (2, 2, 1, '2023-01-05', 'Architecture');
INSERT INTO project_assignments (assignment_id, employee_id, project_id, assigned_date, role_description) VALUES (3, 2, 2, '2023-06-15', 'Lead Dev');

INSERT INTO work_logs (log_id, employee_id, log_date, hours_worked, task_description) VALUES (1, 1, '2023-01-06', 8.0, 'Database setup');
INSERT INTO work_logs (log_id, employee_id, log_date, hours_worked, task_description) VALUES (2, 1, '2023-01-07', 7.5, 'Schema design');
INSERT INTO work_logs (log_id, employee_id, log_date, hours_worked, task_description) VALUES (3, 2, '2023-01-06', 8.0, 'Architecture planning');
INSERT INTO work_logs (log_id, employee_id, log_date, hours_worked, task_description) VALUES (4, 3, '2023-02-10', 4.0, 'Employee onboarding');
INSERT INTO work_logs (log_id, employee_id, log_date, hours_worked, task_description) VALUES (5, 4, '2023-02-12', 6.0, 'Marketing strategy');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE work_logs ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;