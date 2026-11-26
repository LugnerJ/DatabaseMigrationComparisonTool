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
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(200),
    priority INT,
    due_date DATE,
    assigned_to INT
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INT;

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 101, 'ENG01', 500000, 'Technology');
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 102, 'HR01', 100000, 'Admin');
INSERT INTO departments VALUES (3, 'Finance', 'Building C', 103, 'FIN01', 250000, 'Finance');

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000, TRUE, 1, 'M', '1985-05-20', '555-0101', 'Jane Doe', 'Lead Engineer');
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'a.smith@company.com', '2019-03-10', 70000, TRUE, 2, 'Marie', '1990-08-12', '555-0102', 'Bob Smith', 'HR Manager');
INSERT INTO employees VALUES (103, 'Bob', 'Brown', 'b.brown@company.com', '2021-07-01', 95000, TRUE, 3, 'Robert', '1982-11-05', '555-0103', 'Sarah Brown', 'Financial Controller');

INSERT INTO projects VALUES (1, 'Cloud Migration', 200000, '2023-01-01', '2023-12-31', 'Active', 'Client X', 1, 'CON-001');
INSERT INTO projects VALUES (2, 'Internal Audit', 50000, '2023-02-01', '2023-06-30', 'Completed', 'Internal', 2, 'CON-002');
INSERT INTO projects VALUES (3, 'HR Portal Update', 75000, '2023-04-01', '2024-04-01', 'Active', 'Internal', 3, 'CON-003');

INSERT INTO project_tasks VALUES (1, 1, 'Setup Environment', 1, '2023-02-01', 101, 40, 40, 100);
INSERT INTO project_tasks VALUES (2, 1, 'Data Migration', 1, '2023-05-01', 101, 120, 80, 66);
INSERT INTO project_tasks VALUES (3, 3, 'Requirement Gathering', 2, '2023-05-01', 102, 30, 10, 33);
INSERT INTO project_tasks VALUES (4, 2, 'Report Generation', 3, '2023-06-01', 103, 50, 50, 100);

ALTER TABLE employees ADD COLUMN bank_account VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN client_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_scope TEXT;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN department_head_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE departments ADD COLUMN requires_certification BOOLEAN;
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);