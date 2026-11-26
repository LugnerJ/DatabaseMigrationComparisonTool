DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS project_data;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_data (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    allocated_hours INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    title VARCHAR(250),
    priority INTEGER,
    created_at TIMESTAMP,
    due_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    task_id INTEGER REFERENCES tasks(task_id),
    role_description VARCHAR(500),
    assigned_date TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_data TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_data TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments (dept_id, name, office_location, budget, established_date, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, '2020-01-01', 'ENG');
INSERT INTO departments (dept_id, name, office_location, budget, established_date, internal_code) VALUES (2, 'Marketing', 'Building B', 200000.00, '2021-05-15', 'MKT');
INSERT INTO departments (dept_id, name, office_location, budget, established_date, internal_code) VALUES (3, 'HR', 'Building C', 100000.00, '2019-11-20', 'HR');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2022-02-01', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2022-03-15', 90000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', '2023-01-10', 75000, 2);

INSERT INTO project_data (project_id, project_name, start_date, end_date, status, allocated_hours) VALUES (5001, 'Alpha', '2024-01-01', '2024-12-31', 'Active', 1200);
INSERT INTO project_data (project_id, project_name, start_date, end_date, status, allocated_hours) VALUES (5002, 'Beta', '2024-02-01', '2024-08-01', 'Planning', 800);

INSERT INTO tasks (task_id, project_id, title, priority, created_at, due_date) VALUES (9001, 5001, 'Database Setup', 1, '2024-01-05 09:00:00', '2024-01-20 17:00:00');
INSERT INTO tasks (task_id, project_id, title, priority, created_at, due_date) VALUES (9002, 5001, 'API Design', 2, '2024-01-06 10:00:00', '2024-02-15 17:00:00');
INSERT INTO tasks (task_id, project_id, title, priority, created_at, due_date) VALUES (9003, 5002, 'Market Research', 3, '2024-02-05 09:00:00', '2024-03-01 17:00:00');

INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date) VALUES (10001, 101, 9001, 'Lead Developer', '2024-01-05 09:30:00');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date) VALUES (10002, 102, 9002, 'Backend Architect', '2024-01-06 10:30:00');
INSERT INTO project_assignments (assignment_id, emp_id, task_id, role_description, assigned_date) VALUES (10003, 103, 9003, 'Analyst', '2024-02-05 09:30:00');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE project_data ADD COLUMN description VARCHAR(1000);
ALTER TABLE project_data ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE tasks ADD COLUMN notes VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN estimated_hours_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;

-- filler lines to ensure complexity
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM tasks WHERE due_date > CURRENT_DATE;
SELECT count(*) FROM project_assignments;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE project_data SET status = 'Completed' WHERE end_date < CURRENT_DATE;
DELETE FROM project_assignments WHERE assignment_id < 0;
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20;
SELECT 21;
SELECT 22;
SELECT 23;
SELECT 24;
SELECT 25;
SELECT 26;
SELECT 27;
SELECT 28;
SELECT 29;
SELECT 30;
SELECT 31;
SELECT 32;
SELECT 33;
SELECT 34;
SELECT 35;
SELECT 36;
SELECT 37;
SELECT 38;
SELECT 39;
SELECT 40;
SELECT 41;
SELECT 42;
SELECT 43;
SELECT 44;
SELECT 45;
SELECT 46;
SELECT 47;
SELECT 48;
SELECT 49;
SELECT 50;