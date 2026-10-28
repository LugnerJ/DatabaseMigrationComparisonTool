-- Drop existing entities in reverse dependency order to prevent foreign key constraint violations
DROP TABLE IF EXISTS migration_schema.employee_projects;
DROP TABLE IF EXISTS migration_schema.financial_records;
DROP TABLE IF EXISTS migration_schema.audit_logs;
DROP TABLE IF EXISTS migration_schema.employees;
DROP TABLE IF EXISTS migration_schema.projects;
DROP TABLE IF EXISTS migration_schema.departments;

-- Drop sequences associated with the tables
DROP SEQUENCE IF EXISTS migration_schema.departments_seq;
DROP SEQUENCE IF EXISTS migration_schema.employees_seq;
DROP SEQUENCE IF EXISTS migration_schema.projects_seq;
DROP SEQUENCE IF EXISTS migration_schema.financial_records_seq;
DROP SEQUENCE IF EXISTS migration_schema.audit_logs_seq;

-- Drop the schema itself to automatically clear all associated schema privileges
DROP SCHEMA IF EXISTS migration_schema;

-- Drop users if they exist
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;
DROP USER IF EXISTS migration_admin;

-- Create the dedicated schema for the migration
CREATE SCHEMA migration_schema;

-- Create database users with the mandated highly secure password
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Grant schema usage permissions
GRANT USAGE ON SCHEMA migration_schema TO migration_readonly;
GRANT USAGE ON SCHEMA migration_schema TO migration_readwrite;
GRANT USAGE ON SCHEMA migration_schema TO migration_admin;

-- Create sequences for primary keys
CREATE SEQUENCE migration_schema.departments_seq START WITH 100 INCREMENT BY 10;
CREATE SEQUENCE migration_schema.employees_seq START WITH 1000 INCREMENT BY 1;
CREATE SEQUENCE migration_schema.projects_seq START WITH 500 INCREMENT BY 5;
CREATE SEQUENCE migration_schema.financial_records_seq START WITH 5000 INCREMENT BY 1;
CREATE SEQUENCE migration_schema.audit_logs_seq START WITH 1 INCREMENT BY 1;

-- Create departments table
CREATE TABLE migration_schema.departments (
    department_id INTEGER DEFAULT nextval('migration_schema.departments_seq') PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create employees table
CREATE TABLE migration_schema.employees (
    employee_id INTEGER DEFAULT nextval('migration_schema.employees_seq') PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INTEGER DEFAULT 3,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES migration_schema.departments (department_id)
);

-- Create projects table
CREATE TABLE migration_schema.projects (
    project_id INTEGER DEFAULT nextval('migration_schema.projects_seq') PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2) NOT NULL DEFAULT 50000.00,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    description TEXT
);

-- Create junction table for employee project assignments
CREATE TABLE migration_schema.employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_assigned VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES migration_schema.employees (employee_id),
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES migration_schema.projects (project_id)
);

-- Create financial records table
CREATE TABLE migration_schema.financial_records (
    record_id INTEGER DEFAULT nextval('migration_schema.financial_records_seq') PRIMARY KEY,
    department_id INTEGER NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount NUMERIC(15, 2) NOT NULL,
    transaction_date DATE NOT NULL,
    description VARCHAR(500),
    recorded_by VARCHAR(100) DEFAULT CURRENT_USER,
    tax_rate NUMERIC(4, 2) DEFAULT 0.19,
    net_amount NUMERIC(15, 2) NOT NULL,
    CONSTRAINT fk_financial_department FOREIGN KEY (department_id) REFERENCES migration_schema.departments (department_id)
);

-- Create audit logs table
CREATE TABLE migration_schema.audit_logs (
    log_id INTEGER DEFAULT nextval('migration_schema.audit_logs_seq') PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    old_value TEXT,
    new_value TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    system_info VARCHAR(255) DEFAULT 'PostgreSQL Migration Agent'
);

-- Grant appropriate permissions to the newly created tables and sequences
GRANT SELECT ON ALL TABLES IN SCHEMA migration_schema TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA migration_schema TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA migration_schema TO migration_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA migration_schema TO migration_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA migration_schema TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA migration_schema TO migration_admin;

-- Populate departments using long expressions and calculations
INSERT INTO migration_schema.departments (department_name, budget)
VALUES 
('Human Resources and Global Talent Acquisition Division', 150000.00 + (25000.00 * 2.50)),
('Research and Deep Learning Experimental Development', 800000.00 * (1.00 + 0.12) - 15000.00),
('Strategic Enterprise Sales and Public Relations', (450000.00 - 35000.00) * 1.08),
('Information Technology Core Infrastructure and Security Operations', 600000.00 + (120000.00 / 3.00));

-- Populate projects using calculated dates and budgets
INSERT INTO migration_schema.projects (project_name, start_date, end_date, estimated_cost, actual_cost, project_status, description)
VALUES
('Enterprise Resource Planning Cloud Migration Engine', 
 CURRENT_DATE - 45, 
 CURRENT_DATE + 180, 
 300000.00 * 1.15, 
 45000.00, 
 'ACTIVE', 
 'Executing the modern migration of legacy systems to a highly resilient cloud computing platform running across multiple Availability Zones'),
('Next-Gen Predictive AI Analytics Interface', 
 CURRENT_DATE - 15, 
 CURRENT_DATE + 120, 
 150000.00 + (25000.00 * 1.50), 
 20000.00, 
 'ACTIVE', 
 'Developing an advanced neural network prediction layer designed to synthesize customer interaction metrics and telemetry data'),
