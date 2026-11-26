DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50),
    established_date DATE,
    internal_ref_id INTEGER,
    status_flag BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    notes TEXT
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary_tier INTEGER,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    supervisor_id INTEGER,
    contract_type VARCHAR(20),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    client_name VARCHAR(100),
    budget_total NUMERIC(15, 2),
    completion_percentage INTEGER,
    phase_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_complete BOOLEAN,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(30)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_start DATE,
    allocation_percentage INTEGER,
    security_level VARCHAR(20)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS audit_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS modified_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS social_security_hash VARCHAR(256);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS approved_by VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_override BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS notification_sent BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS comments TEXT;

INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (1, 'Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (2, 'Marketing', 'Building B', 'MKT-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (3, 'HR', 'Building A', 'HR-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (4, 'Finance', 'Building C', 'FIN-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (5, 'Operations', 'Building B', 'OPS-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (6, 'Sales', 'Building C', 'SLS-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (7, 'R&D', 'Building D', 'RD-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (8, 'IT Support', 'Building A', 'ITS-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (9, 'Legal', 'Building E', 'LGL-001');
INSERT INTO departments (dept_id, dept_name, location, budget_code) VALUES (10, 'Logistics', 'Building B', 'LOG-001');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (104, 3, 'Bob', 'White', 'bob.white@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (105, 4, 'Charlie', 'Green', 'charlie.green@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (106, 5, 'Diana', 'Blue', 'diana.blue@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (107, 6, 'Edward', 'Red', 'edward.red@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (108, 7, 'Fiona', 'Yellow', 'fiona.yellow@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (109, 8, 'George', 'Black', 'george.black@company.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (110, 9, 'Helen', 'Purple', 'helen.purple@company.com');

INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1001, 'Cloud Migration', 1, 50000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1002, 'New Web Portal', 1, 75000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1003, 'Q3 Campaign', 2, 25000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1004, 'Payroll Update', 4, 10000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1005, 'Compliance Review', 9, 30000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1006, 'System Audit', 8, 15000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1007, 'Logistics Optimization', 10, 45000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1008, 'R&D Lab Build', 7, 200000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1009, 'Marketing Survey', 2, 5000.00);
INSERT INTO projects (project_id, project_name, dept_id, budget_total) VALUES (1010, 'Training Program', 3, 12000.00);