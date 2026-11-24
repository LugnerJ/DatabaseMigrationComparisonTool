DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS asset_compliance_audits;
DROP TABLE IF EXISTS compliance_policies;
DROP TABLE IF EXISTS assets;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE OR REPLACE FUNCTION public.clean_compliance_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'compliance_admin') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM compliance_admin';
        EXECUTE 'DROP ROLE compliance_admin';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'compliance_auditor') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM compliance_auditor';
        EXECUTE 'DROP ROLE compliance_auditor';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'compliance_reader') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM compliance_reader';
        EXECUTE 'DROP ROLE compliance_reader';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_compliance_roles();

DROP FUNCTION public.clean_compliance_roles();

CREATE ROLE compliance_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE compliance_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE compliance_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    cost_center_code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255) NOT NULL,
    serial_number VARCHAR(100) NOT NULL UNIQUE,
    purchase_date DATE NOT NULL,
    purchase_cost NUMERIC(12, 2) NOT NULL,
    current_value NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Active',
    owner_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE compliance_policies (
    policy_id SERIAL PRIMARY KEY,
    policy_name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT NOT NULL,
    severity_level VARCHAR(50) NOT NULL,
    effective_date DATE NOT NULL,
    review_cycle_days INTEGER NOT NULL,
    is_mandatory BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE asset_compliance_audits (
    audit_id SERIAL PRIMARY KEY,
    asset_id INTEGER NOT NULL REFERENCES assets(asset_id) ON DELETE CASCADE,
    policy_id INTEGER NOT NULL REFERENCES compliance_policies(policy_id) ON DELETE CASCADE,
    audit_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    auditor_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    compliance_status VARCHAR(50) NOT NULL,
    remediation_plan TEXT,
    next_audit_date DATE NOT NULL,
    score INTEGER NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_name, budget, cost_center_code) VALUES
('Executive Office', 2500000.00, 'CC-EXEC-01'),
('Engineering and Development', 7500000.00, 'CC-ENG-02'),
('Compliance and Information Security', 1850000.00, 'CC-COMP-03'),
('Operations and Logistics', 3200000.00, 'CC-OPS-04'),
('Information Technology Services', 4100000.00, 'CC-IT-05');

INSERT INTO employees (department_id, first_name, last_name, email, job_title, salary, hire_date) VALUES
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-EXEC-01'), 'Sarah', 'Connor', 'sconnor@enterprise.com', 'Chief Executive Officer', 245000.00, '2015-03-12'),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-COMP-03'), 'John', 'Doe', 'jdoe@enterprise.com', 'Chief Compliance Officer', 185000.00, '2016-06-01'),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-ENG-02'), 'Alice', 'Smith', 'asmith@enterprise.com', 'Lead Systems Engineer', 145000.00, '2018-02-15'),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-IT-05'), 'Bob', 'Johnson', 'bjohnson@enterprise.com', 'IT Security Administrator', 95000.00, '2019-11-10'),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-OPS-04'), 'Charlie', 'Brown', 'cbrown@enterprise.com', 'Operations Infrastructure Manager', 110000.00, '2020-04-22'),
((SELECT department_id FROM departments WHERE cost_center_code = 'CC-COMP-03'), 'Diana', 'Prince', 'dprince@enterprise.com', 'Senior Compliance Auditor', 125000.00, '2017-08-14');

INSERT INTO assets (asset_name, serial_number, purchase_date, purchase_cost, current_value, status, owner_id) VALUES
('Enterprise Core Database Server v2', 'SRV-ENG-100234', '2021-05-10', 45000.00, 32000.00, 'Active', (SELECT employee_id FROM employees WHERE email = 'bjohnson@enterprise.com')),
('Corporate Network Edge Firewalls', 'FW-CORP-98765', '2022-01-15', 18500.00, 15000.00, 'Active', (SELECT employee_id FROM employees WHERE email = 'bjohnson@enterprise.com')),
('Developer Workstation MacBook Pro Max', 'MAC-DEV-88291', '2023-03-01', 3500.00, 3100.00, 'Active', (SELECT employee_id FROM employees WHERE email = 'asmith@enterprise.com')),
('Operations Main Logistics Host', 'SRV-OPS-10928', '2020-11-20', 28000.00, 14000.00, 'Active', (SELECT employee_id FROM employees WHERE email = 'cbrown@enterprise.com')),
('Legacy Internal Reporting Web Server', 'SRV-LEG-77213', '2018-04-05', 15000.00, 1000.00, 'Decommissioned', (SELECT employee_id FROM employees WHERE email = 'bjohnson@enterprise.com'));

