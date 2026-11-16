DROP USER IF EXISTS migration_admin;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS data_analyst;
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_category VARCHAR(64) NOT NULL,
    event_severity VARCHAR(16) CHECK (event_severity IN ('INFO', 'WARN', 'ERROR', 'FATAL')),
    actor_username VARCHAR(128) NOT NULL,
    event_description TEXT NOT NULL
);

DROP TABLE IF EXISTS regions CASCADE;
CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    region_code VARCHAR(8) UNIQUE NOT NULL,
    region_name VARCHAR(128) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    region_id INT REFERENCES regions(region_id),
    department_code VARCHAR(16) UNIQUE NOT NULL,
    department_name VARCHAR(128) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    metadata JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    national_id_hash VARCHAR(64) UNIQUE NOT NULL,
    first_name VARCHAR(64) NOT NULL,
    last_name VARCHAR(64) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    employment_status VARCHAR(32) DEFAULT 'PROBATION',
    skills TEXT[],
    biography TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    project_code VARCHAR(32) UNIQUE NOT NULL,
    project_name VARCHAR(256) NOT NULL,
    priority_level INT DEFAULT 3,
    start_date DATE,
    target_end_date DATE,
    actual_end_date DATE,
    project_status VARCHAR(32) DEFAULT 'PLANNING',
    allocated_resources BYTEA,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS project_assignments CASCADE;
CREATE TABLE project_assignments (
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id BIGINT REFERENCES employees(employee_id),
    role_in_project VARCHAR(64) NOT NULL,
    assigned_hours_weekly INT DEFAULT 40,
    hourly_billing_rate NUMERIC(8, 2) NOT NULL,
    is_lead BOOLEAN DEFAULT FALSE,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_project_employee UNIQUE (project_id, employee_id)
);

