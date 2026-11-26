DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(100),
    head_of_department VARCHAR(100)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER DEFAULT 0,
    employment_type VARCHAR(50),
    skills TEXT[],
    is_manager BOOLEAN DEFAULT FALSE,
    contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id),
    description TEXT,
    estimated_hours INTEGER DEFAULT 0,
    project_code VARCHAR(50) UNIQUE
);

CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    entry_date DATE DEFAULT CURRENT_DATE,
    hours_worked NUMERIC(5, 2),
    task_description TEXT,
    is_billable BOOLEAN DEFAULT TRUE,
    entry_status VARCHAR(20) DEFAULT 'draft'
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_start DATE DEFAULT CURRENT_DATE,
    assignment_end DATE,
    role_title VARCHAR(100),
    allocation_percentage INTEGER DEFAULT 100
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON time_entries TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON employees TO manager_role;
GRANT SELECT ON departments TO manager_role;

GRANT SELECT, INSERT ON time_entries TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_headquarters VARCHAR(100);
ALTER TABLE departments ADD COLUMN compliance_level INTEGER DEFAULT 1;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city VARCHAR(100);
ALTER TABLE employees ADD COLUMN state VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);

ALTER TABLE time_entries ADD COLUMN approved_by INTEGER REFERENCES employees(id);
ALTER TABLE time_entries ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE time_entries ADD COLUMN client_reference_number VARCHAR(100);
ALTER TABLE time_entries ADD COLUMN override_reason TEXT;

ALTER TABLE project_assignments ADD COLUMN billable_rate_override NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN vacation_days_allocated INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_comment TEXT;

INSERT INTO departments (name, code, budget, office_location) VALUES ('Engineering', 'ENG', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Human Resources', 'HR', 100000.00, 'Building B');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Marketing', 'MKT', 250000.00, 'Building C');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Finance', 'FIN', 300000.00, 'Building D');
INSERT INTO departments (name, code, budget, office_location) VALUES ('Sales', 'SAL', 400000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', 1, 98000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Robert', 'Brown', 'rbrown@example.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Emily', 'Davis', 'edavis@example.com', 3, 82000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Michael', 'Wilson', 'mwilson@example.com', 4, 88000);