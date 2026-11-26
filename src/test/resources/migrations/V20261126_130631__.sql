DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE employee_tasks (
    task_id SERIAL PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    title VARCHAR(150),
    description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT ON departments TO employee_user;
GRANT SELECT, UPDATE ON employee_tasks TO employee_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building A', 100000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Finance', 'Building C', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Building D', 400000.00);

INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Migration A', '2024-01-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Cloud Deployment', '2024-02-01', 'Pending', 2);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Security Audit', '2024-03-01', 'Active', 1);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Data Cleanup', '2024-04-01', 'On Hold', 3);
INSERT INTO projects (project_name, start_date, status, priority) VALUES ('Team Restructuring', '2024-05-01', 'Active', 2);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, '2020-01-01', 75000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, '2021-06-01', 82000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Brown', 'bob.brown@company.com', 2, '2022-03-15', 60000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Davis', 'alice.davis@company.com', 3, '2020-11-20', 65000.00);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Wilson', 'charlie.wilson@company.com', 4, '2023-01-10', 90000.00);

INSERT INTO employee_tasks (emp_id, title, description, is_completed, due_date) VALUES (1, 'Task 1', 'Complete initial setup', TRUE, '2024-01-15');
INSERT INTO employee_tasks (emp_id, title, description, is_completed, due_date) VALUES (2, 'Task 2', 'Review cloud docs', FALSE, '2024-02-15');
INSERT INTO employee_tasks (emp_id, title, description, is_completed, due_date) VALUES (3, 'Task 3', 'Create marketing plan', FALSE, '2024-03-15');
INSERT INTO employee_tasks (emp_id, title, description, is_completed, due_date) VALUES (4, 'Task 4', 'Process HR forms', FALSE, '2024-04-15');
INSERT INTO employee_tasks (emp_id, title, description, is_completed, due_date) VALUES (5, 'Task 5', 'Analyze financial report', FALSE, '2024-05-15');

INSERT INTO project_assignments (project_id, emp_id, role_description, assigned_date) VALUES (1, 1, 'Lead Developer', '2024-01-02');
INSERT INTO project_assignments (project_id, emp_id, role_description, assigned_date) VALUES (1, 2, 'Backend Dev', '2024-01-02');
INSERT INTO project_assignments (project_id, emp_id, role_description, assigned_date) VALUES (2, 2, 'Cloud Architect', '2024-02-02');
INSERT INTO project_assignments (project_id, emp_id, role_description, assigned_date) VALUES (3, 1, 'Security Specialist', '2024-03-02');
INSERT INTO project_assignments (project_id, emp_id, role_description, assigned_date) VALUES (5, 5, 'Financial Controller', '2024-05-02');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employee_tasks ADD COLUMN priority_level INT DEFAULT 1;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE emp_id = 5;

UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE projects SET manager_id = 2 WHERE project_id = 2;
UPDATE projects SET manager_id = 1 WHERE project_id = 3;
UPDATE projects SET manager_id = 4 WHERE project_id = 4;
UPDATE projects SET manager_id = 5 WHERE project_id = 5;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'FIN-01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'OPS-01' WHERE dept_id = 5;

UPDATE employee_tasks SET priority_level = 3 WHERE task_id = 1;
UPDATE employee_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE employee_tasks SET priority_level = 1 WHERE task_id = 3;
UPDATE employee_tasks SET priority_level = 2 WHERE task_id = 4;
UPDATE employee_tasks SET priority_level = 1 WHERE task_id = 5;

COMMIT;