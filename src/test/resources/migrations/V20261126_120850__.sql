DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user_prod;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    job_title VARCHAR(100)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    completion_percentage INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_date DATE,
    notes TEXT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    record_id INTEGER,
    performed_by VARCHAR(100)
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER app_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments, employees, tasks, project_assignments TO manager_role;
GRANT SELECT ON departments, employees, tasks, project_assignments TO analyst_role;
GRANT manager_role TO app_user_prod;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 1000000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 2500000.00, 'Tokyo');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-01', 95000, 'Active', 'Lead Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, job_title) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, '2021-03-15', 85000, 'Active', 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-20', 60000, 'Active', 'HR Specialist');
INSERT INTO tasks (employee_id, title, description, priority, due_date, completion_percentage) VALUES (1, 'Database Migration', 'Migrate production database to new cluster', 1, '2023-12-01 10:00:00', 80);
INSERT INTO tasks (employee_id, title, description, priority, due_date, completion_percentage) VALUES (2, 'Frontend Update', 'Update dashboard UI elements', 2, '2023-11-20 17:00:00', 50);
INSERT INTO tasks (employee_id, title, description, priority, due_date, completion_percentage) VALUES (3, 'Policy Review', 'Review employee handbook for compliance', 3, '2023-11-25 09:00:00', 100);
INSERT INTO project_assignments (project_name, employee_id, assigned_date, notes) VALUES ('Apollo', 1, '2023-01-05', 'Lead Architect role');
INSERT INTO project_assignments (project_name, employee_id, assigned_date, notes) VALUES ('Apollo', 2, '2023-01-05', 'Frontend specialist');
INSERT INTO project_assignments (project_name, employee_id, assigned_date, notes) VALUES ('HR Cloud', 3, '2023-02-10', 'System transition lead');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 2, 'admin');
INSERT INTO audit_logs (event_type, table_name, record_id, performed_by) VALUES ('INSERT', 'employees', 3, 'admin');
UPDATE departments SET budget = budget + 100000 WHERE name = 'Engineering';
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Developer';
UPDATE tasks SET completion_percentage = 100 WHERE title = 'Database Migration';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
UPDATE employees SET phone_number = '555-0101' WHERE first_name = 'Alice';
UPDATE employees SET phone_number = '555-0102' WHERE first_name = 'Bob';
UPDATE employees SET phone_number = '555-0103' WHERE first_name = 'Charlie';
UPDATE departments SET contact_email = 'eng@company.com' WHERE name = 'Engineering';
UPDATE departments SET contact_email = 'hr@company.com' WHERE name = 'HR';
UPDATE departments SET contact_email = 'finance@company.com' WHERE name = 'Finance';
UPDATE tasks SET estimated_hours = 40 WHERE title = 'Database Migration';
UPDATE tasks SET estimated_hours = 20 WHERE title = 'Frontend Update';
UPDATE tasks SET estimated_hours = 15 WHERE title = 'Policy Review';
UPDATE project_assignments SET phase = 'Initiation' WHERE project_name = 'Apollo';
UPDATE project_assignments SET phase = 'Planning' WHERE project_name = 'HR Cloud';
ALTER TABLE employees RENAME COLUMN status TO employment_status;
ALTER TABLE departments RENAME COLUMN name TO department_name;
ALTER TABLE tasks RENAME COLUMN description TO task_details;
ALTER TABLE project_assignments RENAME COLUMN notes TO project_summary;
ALTER TABLE audit_logs RENAME COLUMN event_type TO log_action;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE audit_logs ALTER COLUMN event_timestamp SET DEFAULT CURRENT_TIMESTAMP;
UPDATE employees SET employment_status = 'Full-Time' WHERE employment_status = 'Active';
UPDATE departments SET department_name = UPPER(department_name);
UPDATE tasks SET severity_level = 'High' WHERE priority = 1;
UPDATE tasks SET severity_level = 'Medium' WHERE priority = 2;
UPDATE tasks SET severity_level = 'Low' WHERE priority = 3;
INSERT INTO audit_logs (log_action, table_name, record_id, performed_by) VALUES ('UPDATE', 'employees', 1, 'admin');
INSERT INTO audit_logs (log_action, table_name, record_id, performed_by) VALUES ('UPDATE', 'departments', 1, 'admin');
INSERT INTO audit_logs (log_action, table_name, record_id, performed_by) VALUES ('UPDATE', 'tasks', 1, 'admin');
DELETE FROM audit_logs WHERE log_id < 0;
COMMIT;