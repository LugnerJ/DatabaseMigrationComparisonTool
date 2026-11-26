DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER
);

CREATE TABLE employee_details (
    detail_id SERIAL PRIMARY KEY,
    employee_id INTEGER UNIQUE NOT NULL REFERENCES employees(employee_id),
    address VARCHAR(200),
    phone_number VARCHAR(20),
    emergency_contact VARCHAR(100),
    birth_date DATE,
    ssn_last_four CHAR(4)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline DATE,
    status VARCHAR(20) DEFAULT 'pending',
    created_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    comments TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2500000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 1500000, 'Washington');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Alice', 'Johnson', 'alice.j@company.com', '2019-11-05', 78000, 2);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Bob', 'Brown', 'bob.b@company.com', '2022-07-10', 65000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie.d@company.com', '2023-02-01', 70000, 4);

INSERT INTO employee_details (employee_id, address, phone_number, birth_date) VALUES (1, '123 Pine St', '555-0101', '1990-05-12');
INSERT INTO employee_details (employee_id, address, phone_number, birth_date) VALUES (2, '456 Oak Ave', '555-0102', '1992-08-23');
INSERT INTO employee_details (employee_id, address, phone_number, birth_date) VALUES (3, '789 Maple Dr', '555-0103', '1988-12-01');

INSERT INTO project_tasks (title, description, priority, deadline, status, created_by) VALUES ('Database Migration', 'Migrate production DB', 1, '2024-12-31', 'in-progress', 1);
INSERT INTO project_tasks (title, description, priority, deadline, status, created_by) VALUES ('Audit Logs', 'Implement audit logging', 2, '2024-11-15', 'pending', 2);
INSERT INTO project_tasks (title, description, priority, deadline, status, created_by) VALUES ('UI Cleanup', 'Fix CSS issues', 3, '2024-10-20', 'completed', 1);

INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (1, 2, 40);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (2, 2, 20);
INSERT INTO project_assignments (task_id, employee_id, hours_allocated) VALUES (3, 3, 15);

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;

UPDATE employees SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE employees SET internal_code = 'HR01' WHERE department_id = 2;
UPDATE employees SET internal_code = 'MKT01' WHERE department_id = 3;
UPDATE employees SET internal_code = 'SAL01' WHERE department_id = 4;
UPDATE employees SET internal_code = 'LEG01' WHERE department_id = 5;

UPDATE departments SET department_head_id = 1 WHERE department_id = 1;
UPDATE departments SET department_head_id = 3 WHERE department_id = 2;
UPDATE departments SET department_head_id = 4 WHERE department_id = 3;
UPDATE departments SET department_head_id = 5 WHERE department_id = 4;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_created_by ON project_tasks(created_by);
CREATE INDEX idx_assignment_task ON project_assignments(task_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);

COMMENT ON TABLE employees IS 'Contains core employee record information.';
COMMENT ON TABLE departments IS 'Organizational structure mapping.';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD.';
COMMENT ON COLUMN project_tasks.status IS 'Current lifecycle state of the task.';

SELECT count(*) FROM employees;
SELECT count(*) FROM departments;
SELECT * FROM employees WHERE salary > 80000;
SELECT * FROM project_tasks WHERE priority = 1;
SELECT e.first_name, e.last_name, d.name FROM employees e JOIN departments d ON e.department_id = d.department_id;

ALTER TABLE employees ADD COLUMN seniority_level VARCHAR(20);
UPDATE employees SET seniority_level = 'Senior' WHERE salary > 90000;
UPDATE employees SET seniority_level = 'Mid' WHERE salary BETWEEN 70000 AND 90000;
UPDATE employees SET seniority_level = 'Junior' WHERE salary < 70000;

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
UPDATE project_tasks SET complexity_score = 5 WHERE priority = 1;
UPDATE project_tasks SET complexity_score = 3 WHERE priority = 2;
UPDATE project_tasks SET complexity_score = 1 WHERE priority = 3;

ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE employee_details ALTER COLUMN address SET DATA TYPE VARCHAR(255);

VACUUM ANALYZE employees;
VACUUM ANALYZE project_tasks;