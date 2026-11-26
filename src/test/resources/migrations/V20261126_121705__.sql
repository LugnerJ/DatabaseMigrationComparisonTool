DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_meta;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_meta (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value VARCHAR(500),
    last_updated TIMESTAMP
);

CREATE TABLE employee_projects (
    rel_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    rel_id INT REFERENCES employee_projects(rel_id),
    task_description TEXT,
    priority INT,
    assigned_due_date DATE
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON employee_projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;

INSERT INTO departments (dept_id, name, office_location, budget_limit) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, office_location, budget_limit) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO departments (dept_id, name, office_location, budget_limit) VALUES (3, 'Sales', 'Building C', 250000.00);
INSERT INTO departments (dept_id, name, office_location, budget_limit) VALUES (4, 'Marketing', 'Building A', 150000.00);
INSERT INTO departments (dept_id, name, office_location, budget_limit) VALUES (5, 'Legal', 'Building B', 80000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 90000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-22', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Bob', 'Brown', 'bbrown@corp.com', 2, '2019-06-10', 70000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Alice', 'White', 'awhite@corp.com', 3, '2022-11-05', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Charlie', 'Black', 'cblack@corp.com', 4, '2023-01-20', 65000);

INSERT INTO employee_projects (emp_id, project_name, start_date, end_date, status) VALUES (101, 'Migration A', '2023-01-01', '2023-12-31', 'Ongoing');
INSERT INTO employee_projects (emp_id, project_name, start_date, end_date, status) VALUES (102, 'Security Update', '2023-02-01', '2023-06-01', 'Completed');
INSERT INTO employee_projects (emp_id, project_name, start_date, end_date, status) VALUES (104, 'Q4 Sales', '2023-10-01', '2023-12-31', 'Ongoing');

INSERT INTO project_tasks (rel_id, task_description, priority, assigned_due_date) VALUES (1, 'Refactor code', 1, '2023-05-01');
INSERT INTO project_tasks (rel_id, task_description, priority, assigned_due_date) VALUES (1, 'Setup CI/CD', 2, '2023-06-01');
INSERT INTO project_tasks (rel_id, task_description, priority, assigned_due_date) VALUES (2, 'Patch Servers', 1, '2023-03-15');
INSERT INTO project_tasks (rel_id, task_description, priority, assigned_due_date) VALUES (3, 'Finalize Reports', 3, '2023-12-20');

INSERT INTO company_meta (meta_key, meta_value, last_updated) VALUES ('fiscal_year', '2024', CURRENT_TIMESTAMP);
INSERT INTO company_meta (meta_key, meta_value, last_updated) VALUES ('company_name', 'Tech Global', CURRENT_TIMESTAMP);
INSERT INTO company_meta (meta_key, meta_value, last_updated) VALUES ('region', 'North America', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN manager_id INT;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_urgent BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_projects ADD COLUMN budget_allocated INT;

UPDATE employees SET bonus_percentage = 10.5 WHERE emp_id = 101;
UPDATE employees SET bonus_percentage = 12.0 WHERE emp_id = 102;
UPDATE employees SET bonus_percentage = 5.0 WHERE emp_id = 103;
UPDATE employees SET bonus_percentage = 8.0 WHERE emp_id = 104;
UPDATE employees SET bonus_percentage = 4.0 WHERE emp_id = 105;

UPDATE employee_projects SET budget_allocated = 50000 WHERE rel_id = 1;
UPDATE employee_projects SET budget_allocated = 20000 WHERE rel_id = 2;
UPDATE employee_projects SET budget_allocated = 30000 WHERE rel_id = 3;

UPDATE project_tasks SET is_urgent = TRUE WHERE priority = 1;

COMMIT;