INSERT INTO compliance_policies (policy_name, description, severity_level, effective_date, review_cycle_days, is_mandatory) VALUES
('Data Encryption at Rest Standard', 'All enterprise database servers and local drives holding customer PII must be encrypted using AES-256 or higher cryptography.', 'Critical', '2022-01-01', 180, TRUE),
('Bi-Annual Access Control Review', 'User access permissions across active production systems must be reviewed, verified, and certified twice a year.', 'High', '2022-03-15', 90, TRUE),
('Physical Media Disposal and Destruction', 'Corporate hardware containing storage media must be safely degaussed and mechanically shredded upon decommissioning.', 'Medium', '2021-06-01', 360, TRUE),
('Network Edge Perimeter Defense Policy', 'All edge-facing network assets must have active intrusion prevention systems and a strict default deny firewall configuration.', 'Critical', '2022-05-01', 180, TRUE);

INSERT INTO asset_compliance_audits (asset_id, policy_id, audit_date, auditor_id, compliance_status, remediation_plan, next_audit_date, score)
SELECT
    a.asset_id,
    p.policy_id,
    CURRENT_TIMESTAMP - INTERVAL '15 days' * (a.asset_id % 3 + 1),
    (SELECT employee_id FROM employees WHERE email = 'dprince@enterprise.com'),
    CASE
        WHEN a.status = 'Decommissioned' THEN 'Exempt'
        WHEN (a.purchase_cost - a.current_value) > 30000 THEN 'Compliant'
        WHEN a.asset_name LIKE '%MacBook%' THEN 'Compliant'
        ELSE 'Non-Compliant'
    END,
    CASE
        WHEN a.status <> 'Decommissioned' AND (a.purchase_cost - a.current_value) <= 30000 AND a.asset_name NOT LIKE '%MacBook%'
        THEN 'Upgrade system operating firmware, restrict open ports, and apply latest kernel security patches within 14 business days.'
        ELSE NULL
    END,
    CAST(CURRENT_DATE + INTERVAL '1 day' * p.review_cycle_days AS DATE),
    CASE
        WHEN a.status = 'Decommissioned' THEN 100
        WHEN a.asset_name LIKE '%Server%' THEN 95 - (a.asset_id * 2)
        WHEN a.asset_name LIKE '%Firewall%' THEN 100
        ELSE 85
    END
FROM assets a
CROSS JOIN compliance_policies p
WHERE (p.policy_name = 'Data Encryption at Rest Standard' AND a.asset_name LIKE '%Server%')
   OR (p.policy_name = 'Network Edge Perimeter Defense Policy' AND a.asset_name LIKE '%Firewall%')
   OR (p.policy_name = 'Bi-Annual Access Control Review' AND a.asset_name LIKE '%MacBook%')
   OR (p.policy_name = 'Physical Media Disposal and Destruction' AND a.status = 'Decommissioned');

ALTER TABLE departments ADD COLUMN notes TEXT;
ALTER TABLE assets ADD COLUMN last_updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE compliance_policies ADD COLUMN compliance_category VARCHAR(100) DEFAULT 'Information Security';

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO compliance_admin;
GRANT USAGE ON SCHEMA public TO compliance_auditor;
GRANT USAGE ON SCHEMA public TO compliance_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO compliance_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO compliance_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO compliance_auditor;
GRANT INSERT, UPDATE ON asset_compliance_audits TO compliance_auditor;
GRANT INSERT, UPDATE ON audit_logs TO compliance_auditor;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE asset_compliance_audits_audit_id_seq TO compliance_auditor;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO compliance_auditor;

GRANT SELECT ON assets TO compliance_reader;
GRANT SELECT ON compliance_policies TO compliance_reader;
GRANT SELECT ON asset_compliance_audits TO compliance_reader;

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values)
SELECT
    'assets' AS table_name,
    'INITIALIZE' AS operation_type,
    a.asset_id,
    CAST(CONCAT('{"status": "None", "current_value": 0}') AS JSONB) AS old_values,
    CAST(CONCAT('{"status": "', a.status, '", "current_value": ', a.current_value, '}') AS JSONB) AS new_values
FROM assets a;

UPDATE assets
SET current_value = purchase_cost * (
    CASE
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, purchase_date)) >= 5 THEN 0.10
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, purchase_date)) >= 3 THEN 0.40
        WHEN EXTRACT(YEAR FROM AGE(CURRENT_DATE, purchase_date)) >= 1 THEN 0.75
        ELSE 0.95
    END
) - (purchase_cost * 0.01 * EXTRACT(MONTH FROM AGE(CURRENT_DATE, purchase_date)))
WHERE status = 'Active';

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values)
SELECT
    'assets' AS table_name,
    'BATCH_DEPRECIATION' AS operation_type,
    a.asset_id,
    CAST('{"status": "Active"}' AS JSONB) AS old_values,
    CAST(CONCAT('{"status": "Active", "recalculated_value": ', a.current_value, '}') AS JSONB) AS new_values
FROM assets a
WHERE a.status = 'Active';