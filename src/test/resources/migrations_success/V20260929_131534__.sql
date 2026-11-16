-- Corporate Schema Migration Script
-- Version: 1.1.0
-- Description: Sets up enterprise structure, departments, employees, assets, and auditing tables.
-- Target Database: PostgreSQL 16
-- Ensure clean state by removing existing objects in reverse order of dependency.

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS asset_audits;
DROP TABLE IF EXISTS assets;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- Revoke permissions and recreate specific administration roles
-- Note: Roles must be created cleanly if they do not exist.

DROP USER IF EXISTS audit_admin;
DROP USER IF EXISTS audit_reader;

CREATE USER audit_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Core DDL: Departments table definition
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    cost_center_code VARCHAR(50) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Core DDL: Employees table definition
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary CHECK (salary > 0),
    CONSTRAINT chk_email CHECK (email LIKE '%@%.%')
);

-- Core DDL: Corporate Assets table definition
CREATE TABLE assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255) NOT NULL,
    asset_type VARCHAR(100) NOT NULL,
    serial_number VARCHAR(100) UNIQUE,
    purchase_date DATE NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    owner_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_cost CHECK (cost >= 0)
);

-- Core DDL: Asset Audits table definition
CREATE TABLE asset_audits (
    audit_id SERIAL PRIMARY KEY,
    asset_id INTEGER NOT NULL REFERENCES assets(asset_id),
    auditor_id INTEGER NOT NULL REFERENCES employees(employee_id),
    audit_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    compliance_score INTEGER NOT NULL,
    remarks TEXT,
    CONSTRAINT chk_compliance_score CHECK (compliance_score BETWEEN 0 AND 100)
);

-- Core DDL: Centralized Audit Logs table definition
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    execution_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT NOT NULL
);

-- DDL Upgrades: Structural expansion via ALTER TABLE statements
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE assets ADD COLUMN estimated_lifespan_months INTEGER DEFAULT 60;

-- DML Section: Initializing Corporate Departments
INSERT INTO departments (department_name, budget, cost_center_code, is_active, description)
VALUES
('Executive Office', 1500000.00, 'CC-EXEC-01', TRUE, 'Strategic leadership and core direction planning department.'),
('Human Resources', 450000.00, 'CC-HR-02', TRUE, 'Talent acquisition, retention, and employee relations management.'),
('Finance and Accounting', 600000.00, 'CC-FIN-03', TRUE, 'Financial reporting, compliance, treasury, and budget control.'),
('Information Technology', 2500000.00, 'CC-IT-04', TRUE, 'Infrastructure, software engineering, security, and helpdesk support.'),
('Research and Development', 1800000.00, 'CC-RD-05', TRUE, 'New product innovation, prototyping, and scientific research.'),
('Marketing and Sales', 1200000.00, 'CC-MKT-06', TRUE, 'Brand positioning, customer acquisition, and revenue generation.');

-- DML Section: Initializing Employees (avoiding cartesian duplication of email addresses)
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, status, phone_number)
SELECT
    d.department_id,
    emp.first_name,
    emp.last_name,
    LOWER(emp.first_name || '.' || emp.last_name || '@enterprise.com') AS email,
    emp.base_salary + (d.budget * 0.01) AS salary,
    emp.hire_date,
    'ACTIVE',
    emp.phone
FROM departments d
JOIN (
    VALUES
    ('John', 'Doe', 75000.00, '2020-01-15'::DATE, '+1-555-0101', 'Executive Office'),
    ('Jane', 'Smith', 82000.00, '2019-03-22'::DATE, '+1-555-0102', 'Information Technology'),
    ('Robert', 'Johnson', 95000.00, '2018-07-10'::DATE, '+1-555-0103', 'Finance and Accounting'),
    ('Emily', 'Davis', 68000.00, '2021-11-05'::DATE, '+1-555-0104', 'Information Technology'),
    ('Michael', 'Wilson', 110000.00, '2017-02-28'::DATE, '+1-555-0105', 'Executive Office')
) AS emp(first_name, last_name, base_salary, hire_date, phone, dept_name)
ON d.department_name = emp.dept_name;

-- DML Section: Generating Corporate Assets allocated to employees
INSERT INTO assets (asset_name, asset_type, serial_number, purchase_date, cost, status, owner_id, estimated_lifespan_months)
SELECT
    e.first_name || 's ' || type.asset_name AS asset_name,
    type.asset_type,
    UPPER(SUBSTRING(e.first_name, 1, 3)) || '-' || type.serial_suffix || '-' || (1000 + e.employee_id) AS serial_number,
    e.hire_date + INTERVAL '14 days' AS purchase_date,
    type.base_cost + (e.salary * 0.05) AS cost,
    'ALLOCATED',
    e.employee_id,
    type.lifespan
FROM employees e
CROSS JOIN LATERAL (
    VALUES
    ('Workstation Laptop', 'Hardware', 'LAP', 1200.00, 36),
    ('Ergonomic Office Chair', 'Furniture', 'CHR', 450.00, 60),
    ('UltraWide Monitor', 'Hardware', 'MON', 600.00, 48)
) AS type(asset_name, asset_type, serial_suffix, base_cost, lifespan);

-- DML Section: Initializing Compliance Audits on corporate assets
INSERT INTO asset_audits (asset_id, auditor_id, audit_date, compliance_score, remarks)
SELECT
    a.asset_id,
    (SELECT employee_id FROM employees WHERE email LIKE 'robert.johnson%' LIMIT 1) AS auditor_id,
    CURRENT_TIMESTAMP - INTERVAL '30 days' AS audit_date,
    CASE
        WHEN a.cost > 5000 THEN 95
        WHEN a.cost BETWEEN 2000 AND 5000 THEN 88
        ELSE CAST((70 + (a.asset_id % 30)) AS INTEGER)
    END AS compliance_score,
    'Routine compliance review. Performance calculated dynamically based on asset valuation of $' || CAST(a.cost AS VARCHAR) || '.' AS remarks
FROM assets a;

-- DML Section: Logging the migration bulk operation
INSERT INTO audit_logs (table_name, action_type, performed_by, execution_time, details)
SELECT
    'assets',
    'BULK_INSERT',
    'migration_runner',
    CURRENT_TIMESTAMP,
    'Successfully initialized ' || COUNT(*) || ' assets and associated records across ' ||
    (SELECT COUNT(DISTINCT department_id) FROM departments) || ' active corporate departments.'
FROM assets;

-- Operational Updates: Move non-compliant assets to maintenance
UPDATE assets
SET status = 'MAINTENANCE'
WHERE asset_id IN (
    SELECT asset_id
    FROM asset_audits
    WHERE compliance_score < 80
);

-- Operational Logging: Record the update action
INSERT INTO audit_logs (table_name, action_type, performed_by, execution_time, details)
VALUES
('permissions', 'REVOKE_ALL', 'migration_runner', CURRENT_TIMESTAMP, 'Revoked all public access from existing tables in public schema.'),
('permissions', 'GRANT_ACCESS', 'migration_runner', CURRENT_TIMESTAMP, 'Granted structured admin and reader credentials to application-specific database roles.');

-- Security Controls: Revoke global permissions on public schema and grant to roles
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO audit_admin;
GRANT USAGE ON SCHEMA public TO audit_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO audit_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO audit_reader;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO audit_admin;