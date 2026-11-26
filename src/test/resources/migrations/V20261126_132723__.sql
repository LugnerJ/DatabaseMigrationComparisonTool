DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    department_id INT,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    budget NUMERIC(18, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(200),
    priority INT,
    due_date DATE,
    description TEXT
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    employee_id INT,
    task_id INT,
    role VARCHAR(100),
    hours_allocated INT
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    performed_by VARCHAR(100),
    execution_time TIMESTAMP,
    details TEXT
);
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(18, 2);
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 101, 500000.00, 'CC-001', 'North', '09:00-17:00');
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 102, 250000.00, 'CC-002', 'South', '08:30-16:30');
INSERT INTO departments VALUES (3, 'Sales', 'Building C', 103, 300000.00, 'CC-003', 'West', '09:00-18:00');
INSERT INTO departments VALUES (4, 'HR', 'Building D', 104, 100000.00, 'CC-004', 'East', '09:00-17:00');
INSERT INTO departments VALUES (5, 'Legal', 'Building E', 105, 150000.00, 'CC-005', 'HQ', '10:00-16:00');
INSERT INTO projects VALUES (1001, 'Cloud Migration', 100000.00, '2023-01-01', '2024-01-01', 'Active', 'TechCorp', 1, 'PRJ-A', TRUE, 'Fixed');
INSERT INTO projects VALUES (1002, 'Brand Overhaul', 50000.00, '2023-02-01', '2023-08-01', 'Completed', 'FashionInc', 2, 'PRJ-B', FALSE, 'Hourly');
INSERT INTO projects VALUES (1003, 'Global Sales Expansion', 200000.00, '2023-03-01', '2025-03-01', 'Planned', 'RetailGroup', 3, 'PRJ-C', TRUE, 'Fixed');
INSERT INTO projects VALUES (1004, 'Policy Review', 20000.00, '2023-04-01', '2023-12-01', 'Active', 'Internal', 1, 'PRJ-D', TRUE, 'Internal');
INSERT INTO projects VALUES (1005, 'Product Launch', 75000.00, '2023-05-01', '2023-11-01', 'Active', 'TechCorp', 2, 'PRJ-E', TRUE, 'Fixed');
INSERT INTO employees VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-01', 80000.00, 1, 'Active', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'Middle', '555-0101', '123 St', '1990-01-01', 'Jane Doe');
INSERT INTO employees VALUES (2, 'Jane', 'Smith', 'jsmith@corp.com', '2021-02-01', 85000.00, 1, 'Active', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'A', '555-0102', '456 Ave', '1992-02-02', 'Bob Smith');
INSERT INTO employees VALUES (3, 'Alice', 'Johnson', 'ajohnson@corp.com', '2019-03-01', 90000.00, 2, 'Active', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'B', '555-0103', '789 Rd', '1988-03-03', 'Eve Johnson');
INSERT INTO employees VALUES (4, 'Bob', 'Brown', 'bbrown@corp.com', '2022-04-01', 75000.00, 3, 'Active', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'C', '555-0104', '101 Blvd', '1995-04-04', 'Frank Brown');
INSERT INTO employees VALUES (5, 'Charlie', 'Davis', 'cdavis@corp.com', '2023-05-01', 70000.00, 4, 'Active', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, 'D', '555-0105', '202 Cir', '1998-05-05', 'Grace Davis');