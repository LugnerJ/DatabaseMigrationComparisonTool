DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_updated TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_street VARCHAR(100),
    address_city VARCHAR(50),
    postal_code VARCHAR(10),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    due_date DATE,
    completion_percentage INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assignment_date DATE,
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP, NULL);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00, 1, TRUE, '555-0101', '123 Maple St', 'Tech City', '10001', 'Jane Doe', '555-0102');
INSERT INTO employees VALUES (102, 'Alice', 'Smith', 'alice.smith@company.com', '2021-03-22', 92000.00, 1, TRUE, '555-0202', '456 Oak Ave', 'Tech City', '10002', 'Bob Smith', '555-0203');

INSERT INTO projects VALUES (1, 'System Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 101);

INSERT INTO project_tasks VALUES (1001, 1, 'Database Schema Design', 'Design the new database structure for the migration.', '2023-02-15', 100, 101);
INSERT INTO project_tasks VALUES (1002, 1, 'Data Cleaning', 'Clean existing records before migration.', '2023-03-01', 50, 102);

INSERT INTO project_assignments VALUES (1, 1, 101, '2023-01-01', 'Lead Architect', 40);
INSERT INTO project_assignments VALUES (2, 1, 102, '2023-01-05', 'Data Engineer', 40);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN kpi_metric VARCHAR(100);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_identified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;