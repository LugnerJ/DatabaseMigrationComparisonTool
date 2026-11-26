DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE
);

CREATE TABLE department_resources (
    resource_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    resource_name VARCHAR(255),
    quantity INT,
    last_updated TIMESTAMP
);

CREATE TABLE employee_performance (
    perf_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    review_date DATE,
    rating INT,
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role VARCHAR(100),
    hours_allocated INT
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON department_resources TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employee_performance TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT ON employee_performance TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 'Building A', 150000, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 90000);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', 2, '2019-11-05', 75000);

INSERT INTO projects VALUES (501, 'Alpha Engine', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects VALUES (502, 'Beta Campaign', '2023-06-01', '2024-06-01', 'Planning');

INSERT INTO project_tasks VALUES (1001, 501, 'Design architecture', 1, '2023-03-01');
INSERT INTO project_tasks VALUES (1002, 501, 'Implement API', 2, '2023-05-01');
INSERT INTO project_tasks VALUES (1003, 502, 'Market research', 1, '2023-07-01');

INSERT INTO department_resources VALUES (2001, 1, 'Server Rack', 10, CURRENT_TIMESTAMP);
INSERT INTO department_resources VALUES (2002, 1, 'Development Laptop', 50, CURRENT_TIMESTAMP);
INSERT INTO department_resources VALUES (2003, 2, 'Printer', 5, CURRENT_TIMESTAMP);

INSERT INTO employee_performance VALUES (3001, 101, '2023-01-01', 5, 'Excellent performance');
INSERT INTO employee_performance VALUES (3002, 102, '2023-01-01', 4, 'Very good contribution');
INSERT INTO employee_performance VALUES (3003, 103, '2023-01-01', 5, 'Outstanding results');

INSERT INTO project_assignments VALUES (4001, 101, 501, 'Lead Developer', 120);
INSERT INTO project_assignments VALUES (4002, 102, 501, 'Backend Dev', 100);
INSERT INTO project_assignments VALUES (4003, 103, 502, 'Campaign Lead', 80);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN status VARCHAR(20) DEFAULT 'Active';
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE department_resources ADD COLUMN purchase_date DATE;
ALTER TABLE department_resources ADD COLUMN supplier VARCHAR(255);
ALTER TABLE employee_performance ADD COLUMN reviewer_id INT;
ALTER TABLE employee_performance ADD COLUMN improvement_areas TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INT;
ALTER TABLE department_resources ADD COLUMN warranty_expiry DATE;
ALTER TABLE employee_performance ADD COLUMN peer_review_score INT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN gender VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN utilization_rate INT;
ALTER TABLE department_resources ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_hours INT;