('Corporate Portal Accessibility Compliance & UX Overhaul', 
 CURRENT_DATE - 90, 
 CURRENT_DATE - 10, 
 65000.00, 
 67800.00, 
 'COMPLETED', 
 'Refactoring and styling front-end templates to align with modern web accessibility guidelines and enhance customer onboarding flow rates'),
('Global Zero-Trust Identity Protection System', 
 CURRENT_DATE + 15, 
 CURRENT_DATE + 365, 
 450000.00, 
 0.00, 
 'PLANNING', 
 'Implementing rigorous endpoint isolation, micro-segmentation, and hardware security token infrastructure globally');

-- Populate employees with complex salary evaluations
INSERT INTO migration_schema.employees (first_name, last_name, email, phone_number, hire_date, salary, department_id, is_active, performance_score)
VALUES
('Alexander', 'Hamilton', 'alexander.hamilton@migration-corp.internal', '+1-555-019-2834', CURRENT_DATE - 1200, 95000.00 + (5000.00 * 1.25), 100, TRUE, 4),
('Elizabeth', 'Schuyler', 'elizabeth.schuyler@migration-corp.internal', '+1-555-019-2835', CURRENT_DATE - 950, 120000.00 + (12000.00 * 0.85), 110, TRUE, 5),
('Thomas', 'Jefferson', 'thomas.jefferson@migration-corp.internal', '+1-555-019-2836', CURRENT_DATE - 650, 115000.00, 120, TRUE, 3),
('James', 'Madison', 'james.madison@migration-corp.internal', '+1-555-019-2837', CURRENT_DATE - 500, 125000.00 - (5000.00 * 0.40), 130, TRUE, 4),
('Aaron', 'Burr', 'aaron.burr@migration-corp.internal', '+1-555-019-2838', CURRENT_DATE - 300, 88000.00, 100, FALSE, 2),
('Angelica', 'Schuyler', 'angelica.schuyler@migration-corp.internal', '+1-555-019-2839', CURRENT_DATE - 850, 135000.00 + 2500.00, 110, TRUE, 5);

-- Populate project assignment table
INSERT INTO migration_schema.employee_projects (employee_id, project_id, role_assigned, hours_allocated)
VALUES
(1000, 500, 'Lead Human Resources Coordinator for Transition Logistics', 20.00 + 15.00),
(1001, 500, 'Principal Software Engineer & Distributed Systems Lead', 40.00),
(1001, 505, 'Artificial Intelligence Advisory Consultant', 15.00 * 1.50),
(1002, 510, 'Global Public Relations and Campaign Strategy Lead', 35.00),
(1003, 515, 'Chief Architect for Perimeter Defense & Zero Trust', 40.00),
(1005, 505, 'Senior Machine Learning and Infrastructure Engineer', 38.50);

-- Populate financial records with net value calculations
INSERT INTO migration_schema.financial_records (department_id, transaction_type, amount, transaction_date, description, net_amount)
VALUES
(100, 'EXPENSE', 18500.00, CURRENT_DATE - 30, 'Strategic talent headhunting agencies fees for core AI engineering personnel', 18500.00 * (1.00 - 0.19)),
(110, 'EXPENSE', 55000.00, CURRENT_DATE - 20, 'High-Performance computational cluster leasing and hosting service fees', 55000.00 * (1.00 - 0.19)),
(120, 'EXPENSE', 22000.00, CURRENT_DATE - 15, 'Social Media marketing campaigns and search engine optimization sponsorships', 22000.00 * (1.00 - 0.19)),
(130, 'REVENUE', 245000.00, CURRENT_DATE - 5, 'Internal core infrastructure support and provisioning service agreements', 245000.00 * (1.00 + 0.19));

-- Populate initial migration system audit logs
INSERT INTO migration_schema.audit_logs (table_name, operation_type, record_id, old_value, new_value, system_info)
VALUES
('departments', 'INSERT', 100, NULL, 'Department record successfully configured: Human Resources', 'Auto-generated on migration initializing sequence'),
('departments', 'INSERT', 110, NULL, 'Department record successfully configured: Research and Deep Learning', 'Auto-generated on migration initializing sequence'),
('employees', 'INSERT', 1000, NULL, 'Employee record successfully populated: Alexander Hamilton', 'Auto-generated on migration initializing sequence'),
('employees', 'INSERT', 1001, NULL, 'Employee record successfully populated: Elizabeth Schuyler', 'Auto-generated on migration initializing sequence');

-- Execute a complex multi-criteria update on employee salaries based on performance and department budget metrics
UPDATE migration_schema.employees
SET salary = (salary * (
    CASE 
        WHEN performance_score = 5 THEN 1.15
        WHEN performance_score = 4 THEN 1.08
        WHEN performance_score = 3 THEN 1.03
        ELSE 1.00
    END
)) + (
    CASE 
        WHEN department_id IN (SELECT department_id FROM migration_schema.departments WHERE budget >= 500000.00) THEN 2500.00
        ELSE 750.00
    END
)
WHERE is_active = TRUE;

-- Update projects to aggregate total actual expenses recorded by their associated departments
UPDATE migration_schema.projects
SET actual_cost = actual_cost + (
    SELECT COALESCE(SUM(fr.amount), 0.00) * 0.15
    FROM migration_schema.financial_records fr
    WHERE fr.department_id IN (
        SELECT d.department_id 
        FROM migration_schema.departments d 
        WHERE d.department_name LIKE '%Research%' OR d.department_name LIKE '%Infrastructure%'
    )
)
WHERE project_status = 'ACTIVE';