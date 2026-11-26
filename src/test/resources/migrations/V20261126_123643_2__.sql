DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary DECIMAL(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    manager_id INTEGER,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    description TEXT,
    estimated_cost DECIMAL(15, 2)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_role VARCHAR(100),
    allocation_percentage INTEGER,
    assigned_date DATE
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
GRANT SELECT, UPDATE (status, actual_hours, notes) ON project_tasks TO employee_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY-01', 5000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 'US-CA-02', 1000000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 'US-TX-03', 2500000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1, 'Senior Engineer', NULL, '555-0101');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 75000.00, 1, 'Junior Engineer', 101, '555-0102');
INSERT INTO employees VALUES (103, 'Robert', 'Brown', 'robert.brown@corp.com', '2019-11-10', 65000.00, 2, 'HR Specialist', NULL, '555-0103');

INSERT INTO projects VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1, 1, 'Migrating legacy systems', 200000.00);
INSERT INTO projects VALUES (2, 'Cloud Transition', '2023-06-01', '2024-06-01', 2, 1, 'Moving to AWS', 500000.00);

INSERT INTO project_tasks VALUES (1001, 1, 'Schema Design', 101, 'Completed', '2023-02-01', 40, 42, 'Initial drafting done');
INSERT INTO project_tasks VALUES (1002, 1, 'Data Cleaning', 102, 'In Progress', '2023-03-01', 80, 20, 'Ongoing cleaning');
INSERT INTO project_tasks VALUES (1003, 2, 'IAM Setup', 101, 'Pending', '2023-07-01', 20, 0, 'To be started');

INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', 100, '2023-01-01');
INSERT INTO project_assignments VALUES (2, 1, 102, 'Support', 50, '2023-01-01');
INSERT INTO project_assignments VALUES (3, 2, 101, 'Manager', 25, '2023-06-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN;
ALTER TABLE employees ADD COLUMN work_address VARCHAR(200);
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ALTER COLUMN phone_number TYPE VARCHAR(30);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(255);
ALTER TABLE departments ALTER COLUMN location_code TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN description TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN notes TYPE VARCHAR(1000);
ALTER TABLE project_assignments ALTER COLUMN assignment_role TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN email TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN estimated_cost SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget_allocation SET DEFAULT 0.00;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;