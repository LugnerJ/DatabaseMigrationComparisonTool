DROP DATABASE IF EXISTS enterprise_db;
CREATE DATABASE enterprise_db;

DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(128) NOT NULL,
    action_type VARCHAR(64) NOT NULL,
    details TEXT,
    severity_level INT CHECK (severity_level BETWEEN 1 AND 5)
);

DROP TABLE IF EXISTS company_regions CASCADE;
CREATE TABLE company_regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(10) UNIQUE NOT NULL,
    region_name VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS business_units CASCADE;
CREATE TABLE business_units (
    unit_id SERIAL PRIMARY KEY,
    region_id INT REFERENCES company_regions(region_id),
    unit_code VARCHAR(20) UNIQUE NOT NULL,
    unit_name VARCHAR(150) NOT NULL,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    established_date DATE NOT NULL
);

DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    unit_id INT REFERENCES business_units(unit_id),
    first_name VARCHAR(64) NOT NULL,
    last_name VARCHAR(64) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_rating INT DEFAULT 3,
    employment_status VARCHAR(32) DEFAULT 'FULL_TIME',
    metadata JSON DEFAULT '{}'::json
);

DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    unit_id INT REFERENCES business_units(unit_id),
    project_code VARCHAR(32) UNIQUE NOT NULL,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(14, 2) DEFAULT 0.00,
    current_phase VARCHAR(50) DEFAULT 'PLANNING'
);

DROP TABLE IF EXISTS project_assignments CASCADE;
CREATE TABLE project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT REFERENCES projects(project_id),
    employee_id BIGINT REFERENCES employees(employee_id),
    assigned_role VARCHAR(64) NOT NULL,
    allocation_percentage INT DEFAULT 100,
    joined_date DATE NOT NULL,
    CONSTRAINT unique_employee_project UNIQUE (project_id, employee_id)
);

DROP TABLE IF EXISTS client_accounts CASCADE;
CREATE TABLE client_accounts (
    client_id BIGSERIAL PRIMARY KEY,
    account_manager_id BIGINT REFERENCES employees(employee_id),
    company_name VARCHAR(255) NOT NULL,
    industry_sector VARCHAR(100) NOT NULL,
    annual_revenue NUMERIC(16, 2) DEFAULT 0.00,
    contract_start DATE NOT NULL,
    account_status VARCHAR(32) DEFAULT 'PROSPECT'
);

DROP TABLE IF EXISTS financial_transactions CASCADE;
CREATE TABLE financial_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    client_id BIGINT REFERENCES client_accounts(client_id),
    project_id BIGINT REFERENCES projects(project_id),
    transaction_amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(32) NOT NULL,
    transaction_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    reference_number VARCHAR(128) UNIQUE NOT NULL,
    cleared_status BOOLEAN DEFAULT FALSE
);

DROP TABLE IF EXISTS system_configurations CASCADE;
CREATE TABLE system_configurations (
    config_id SERIAL PRIMARY KEY,
    config_key VARCHAR(128) UNIQUE NOT NULL,
    config_value TEXT NOT NULL,
    description TEXT,
    last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    modified_by VARCHAR(128) NOT NULL
);

INSERT INTO company_regions (region_code, region_name) VALUES 
('NAM', 'North America'),
('EMEA', 'Europe, Middle East and Africa'),
('APAC', 'Asia-Pacific'),
('LATAM', 'Latin America');

INSERT INTO business_units (region_id, unit_code, unit_name, budget_allocation, established_date) VALUES 
(1, 'NAM-ENG-01', 'North America Engineering', 5500000.00, '2015-01-10'),
(1, 'NAM-SAL-01', 'North America Sales', 3200000.00, '2016-05-20'),
(2, 'EMEA-OPS-01', 'EMEA Operations', 4100000.00, '2017-03-15'),
(3, 'APAC-RD-01', 'Asia-Pacific Research and Development', 6000000.00, '2018-08-01');

INSERT INTO employees (unit_id, first_name, last_name, email, hire_date, salary, performance_rating, employment_status, metadata) VALUES 
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '2019-02-15', 125000.00, 5, 'FULL_TIME', '{"department": "Core", "remote": true}'),
(1, 'Bob', 'Johnson', 'bob.johnson@enterprise.com', '2020-06-01', 95000.00, 4, 'FULL_TIME', '{"department": "Core", "remote": false}'),
(2, 'Charlie', 'Brown', 'charlie.brown@enterprise.com', '2021-01-15', 110000.00, 4, 'FULL_TIME', '{"department": "Enterprise", "remote": true}'),
(3, 'Diana', 'Prince', 'diana.prince@enterprise.com', '2018-11-20', 145000.00, 5, 'CONTRACT', '{"department": "Logistics", "remote": false}'),
(4, 'Ethan', 'Hunt', 'ethan.hunt@enterprise.com', '2022-03-10', 130000.00, 3, 'FULL_TIME', '{"department": "Innovation", "remote": true}');

