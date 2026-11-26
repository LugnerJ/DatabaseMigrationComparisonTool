DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    office_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    assignment_date DATE,
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT manager_role TO manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, 102);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 150000.00, CURRENT_TIMESTAMP, 103);
INSERT INTO departments VALUES (4, 'Finance', 'Building D', 300000.00, CURRENT_TIMESTAMP, 104);
INSERT INTO departments VALUES (5, 'Legal', 'Building E', 100000.00, CURRENT_TIMESTAMP, 105);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 95000.00, TRUE, 'Manager', '555-0101');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 2, '2020-02-01', 85000.00, TRUE, 'Manager', '555-0102');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 3, '2020-03-01', 75000.00, TRUE, 'Manager', '555-0103');
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bob.white@corp.com', 4, '2020-04-01', 90000.00, TRUE, 'Manager', '555-0104');
INSERT INTO employees VALUES (105, 'Charlie', 'Davis', 'charlie.davis@corp.com', 5, '2020-05-01', 80000.00, TRUE, 'Manager', '555-0105');

INSERT INTO projects VALUES (10, 'Alpha', '2023-01-01', '2023-12-31', 'Active', 1, 1);
INSERT INTO projects VALUES (20, 'Beta', '2023-02-01', '2023-11-30', 'Active', 2, 2);
INSERT INTO projects VALUES (30, 'Gamma', '2023-03-01', '2023-10-31', 'Planning', 3, 3);
INSERT INTO projects VALUES (40, 'Delta', '2023-04-01', '2023-09-30', 'Completed', 1, 4);
INSERT INTO projects VALUES (50, 'Epsilon', '2023-05-01', '2023-08-31', 'Active', 2, 5);

INSERT INTO project_tasks VALUES (1001, 10, 'Database Schema Design', 40, 35, '2023-03-01');
INSERT INTO project_tasks VALUES (1002, 10, 'API Integration', 80, 75, '2023-04-01');
INSERT INTO project_tasks VALUES (2001, 20, 'Marketing Campaign Launch', 120, 110, '2023-05-01');
INSERT INTO project_tasks VALUES (3001, 30, 'Policy Review', 20, 15, '2023-06-01');
INSERT INTO project_tasks VALUES (4001, 40, 'Audit Completion', 100, 100, '2023-07-01');

INSERT INTO project_assignments VALUES (1, 101, 10, '2023-01-01', 'Lead');
INSERT INTO project_assignments VALUES (2, 102, 20, '2023-02-01', 'Lead');
INSERT INTO project_assignments VALUES (3, 103, 30, '2023-03-01', 'Lead');
INSERT INTO project_assignments VALUES (4, 104, 40, '2023-04-01', 'Lead');
INSERT INTO project_assignments VALUES (5, 105, 50, '2023-05-01', 'Lead');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(10);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN graduation_year INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN actual_expenditure NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN technology_stack VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;

ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE departments ADD COLUMN energy_consumption_index NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN is_remote_capable BOOLEAN;