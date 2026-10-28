DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'London', 200000.00);
INSERT INTO employees (first_name, last_name, dept_id, email, salary, hire_date) VALUES ('John', 'Doe', 1, 'john@example.com', 90000, '2023-01-10');
INSERT INTO employees (first_name, last_name, dept_id, email, salary, hire_date) VALUES ('Jane', 'Smith', 1, 'jane@example.com', 95000, '2023-02-15');
INSERT INTO projects (title, start_date, end_date, priority, status) VALUES ('Database Migration', '2024-01-01', '2024-12-31', 1, 'In Progress');
INSERT INTO project_tasks (project_id, emp_id, task_description, deadline) VALUES (1, 1, 'Schema design', '2024-03-01');
INSERT INTO project_tasks (project_id, emp_id, task_description, deadline) VALUES (1, 2, 'Data mapping', '2024-04-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE projects SET manager_id = 1, complexity_score = 10 WHERE project_id = 1;
UPDATE departments SET manager_name = 'Alice Brown' WHERE dept_id = 1;
UPDATE departments SET manager_name = 'Charlie White' WHERE dept_id = 2;
UPDATE project_tasks SET priority_level = 1, estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2, estimated_hours = 60 WHERE task_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_name VARCHAR(50),
    performed_by VARCHAR(50),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key VARCHAR(100) PRIMARY KEY,
    setting_value VARCHAR(500),
    updated_by VARCHAR(100)
);

INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('maintenance_mode', 'false', 'admin');
INSERT INTO system_settings (setting_key, setting_value, updated_by) VALUES ('timeout', '3600', 'admin');

CREATE TABLE work_shifts (
    shift_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    shift_start TIMESTAMP,
    shift_end TIMESTAMP
);

CREATE TABLE payroll (
    payroll_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    payment_date DATE,
    gross_amount NUMERIC(15, 2),
    tax_deduction NUMERIC(15, 2)
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    contact_name VARCHAR(100),
    contact_email VARCHAR(255)
);

INSERT INTO work_shifts (emp_id, shift_start, shift_end) VALUES (1, '2024-05-01 09:00:00', '2024-05-01 17:00:00');
INSERT INTO payroll (emp_id, payment_date, gross_amount, tax_deduction) VALUES (1, '2024-05-30', 7500.00, 1500.00);
INSERT INTO client_contacts (project_id, contact_name, contact_email) VALUES (1, 'Acme Corp', 'contact@acme.com');

ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE work_shifts ADD COLUMN is_holiday BOOLEAN DEFAULT FALSE;
ALTER TABLE payroll ADD COLUMN net_amount NUMERIC(15, 2);
ALTER TABLE client_contacts ADD COLUMN phone_number VARCHAR(20);

UPDATE employees SET office_floor = 2 WHERE emp_id = 1;
UPDATE projects SET department_id = 1, budget_estimate = 100000.00 WHERE project_id = 1;
UPDATE departments SET head_count_limit = 50 WHERE dept_id = 1;
UPDATE project_tasks SET dependencies_list = 'None' WHERE task_id = 1;
UPDATE work_shifts SET is_holiday = FALSE WHERE shift_id = 1;
UPDATE payroll SET net_amount = 6000.00 WHERE payroll_id = 1;
UPDATE client_contacts SET phone_number = '555-9999' WHERE contact_id = 1;