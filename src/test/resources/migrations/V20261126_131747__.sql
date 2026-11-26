DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    total_budget NUMERIC(15, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority_level INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_description VARCHAR(255)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;
GRANT SELECT, INSERT ON project_assignments TO employee_user;

INSERT INTO departments (dept_name, office_location, budget_limit) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_name, office_location, budget_limit) VALUES ('Marketing', 'Building B', 2000000.00);
INSERT INTO departments (dept_name, office_location, budget_limit) VALUES ('HR', 'Building C', 1000000.00);

INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 78000.00);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 65000.00);

INSERT INTO projects (proj_name, start_date, end_date, total_budget, dept_id) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 500000.00, 1);
INSERT INTO projects (proj_name, start_date, end_date, total_budget, dept_id) VALUES ('Beta Campaign', '2023-06-01', '2023-09-01', 100000.00, 2);

INSERT INTO project_tasks (proj_id, task_description, priority_level, deadline) VALUES (1, 'Design Database Schema', 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks (proj_id, task_description, priority_level, deadline) VALUES (1, 'Implement API', 2, '2023-04-01 17:00:00');
INSERT INTO project_tasks (proj_id, task_description, priority_level, deadline) VALUES (2, 'Social Media Blast', 3, '2023-07-01 12:00:00');

INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (2, 2, 'Backend Dev');
INSERT INTO project_assignments (emp_id, task_id, role_description) VALUES (3, 3, 'Marketing Coordinator');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);

INSERT INTO departments (dept_name, office_location, budget_limit, description) VALUES ('R&D', 'Building D', 8000000.00, 'Innovation wing');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, phone_number) VALUES (4, 'David', 'Wilson', 'david@company.com', '2022-05-10', 95000.00, '555-0101');

UPDATE employees SET bio = 'Senior developer with 10 years experience.' WHERE emp_id = 1;
UPDATE projects SET status = 'In Progress' WHERE proj_id = 1;
UPDATE projects SET status = 'Planning' WHERE proj_id = 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    action_type VARCHAR(20),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_performed VARCHAR(50)
);

INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('employees', 'INSERT', 'admin');
INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('projects', 'UPDATE', 'manager_user');

CREATE TABLE work_shifts (
    shift_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    start_time TIMESTAMP,
    end_time TIMESTAMP
);

INSERT INTO work_shifts (emp_id, start_time, end_time) VALUES (1, '2023-08-01 09:00:00', '2023-08-01 17:00:00');
INSERT INTO work_shifts (emp_id, start_time, end_time) VALUES (2, '2023-08-01 08:00:00', '2023-08-01 16:00:00');

ALTER TABLE work_shifts ADD COLUMN location_code VARCHAR(10);
ALTER TABLE work_shifts ADD COLUMN overtime_hours NUMERIC(4, 2);

INSERT INTO audit_log (table_name, action_type, user_performed) VALUES ('work_shifts', 'INSERT', 'system');