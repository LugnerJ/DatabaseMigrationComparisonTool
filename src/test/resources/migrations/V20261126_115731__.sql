DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_allocation DECIMAL(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary DECIMAL(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(50),
    performance_rating INTEGER,
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_lead_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20),
    estimated_cost DECIMAL(15, 2),
    priority_level VARCHAR(10),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    hours_allocated DECIMAL(5, 2),
    priority_order INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_role VARCHAR(50),
    allocation_percentage INTEGER,
    start_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO employee_role;

GRANT employee_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP, TRUE);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '555-0101', '2020-01-15', 85000.00, 1, 'Lead Engineer', 5, 'Bob Smith');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '555-0102', '2021-03-22', 70000.00, 1, 'Junior Dev', 4, 'Alice Smith');
INSERT INTO employees VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', '555-0103', '2019-11-05', 65000.00, 2, 'Recruiter', 4, 'Eve Davis');

INSERT INTO projects VALUES (1001, 'Database Migration', '2023-01-01', '2023-12-31', 101, 'In Progress', 20000.00, 'High', 1);
INSERT INTO projects VALUES (1002, 'UI Refresh', '2023-06-01', '2023-09-01', 101, 'Planning', 15000.00, 'Medium', 1);

INSERT INTO project_tasks VALUES (5001, 1001, 'Schema Design', 101, '2023-02-01 17:00:00+00', TRUE, 40.00, 1);
INSERT INTO project_tasks VALUES (5002, 1001, 'Data Migration', 102, '2023-03-01 17:00:00+00', FALSE, 80.00, 2);
INSERT INTO project_tasks VALUES (5003, 1002, 'Wireframe', 102, '2023-07-01 17:00:00+00', FALSE, 20.00, 1);

INSERT INTO project_assignments VALUES (9001, 1001, 101, 'Lead', 100, '2023-01-01');
INSERT INTO project_assignments VALUES (9002, 1001, 102, 'Developer', 50, '2023-01-01');
INSERT INTO project_assignments VALUES (9003, 1002, 102, 'Developer', 50, '2023-06-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_index DECIMAL(4, 2);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN technical_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN accounting_unit VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override DECIMAL(10, 2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(15);
ALTER TABLE project_assignments ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN workspace_id INTEGER;