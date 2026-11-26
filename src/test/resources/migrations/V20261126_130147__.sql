DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 250000.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 85000.00, TRUE, 'Senior Dev');
INSERT INTO employees VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 92000.00, TRUE, 'Lead Dev');
INSERT INTO employees VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@corp.com', '2019-11-20', 60000.00, TRUE, 'HR Manager');

INSERT INTO projects VALUES (5001, 'Migration V1', '2023-01-01', '2023-12-31', 1, 'Active', 102);
INSERT INTO projects VALUES (5002, 'Cloud Sync', '2023-06-01', '2024-06-01', 2, 'Planning', 102);

INSERT INTO tasks VALUES (9001, 5001, 'Database Schema Setup', 40, 35, '2023-02-01');
INSERT INTO tasks VALUES (9002, 5001, 'API Integration', 80, 0, '2023-03-01');
INSERT INTO tasks VALUES (9003, 5002, 'Load Testing', 20, 0, '2023-07-01');

INSERT INTO project_assignments VALUES (1, 101, 5001, 'Developer', '2023-01-10');
INSERT INTO project_assignments VALUES (2, 102, 5001, 'Lead', '2023-01-10');
INSERT INTO project_assignments VALUES (3, 101, 5002, 'DevOps', '2023-06-05');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SLS-01' WHERE dept_id = 3;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 5001;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 5002;

UPDATE tasks SET complexity_score = 5 WHERE task_id = 9001;
UPDATE tasks SET complexity_score = 8 WHERE task_id = 9002;
UPDATE tasks SET complexity_score = 3 WHERE task_id = 9003;

UPDATE project_assignments SET allocation_percentage = 100 WHERE assignment_id = 1;
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 2;
UPDATE project_assignments SET allocation_percentage = 80 WHERE assignment_id = 3;