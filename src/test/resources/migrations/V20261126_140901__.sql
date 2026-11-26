DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    priority INTEGER,
    start_date DATE,
    due_date DATE
);

CREATE TABLE task_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES employee_tasks(task_id),
    change_details TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    allocation_percentage INTEGER,
    role_description VARCHAR(500)
);

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2023-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2023-02-20');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, '2022-11-05');

INSERT INTO employee_tasks (employee_id, title, description, status, priority, start_date, due_date) VALUES (1, 'Setup DB', 'Initialize migration', 'Completed', 1, '2023-01-16', '2023-01-20');
INSERT INTO employee_tasks (employee_id, title, description, status, priority, start_date, due_date) VALUES (1, 'Refactor code', 'Clean up legacy logic', 'In Progress', 2, '2023-03-01', '2023-03-30');
INSERT INTO employee_tasks (employee_id, title, description, status, priority, start_date, due_date) VALUES (2, 'API Testing', 'Ensure endpoints work', 'Pending', 3, '2023-04-01', '2023-04-15');

INSERT INTO task_logs (task_id, change_details, changed_by) VALUES (1, 'Status changed to Completed', 'System');
INSERT INTO task_logs (task_id, change_details, changed_by) VALUES (2, 'Created record', 'Admin');

INSERT INTO project_assignments (employee_id, project_name, allocation_percentage, role_description) VALUES (1, 'Cloud Migration', 80, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_name, allocation_percentage, role_description) VALUES (2, 'Mobile App', 50, 'Backend Developer');
INSERT INTO project_assignments (employee_id, project_name, allocation_percentage, role_description) VALUES (3, 'Compliance', 100, 'Compliance Officer');

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON task_logs TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employee_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN project_lead_email VARCHAR(255);

UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'HR-001' WHERE name = 'HR';
UPDATE departments SET internal_code = 'SAL-001' WHERE name = 'Sales';

UPDATE employees SET office_phone = '555-0101' WHERE first_name = 'John';
UPDATE employees SET office_phone = '555-0102' WHERE first_name = 'Jane';
UPDATE employees SET office_phone = '555-0103' WHERE first_name = 'Alice';

UPDATE employee_tasks SET estimated_hours = 40 WHERE title = 'Setup DB';
UPDATE employee_tasks SET estimated_hours = 120 WHERE title = 'Refactor code';
UPDATE employee_tasks SET estimated_hours = 80 WHERE title = 'API Testing';

UPDATE task_logs SET severity_level = 'LOW' WHERE log_id = 1;
UPDATE task_logs SET severity_level = 'MEDIUM' WHERE log_id = 2;

UPDATE project_assignments SET project_lead_email = 'lead@corp.com' WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET project_lead_email = 'mobile@corp.com' WHERE project_name = 'Mobile App';
UPDATE project_assignments SET project_lead_email = 'comp@corp.com' WHERE project_name = 'Compliance';

INSERT INTO task_logs (task_id, change_details, changed_by, severity_level) VALUES (3, 'Priority adjusted', 'Manager', 'HIGH');
INSERT INTO task_logs (task_id, change_details, changed_by, severity_level) VALUES (2, 'Timeline extended', 'Admin', 'MEDIUM');
INSERT INTO task_logs (task_id, change_details, changed_by, severity_level) VALUES (1, 'Finalized documentation', 'John', 'LOW');

DELETE FROM task_logs WHERE changed_at < '2023-01-01';
UPDATE employees SET is_active = FALSE WHERE hire_date < '2022-01-01';
UPDATE departments SET budget = budget * 1.05 WHERE name = 'Engineering';

ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE task_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;

UPDATE departments SET department_head_id = 1 WHERE name = 'Engineering';
UPDATE departments SET department_head_id = 3 WHERE name = 'HR';

UPDATE employees SET clearance_level = 5 WHERE employee_id = 1;
UPDATE employees SET clearance_level = 3 WHERE employee_id = 2;
UPDATE employees SET clearance_level = 1 WHERE employee_id = 3;

UPDATE project_assignments SET start_date = '2023-01-01' WHERE project_name = 'Cloud Migration';
UPDATE project_assignments SET start_date = '2023-02-01' WHERE project_name = 'Mobile App';
UPDATE project_assignments SET start_date = '2023-03-01' WHERE project_name = 'Compliance';

SELECT * FROM employees WHERE is_active = TRUE;
SELECT * FROM departments WHERE budget > 200000;
SELECT * FROM employee_tasks WHERE priority < 3;

COMMIT;