DROP TABLE IF EXISTS time_sheets CASCADE;
CREATE TABLE time_sheets (
    timesheet_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(4, 2) NOT NULL,
    overtime_hours NUMERIC(4, 2) DEFAULT 0.00,
    task_description TEXT,
    approval_status VARCHAR(32) DEFAULT 'PENDING',
    submitted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS client_accounts CASCADE;
CREATE TABLE client_accounts (
    client_id SERIAL PRIMARY KEY,
    account_number VARCHAR(32) UNIQUE NOT NULL,
    company_name VARCHAR(256) NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    credit_limit NUMERIC(14, 2) DEFAULT 10000.00,
    account_tier VARCHAR(16) DEFAULT 'STANDARD',
    contract_start DATE,
    contract_end DATE,
    is_verified BOOLEAN DEFAULT FALSE,
    settings JSON DEFAULT '{}'::json,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS transactions CASCADE;
CREATE TABLE transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    client_id INT REFERENCES client_accounts(client_id),
    project_id INT REFERENCES projects(project_id),
    transaction_uuid UUID UNIQUE NOT NULL,
    amount NUMERIC(15, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    currency_code CHAR(3) DEFAULT 'USD',
    transaction_type VARCHAR(32) NOT NULL,
    processor_response TEXT,
    processed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS system_configurations CASCADE;
CREATE TABLE system_configurations (
    config_key VARCHAR(128) PRIMARY KEY,
    config_value TEXT NOT NULL,
    description TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE,
    updated_by VARCHAR(128),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO regions (region_code, region_name) VALUES 
('NA', 'North America'),
('EU', 'Europe'),
('APAC', 'Asia Pacific');

INSERT INTO departments (region_id, department_code, department_name, budget, metadata) VALUES 
(1, 'ENG-NA', 'Engineering North America', 1500000.00, '{"location": "San Francisco", "tier": "primary"}'::json),
(2, 'SALES-EU', 'Sales Europe', 800000.00, '{"location": "London", "tier": "secondary"}'::json),
(3, 'HR-APAC', 'Human Resources APAC', 300000.00, '{"location": "Singapore", "tier": "support"}'::json);

INSERT INTO employees (department_id, national_id_hash, first_name, last_name, email, hire_date, salary, employment_status, skills, biography) VALUES 
(1, 'hash_abc123', 'John', 'Doe', 'john.doe@enterprise.internal', '2021-03-15', 120000.00, 'ACTIVE', ARRAY['Java', 'PostgreSQL', 'Docker'], 'Senior backend developer with a passion for high-performance systems and database optimization architectures.'),
(1, 'hash_def456', 'Jane', 'Smith', 'jane.smith@enterprise.internal', '2022-06-01', 135000.00, 'ACTIVE', ARRAY['Python', 'Kubernetes', 'AWS'], 'Cloud infrastructure specialist focusing on automated scaling and secure microservices deployments.'),
(2, 'hash_ghi789', 'Alice', 'Johnson', 'alice.johnson@enterprise.internal', '2020-01-10', 95000.00, 'ACTIVE', ARRAY['B2B Sales', 'Negotiation', 'CRM'], 'Dedicated sales professional with an extensive track record in closing enterprise accounts across Western Europe.');

INSERT INTO projects (department_id, project_code, project_name, priority_level, start_date, target_end_date, project_status) VALUES 
(1, 'PRJ-001', 'Core Migration Engine', 1, '2023-01-01', '2023-12-31', 'IN_PROGRESS'),
(1, 'PRJ-002', 'Data Lake Integration', 2, '2023-05-15', '2024-06-30', 'PLANNING'),
(2, 'PRJ-003', 'European Expansion Campaign', 1, '2023-03-01', '2023-11-30', 'IN_PROGRESS');

INSERT INTO project_assignments (project_id, employee_id, role_in_project, assigned_hours_weekly, hourly_billing_rate, is_lead) VALUES 
(1, 1, 'Lead Architect', 40, 150.00, TRUE),
(1, 2, 'DevOps Engineer', 30, 140.00, FALSE),
(3, 3, 'Sales Lead', 40, 110.00, TRUE);

INSERT INTO time_sheets (employee_id, project_id, work_date, hours_worked, overtime_hours, task_description, approval_status) VALUES 
(1, 1, '2023-10-01', 8.00, 1.50, 'Refactored complex database migration procedures and constraints.', 'APPROVED'),
(2, 1, '2023-10-01', 8.00, 0.00, 'Configured deployment pipelines for staging environments.', 'APPROVED'),
(3, 3, '2023-10-01', 7.50, 0.50, 'Client meetings regarding contract extensions in London.', 'PENDING');

INSERT INTO client_accounts (account_number, company_name, contact_email, credit_limit, account_tier, contract_start, contract_end, is_verified, settings) VALUES 
('ACC-9901', 'Acme Corporation', 'billing@acmecorp.com', 50000.00, 'ENTERPRISE', '2022-01-01', '2024-12-31', TRUE, '{"auto_renew": true, "billing_cycle": "monthly"}'::json),
('ACC-9902', 'Globex Industries', 'accounts@globex.test', 25000.00, 'STANDARD', '2023-06-01', '2024-06-01', TRUE, '{"auto_renew": false, "billing_cycle": "annual"}'::json);

INSERT INTO transactions (client_id, project_id, transaction_uuid, amount, tax_amount, currency_code, transaction_type, processor_response) VALUES 
(1, 1, 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 12500.00, 1250.00, 'USD', 'PAYMENT', 'APPROVED: TX-988371'),
(2, 3, 'b1eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 8400.00, 840.00, 'EUR', 'PAYMENT', 'APPROVED: TX-988372');

INSERT INTO system_configurations (config_key, config_value, description, is_encrypted, updated_by) VALUES 
('maintenance_mode', 'false', 'Global flag to toggle maintenance mode for routine system updates.', FALSE, 'migration_admin'),
('max_connection_pool', '100', 'Maximum allowed active database connections per pool worker.', FALSE, 'migration_admin'),
('encryption_salt_key', 'super_secret_salt_value_xyz', 'Primary internal salt used for cryptographic data obfuscation layers.', TRUE, 'migration_admin');

UPDATE employees SET salary = salary * 1.05 WHERE employment_status = 'ACTIVE';

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_transactions_client ON transactions(client_id);
CREATE INDEX idx_timesheets_date ON time_sheets(work_date);

SELECT count(*) FROM employees;
SELECT sum(budget) FROM departments;
SELECT avg(salary) FROM employees WHERE employment_status = 'ACTIVE'