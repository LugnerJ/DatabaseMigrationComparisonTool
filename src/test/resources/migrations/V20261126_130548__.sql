DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;

INSERT INTO departments VALUES (1, 'Engineering', 'US-NY');
INSERT INTO departments VALUES (2, 'Marketing', 'US-CA');
INSERT INTO departments VALUES (3, 'Human Resources', 'US-TX');
INSERT INTO departments VALUES (4, 'Sales', 'US-FL');
INSERT INTO departments VALUES (5, 'Operations', 'US-WA');

INSERT INTO employees VALUES (101, 'Alice Smith', 'alice@company.com', 1, '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 'Bob Jones', 'bob@company.com', 1, '2021-03-22', 92000, TRUE);
INSERT INTO employees VALUES (103, 'Charlie Brown', 'charlie@company.com', 2, '2019-11-05', 75000, TRUE);
INSERT INTO employees VALUES (104, 'David White', 'david@company.com', 3, '2022-07-10', 65000, TRUE);
INSERT INTO employees VALUES (105, 'Eve Black', 'eve@company.com', 4, '2023-01-20', 70000, TRUE);

INSERT INTO projects VALUES (1001, 'Cloud Migration', 500000, '2024-01-01', '2024-12-31', 1);
INSERT INTO projects VALUES (1002, 'Brand Redesign', 200000, '2024-02-01', '2024-08-01', 2);
INSERT INTO projects VALUES (1003, 'Global Expansion', 1000000, '2024-03-01', '2025-03-01', 4);

INSERT INTO project_tasks VALUES (5001, 1001, 'Database Schema Mapping', 1, 101);
INSERT INTO project_tasks VALUES (5002, 1001, 'Network Configuration', 2, 102);
INSERT INTO project_tasks VALUES (5003, 1002, 'Logo Design', 1, 103);

INSERT INTO project_assignments VALUES (9001, 101, 1001, 'Lead Architect', 40);
INSERT INTO project_assignments VALUES (9002, 102, 1001, 'SysAdmin', 40);
INSERT INTO project_assignments VALUES (9003, 103, 1002, 'Graphic Designer', 20);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN join_date DATE;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN leave_date DATE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN is_taxable BOOLEAN;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_rating INTEGER;
ALTER TABLE departments ADD COLUMN internet_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP;
ALTER TABLE employees ADD COLUMN status_update_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE departments ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN insurance_provider VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN lease_expiration DATE;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number INTEGER;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN safety_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);