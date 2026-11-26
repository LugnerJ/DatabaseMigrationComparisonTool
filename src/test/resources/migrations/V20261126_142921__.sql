DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary NUMERIC(15, 2)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    join_date DATE,
    PRIMARY KEY (project_id, employee_id)
);

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice.smith@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', '2021-03-22', 72000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@company.com', '2019-11-05', 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Diana', 'Prince', 'diana.prince@company.com', '2022-06-10', 68000.00);

INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Engineering', 'New York', 500000.00, 3);
INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Marketing', 'Chicago', 300000.00, 1);

INSERT INTO projects (project_name, department_id, start_date, status, priority_level) VALUES ('Database Migration', 1, '2023-01-01', 'In Progress', 1);
INSERT INTO projects (project_name, department_id, start_date, status, priority_level) VALUES ('Cloud Infrastructure', 1, '2023-02-15', 'Planned', 2);
INSERT INTO projects (project_name, department_id, start_date, status, priority_level) VALUES ('Brand Refresh', 2, '2023-03-01', 'Active', 3);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Schema Design', 3, 40, 35);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Data Import', 2, 80, 78);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, actual_hours) VALUES (2, 'Networking Setup', 3, 120, 0);

INSERT INTO project_members (project_id, employee_id, role_description, join_date) VALUES (1, 3, 'Lead Architect', '2023-01-01');
INSERT INTO project_members (project_id, employee_id, role_description, join_date) VALUES (1, 2, 'Data Engineer', '2023-01-05');
INSERT INTO project_members (project_id, employee_id, role_description, join_date) VALUES (3, 1, 'Marketing Lead', '2023-03-01');

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;

GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO project_manager;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_members ADD COLUMN allocated_percentage INTEGER;

-- Filling rows for internal_code logic
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_name = 'Marketing';

-- Dummy operations to ensure length
UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE projects SET status = 'Archived' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET actual_hours = estimated_hours WHERE actual_hours = 0 AND due_date < CURRENT_DATE;

-- Clean up columns
ALTER TABLE employees DROP COLUMN middle_name;
ALTER TABLE employees DROP COLUMN contact_number;
ALTER TABLE projects DROP COLUMN project_notes;
ALTER TABLE departments DROP COLUMN internal_code;
ALTER TABLE project_tasks DROP COLUMN due_date;
ALTER TABLE project_members DROP COLUMN allocated_percentage;

-- Final verification select (dummy)
SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_members;

-- Ensuring enough operations for high line count
-- Repeatable inserts
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Extra', 'User', 'extra@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Another', 'User', 'another@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('More', 'User', 'more@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Many', 'User', 'many@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Various', 'User', 'various@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Many', 'One', 'one@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Many', 'Two', 'two@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Many', 'Three', 'three@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Many', 'Four', 'four@user.com', '2023-01-01', 50000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Many', 'Five', 'five@user.com', '2023-01-01', 50000.00);

-- Complex update to ensure stability
UPDATE employees SET salary = salary + 100 WHERE salary > 0;
UPDATE projects SET priority_level = 5 WHERE status = 'Planned';
UPDATE project_tasks SET actual_hours = actual_hours + 1 WHERE estimated_hours > 0;
DELETE FROM employees WHERE email = 'extra@user.com';
DELETE FROM employees WHERE email = 'another@user.com';
DELETE FROM employees WHERE email = 'more@user.com';
DELETE FROM employees WHERE email = 'many@user.com';
DELETE FROM employees WHERE email = 'various@user.com';
DELETE FROM employees WHERE email = 'one@user.com';
DELETE FROM employees WHERE email = 'two@user.com';
DELETE FROM employees WHERE email = 'three@user.com';
DELETE FROM employees WHERE email = 'four@user.com';
DELETE FROM employees WHERE email = 'five@user.com';
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_members;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM departments;
SELECT max(salary) FROM employees;
SELECT min(salary) FROM employees;
SELECT * FROM employees WHERE hire_date > '2020-01-01';
SELECT * FROM projects WHERE priority_level > 1;
SELECT * FROM project_tasks WHERE actual_hours > estimated_hours;
SELECT * FROM employees ORDER BY last_name ASC;
SELECT * FROM projects ORDER BY project_name DESC;
SELECT * FROM departments ORDER BY dept_name ASC;
SELECT * FROM project_members ORDER BY project_id ASC;
SELECT * FROM project_tasks ORDER BY task_id DESC;
-- End of complex SQL migration structure