INSERT INTO projects (unit_id, project_code, project_title, start_date, end_date, estimated_cost, current_phase) VALUES 
(1, 'PROJ-NAM-001', 'Cloud Infrastructure Migration', '2023-01-01', '2024-12-31', 1200000.00, 'EXECUTION'),
(2, 'PROJ-NAM-002', 'Global Sales Pipeline Automation', '2023-03-15', '2023-11-30', 450000.00, 'CLOSING'),
(3, 'PROJ-EMEA-003', 'Supply Chain Optimization', '2023-06-01', '2025-06-01', 850000.00, 'PLANNING'),
(4, 'PROJ-APAC-004', 'Next-Gen AI Core', '2023-09-01', '2026-01-01', 3000000.00, 'RESEARCH');

INSERT INTO project_assignments (project_id, employee_id, assigned_role, allocation_percentage, joined_date) VALUES 
(1, 1, 'Lead Architect', 100, '2023-01-01'),
(1, 2, 'Software Engineer', 80, '2023-02-01'),
(2, 3, 'Account Executive', 100, '2023-03-15'),
(3, 4, 'Operations Lead', 50, '2023-06-01'),
(4, 5, 'AI Researcher', 100, '2023-09-01');

INSERT INTO client_accounts (account_manager_id, company_name, industry_sector, annual_revenue, contract_start, account_status) VALUES 
(3, 'Acme Corporation', 'Manufacturing', 45000000.00, '2021-04-01', 'ACTIVE'),
(3, 'Globex Corporation', 'Technology', 120000000.00, '2022-07-15', 'ACTIVE'),
(1, 'Initech', 'Software', 15000000.00, '2023-01-10', 'ACTIVE');

INSERT INTO financial_transactions (client_id, project_id, transaction_amount, transaction_type, reference_number, cleared_status) VALUES 
(1, 1, 150000.00, 'INVOICE', 'INV-2023-001', TRUE),
(2, 2, 75000.00, 'PAYMENT', 'PAY-2023-002', TRUE),
(3, 4, 300000.00, 'ADVANCE', 'ADV-2023-003', FALSE);

INSERT INTO system_configurations (config_key, config_value, description, modified_by) VALUES 
('MAINTENANCE_MODE', 'false', 'Indicates if system is under maintenance', 'admin_system'),
('SESSION_TIMEOUT_MINUTES', '30', 'Timeout threshold for user sessions', 'admin_security'),
('DEFAULT_CURRENCY', 'USD', 'Default system transaction currency', 'admin_finance');

INSERT INTO audit_log (actor_name, action_type, details, severity_level) VALUES 
('migration_admin', 'SCHEMA_CREATION', 'Successfully created base tables and inserted initial data.', 1),
('migration_admin', 'CONFIG_LOAD', 'Loaded default system configurations.', 1);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(64);
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_contact VARCHAR(128);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_assessment_score INT;

UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 1;
UPDATE employees SET middle_name = 'Lee' WHERE employee_id = 2;
UPDATE employees SET middle_name = 'A.' WHERE employee_id = 3;
UPDATE employees SET emergency_contact = 'John Doe Sr.' WHERE employee_id = 1;
UPDATE projects SET risk_assessment_score = 3 WHERE project_id = 1;
UPDATE projects SET risk_assessment_score = 2 WHERE project_id = 2;

DROP VIEW IF EXISTS v_employee_summary;
CREATE VIEW v_employee_summary AS 
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    e.email,
    bu.unit_name,
    cr.region_name,
    e.salary,
    e.hire_date
FROM employees e
JOIN business_units bu ON e.unit_id = bu.unit_id
JOIN company_regions cr ON bu.region_id = cr.region_id;

DROP VIEW IF EXISTS v_project_status_overview;
CREATE VIEW v_project_status_overview AS
SELECT 
    p.project_id,
    p.project_code,
    p.project_title,
    p.current_phase,
    p.estimated_cost,
    bu.unit_name,
    COUNT(pa.employee_id) AS assigned_employee_count
FROM projects p
JOIN business_units bu ON p.unit_id = bu.unit_id
LEFT JOIN project_assignments pa ON p.project_id = pa.project_id
GROUP BY p.project_id, p.project_code, p.project_title, p.current_phase, p.estimated_cost, bu.unit_name;

GRANT SELECT ON v_employee_summary TO data_analyst;
GRANT SELECT ON v_project_status_overview TO data_analyst;

INSERT INTO audit_log (actor_name, action_type, details, severity_level) VALUES 
('migration_admin', 'MIGRATION_COMPLETE', 'All migration steps successfully executed.', 1)