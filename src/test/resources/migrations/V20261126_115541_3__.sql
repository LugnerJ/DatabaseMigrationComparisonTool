DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_assigned VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 250000, 'London');
INSERT INTO departments (dept_name, budget, location) VALUES ('Human Resources', 150000, 'Paris');
INSERT INTO departments (dept_name, budget, location) VALUES ('Sales', 300000, 'Berlin');
INSERT INTO departments (dept_name, budget, location) VALUES ('Research', 400000, 'Tokyo');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000, '2020-01-15', 'Senior Dev');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@company.com', 92000, '2019-05-20', 'Team Lead');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (2, 'Alice', 'Johnson', 'alice.j@company.com', 70000, '2021-03-10', 'Marketing Manager');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (3, 'Bob', 'Brown', 'bob.b@company.com', 60000, '2022-08-01', 'HR Coordinator');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (4, 'Charlie', 'Davis', 'charlie.d@company.com', 75000, '2021-11-12', 'Sales Executive');

INSERT INTO projects (proj_name, start_date, end_date, status, priority_level, manager_id) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'In Progress', 1, 2);
INSERT INTO projects (proj_name, start_date, end_date, status, priority_level, manager_id) VALUES ('Beta', '2023-06-01', '2024-06-01', 'Planning', 2, 3);
INSERT INTO projects (proj_name, start_date, end_date, status, priority_level, manager_id) VALUES ('Gamma', '2023-03-01', '2023-09-01', 'Completed', 3, 5);

INSERT INTO tasks (proj_id, task_description, estimated_hours, actual_hours, deadline) VALUES (1, 'Database Schema Design', 40, 35, '2023-03-01 17:00:00');
INSERT INTO tasks (proj_id, task_description, estimated_hours, actual_hours, deadline) VALUES (1, 'API Development', 80, 75, '2023-06-01 17:00:00');
INSERT INTO tasks (proj_id, task_description, estimated_hours, actual_hours, deadline) VALUES (2, 'Market Research', 60, 0, '2023-12-01 17:00:00');
INSERT INTO tasks (proj_id, task_description, estimated_hours, actual_hours, deadline) VALUES (3, 'Initial Audit', 20, 20, '2023-05-01 17:00:00');

INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (1, 1, 'Developer', 120);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (2, 1, 'Manager', 50);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (3, 2, 'Coordinator', 100);
INSERT INTO project_assignments (emp_id, proj_id, role_assigned, hours_allocated) VALUES (5, 3, 'Lead', 30);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE projects SET description = 'Main alpha project' WHERE proj_id = 1;
UPDATE projects SET description = 'Secondary beta project' WHERE proj_id = 2;
UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 3;
UPDATE tasks SET severity_score = 5 WHERE task_id = 1;
UPDATE tasks SET severity_score = 3 WHERE task_id = 2;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(100)
);

INSERT INTO audit_logs (table_name, action_type, user_performed) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, user_performed) VALUES ('projects', 'INSERT', 'admin');
INSERT INTO audit_logs (table_name, action_type, user_performed) VALUES ('tasks', 'INSERT', 'admin');

ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date_assignment DATE;

UPDATE departments SET manager_email = 'head.eng@company.com' WHERE dept_id = 1;
UPDATE projects SET category = 'Software' WHERE proj_id = 1;
UPDATE employees SET office_building = 'Building A' WHERE emp_id = 1;
UPDATE tasks SET complexity_level = 'High' WHERE task_id = 1;
UPDATE project_assignments SET start_date_assignment = '2023-01-01' WHERE assignment_id = 1;

COMMIT;