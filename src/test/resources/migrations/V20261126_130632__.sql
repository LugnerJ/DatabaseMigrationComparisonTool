DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS reader_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE employee_details (
    detail_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    emergency_contact VARCHAR(100)
);

CREATE TABLE work_logs (
    log_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    log_date DATE,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_details TO admin_user;
GRANT ALL PRIVILEGES ON TABLE work_logs TO admin_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO admin_user;

GRANT SELECT ON TABLE departments TO reader_user;
GRANT SELECT ON TABLE employees TO reader_user;
GRANT SELECT ON TABLE projects TO reader_user;
GRANT SELECT ON TABLE work_logs TO reader_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Berlin', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Tokyo', 300000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Paris', 400000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@example.com', 1, 85000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 2, 75000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (103, 'Alice', 'Johnson', 'alice.j@example.com', 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (104, 'Bob', 'Brown', 'bob.b@example.com', 3, 60000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (105, 'Charlie', 'Davis', 'charlie.d@example.com', 4, 70000.00);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (1, 'Alpha', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (2, 'Beta', '2023-06-01', '2024-06-01', 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (3, 'Gamma', '2023-09-01', '2025-09-01', 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (4, 'Delta', '2024-01-01', '2024-12-31', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority) VALUES (5, 'Epsilon', '2024-03-01', '2025-03-01', 2);

INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code) VALUES (1, 101, '123 Maple St', 'New York', '10001');
INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code) VALUES (2, 102, '456 Oak Ave', 'London', 'SW1');
INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code) VALUES (3, 103, '789 Pine Rd', 'New York', '10002');
INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code) VALUES (4, 104, '321 Elm St', 'Berlin', '10115');
INSERT INTO employee_details (detail_id, emp_id, address_line1, city, zip_code) VALUES (5, 105, '654 Cedar Ln', 'Tokyo', '100-0001');

INSERT INTO work_logs (log_id, emp_id, project_id, hours_worked, log_date, description) VALUES (1, 101, 1, 8.0, '2023-10-01', 'Coding features');
INSERT INTO work_logs (log_id, emp_id, project_id, hours_worked, log_date, description) VALUES (2, 102, 2, 7.5, '2023-10-01', 'Market analysis');
INSERT INTO work_logs (log_id, emp_id, project_id, hours_worked, log_date, description) VALUES (3, 103, 1, 9.0, '2023-10-02', 'System design');
INSERT INTO work_logs (log_id, emp_id, project_id, hours_worked, log_date, description) VALUES (4, 104, 3, 4.0, '2023-10-02', 'Training');
INSERT INTO work_logs (log_id, emp_id, project_id, hours_worked, log_date, description) VALUES (5, 105, 4, 6.0, '2023-10-03', 'Sales call');

INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (1, 101, 1, 'Lead Developer');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (2, 102, 2, 'Analyst');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (3, 103, 1, 'Architect');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (4, 104, 3, 'Support');
INSERT INTO project_assignments (assignment_id, emp_id, project_id, role) VALUES (5, 105, 4, 'Consultant');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE work_logs ADD COLUMN is_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE employee_details ADD COLUMN country VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN task_code VARCHAR(10);