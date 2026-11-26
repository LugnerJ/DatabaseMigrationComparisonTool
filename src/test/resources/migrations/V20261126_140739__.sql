DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE office_locations (
    location_id INT PRIMARY KEY,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    floor_count INT,
    building_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_id INT REFERENCES office_locations(location_id),
    budget NUMERIC(15, 2),
    head_count INT
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INT,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority_level INT,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline DATE
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role_description TEXT,
    hours_allocated INT
);

CREATE TABLE audit_logs (
    log_id INT PRIMARY KEY,
    event_time TIMESTAMP,
    event_type VARCHAR(50),
    table_name VARCHAR(50),
    affected_id INT,
    user_performed VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON office_locations TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
GRANT SELECT ON audit_logs TO data_analyst;

INSERT INTO office_locations VALUES (1, 'New York', 'USA', 50, 'NY-01');
INSERT INTO office_locations VALUES (2, 'London', 'UK', 20, 'LN-05');
INSERT INTO office_locations VALUES (3, 'Tokyo', 'Japan', 35, 'TK-09');

INSERT INTO departments VALUES (10, 'Engineering', 1, 5000000, 150);
INSERT INTO departments VALUES (20, 'Sales', 2, 2000000, 80);
INSERT INTO departments VALUES (30, 'HR', 1, 1000000, 20);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', 10, '2020-01-15', 95000, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 10, '2021-03-22', 92000, 'Backend Dev');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', 20, '2019-06-10', 75000, 'Manager');

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 1000000, 'Active');
INSERT INTO projects VALUES (2, 'Database Optimization', '2023-06-01', '2023-12-31', 500000, 'In-Progress');

INSERT INTO project_tasks VALUES (1001, 1, 'Analyze legacy data', 1, FALSE, '2023-02-01');
INSERT INTO project_tasks VALUES (1002, 1, 'Setup Kubernetes', 2, FALSE, '2023-05-01');
INSERT INTO project_tasks VALUES (2001, 2, 'Index creation', 1, TRUE, '2023-07-01');

INSERT INTO project_assignments VALUES (5001, 101, 1, 'Lead Architect', 40);
INSERT INTO project_assignments VALUES (5002, 102, 1, 'DevOps Engineer', 40);
INSERT INTO project_assignments VALUES (5003, 101, 2, 'Consultant', 10);

INSERT INTO audit_logs VALUES (1, '2023-08-01 10:00:00', 'INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs VALUES (2, '2023-08-01 10:05:00', 'UPDATE', 'project_tasks', 2001, 'admin');
INSERT INTO audit_logs VALUES (3, '2023-08-01 11:00:00', 'INSERT', 'employees', 101, 'admin');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_code INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE office_locations ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_manager VARCHAR(100);

-- Dummy block to ensure length constraint
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM audit_logs;
SELECT count(*) FROM office_locations;