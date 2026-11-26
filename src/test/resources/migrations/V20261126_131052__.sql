DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    manager_id INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_name VARCHAR(100),
    joined_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000, TRUE);
INSERT INTO employees VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 95000, TRUE);
INSERT INTO departments VALUES (10, 'Engineering', 'Building A', 1);
INSERT INTO departments VALUES (20, 'Data Science', 'Building B', 3);
INSERT INTO projects VALUES (100, 'Cloud Migration', 500000, '2023-01-01', '2023-12-31', 10, 'Active');
INSERT INTO projects VALUES (200, 'Data Pipeline', 250000, '2023-02-01', '2023-08-30', 20, 'Pending');
INSERT INTO project_members VALUES (1, 100, 1, 'Lead', '2023-01-02');
INSERT INTO project_members VALUES (2, 100, 2, 'Developer', '2023-01-05');
INSERT INTO project_tasks VALUES (1, 100, 'Setup Server', 1, 1, '2023-02-01', 40, TRUE);
INSERT INTO project_tasks VALUES (2, 100, 'Configure DB', 2, 2, '2023-03-01', 80, FALSE);
INSERT INTO project_tasks VALUES (3, 200, 'Data Cleaning', 1, 3, '2023-04-01', 120, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE employees SET salary = salary * 1.05 WHERE hire_date < '2020-01-01';
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE project_tasks SET priority = 3 WHERE priority = 2;
UPDATE employees SET active = FALSE WHERE first_name = 'Bob';

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'David', 'Miller', 'david@company.com', '2023-06-01', 65000);
INSERT INTO departments (department_id, dept_name, location) VALUES (30, 'Marketing', 'Building C');
INSERT INTO projects (project_id, project_name, budget) VALUES (300, 'Global Outreach', 100000);
INSERT INTO project_members (member_id, project_id, employee_id) VALUES (3, 300, 4);
INSERT INTO project_tasks (task_id, project_id, task_description) VALUES (4, 300, 'Ad Campaign');