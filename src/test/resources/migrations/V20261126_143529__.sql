DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_generator;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    registration_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50) UNIQUE,
    headquarters_address TEXT,
    contact_email VARCHAR(255)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON companies TO report_generator;
GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON employees TO report_generator;
GRANT SELECT ON tasks TO report_generator;
GRANT SELECT ON project_assignments TO report_generator;

INSERT INTO companies (name, tax_identifier, headquarters_address) VALUES ('Global Tech Solutions', 'TX-998877', '123 Silicon Valley, CA');
INSERT INTO departments (company_id, department_name, budget) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (company_id, department_name, budget) VALUES (1, 'Human Resources', 150000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'John', 'Doe', 'john.doe@tech.com', '2023-01-15', 85000, 'Senior Developer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@tech.com', '2023-02-20', 92000, 'Lead Architect');
INSERT INTO tasks (employee_id, title, description, priority, due_date) VALUES (1, 'Database Migration', 'Migrate production database to v2', 1, '2024-12-31 23:59:59');
INSERT INTO tasks (employee_id, title, description, priority, due_date) VALUES (2, 'Frontend Redesign', 'Update UI components to new design system', 2, '2024-11-30 17:00:00');
INSERT INTO project_assignments (task_id, employee_id, status) VALUES (1, 1, 'IN_PROGRESS');
INSERT INTO project_assignments (task_id, employee_id, status) VALUES (2, 2, 'NOT_STARTED');

ALTER TABLE companies ALTER COLUMN name SET DATA TYPE VARCHAR(300);
ALTER TABLE departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(150);
ALTER TABLE tasks ALTER COLUMN title SET DATA TYPE VARCHAR(500);
ALTER TABLE project_assignments ALTER COLUMN status SET DATA TYPE VARCHAR(100);

INSERT INTO companies (name, tax_identifier, headquarters_address) VALUES ('Secondary Corp', 'TX-112233', '456 Business Rd, NY');
INSERT INTO departments (company_id, department_name, budget) VALUES (2, 'Sales', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Alice', 'Wonder', 'alice@sales.com', '2023-05-10', 70000, 'Sales Manager');
INSERT INTO tasks (employee_id, title, description, priority, due_date) VALUES (3, 'Quarterly Report', 'Generate Q4 sales report', 3, '2024-12-15 09:00:00');
INSERT INTO project_assignments (task_id, employee_id, status) VALUES (3, 3, 'PENDING');

INSERT INTO tasks (employee_id, title, description, priority, due_date) VALUES (1, 'Clean up logs', 'Remove files older than 30 days', 4, '2024-10-01 00:00:00');
INSERT INTO tasks (employee_id, title, description, priority, due_date) VALUES (2, 'Review security', 'Perform audit on access permissions', 1, '2024-10-10 12:00:00');
INSERT INTO project_assignments (task_id, employee_id, status) VALUES (4, 1, 'COMPLETED');
INSERT INTO project_assignments (task_id, employee_id, status) VALUES (5, 2, 'IN_PROGRESS');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Bob', 'Builder', 'bob@hr.com', '2023-06-01', 60000, 'HR Coordinator');
INSERT INTO tasks (employee_id, title, description, priority, due_date) VALUES (4, 'Training Session', 'Conduct new hire onboarding', 2, '2024-11-01 10:00:00');
INSERT INTO project_assignments (task_id, employee_id, status) VALUES (6, 4, 'SCHEDULED');

ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE companies ADD COLUMN website VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;

UPDATE tasks SET created_by_user = 'admin';
UPDATE employees SET phone_number = '555-0101';
UPDATE companies SET website = 'www.globaltech.example.com' WHERE company_id = 1;
UPDATE companies SET website = 'www.secondary.example.com' WHERE company_id = 2;
UPDATE departments SET office_location = 'Building A' WHERE department_id = 1;
UPDATE departments SET office_location = 'Building B' WHERE department_id = 2;
UPDATE departments SET office_location = 'Building C' WHERE department_id = 3;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title, phone_number) VALUES (1, 'Charlie', 'Brown', 'charlie@tech.com', '2024-01-01', 88000, 'Cloud Engineer', '555-0102');
INSERT INTO tasks (employee_id, title, description, priority, due_date, created_by_user) VALUES (5, 'Cloud Migration', 'Move servers to AWS', 1, '2025-01-01 00:00:00', 'system');
INSERT INTO project_assignments (task_id, employee_id, status, notes) VALUES (7, 5, 'IN_PROGRESS', 'Initial setup started');

INSERT INTO tasks (employee_id, title, description, priority, due_date, created_by_user) VALUES (5, 'Monitor latency', 'Observe traffic for 24h', 3, '2024-10-05 12:00:00', 'system');
INSERT INTO project_assignments (task_id, employee_id, status, notes) VALUES (8, 5, 'SCHEDULED', 'Monitoring script pending deployment');

ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(12,2);
ALTER TABLE project_assignments ALTER COLUMN assignment_id SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE companies ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;