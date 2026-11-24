CREATE OR REPLACE FUNCTION public.clean_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'app_writer') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_writer';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_writer';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_writer';
    END IF;
    IF EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'app_reader') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_reader';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_reader';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_reader';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_roles();
DROP FUNCTION public.clean_roles();

DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(18, 4) NOT NULL,
    manager_name VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary_amount NUMERIC(15, 2) NOT NULL,
    bonus_percentage NUMERIC(5, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    performance_score INT,
    notes TEXT,
    FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE CASCADE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_key VARCHAR(15) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    target_end_date DATE,
    actual_end_date DATE,
    estimated_budget NUMERIC(18, 2) NOT NULL,
    current_status VARCHAR(50) DEFAULT 'PLANNING',
    risk_level VARCHAR(20) DEFAULT 'LOW'
);

CREATE TABLE employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    allocated_hours_per_week NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    FOREIGN KEY (employee_id) REFERENCES employees (id) ON DELETE CASCADE,
    FOREIGN KEY (project_id) REFERENCES projects (id) ON DELETE CASCADE
);

CREATE TABLE financial_records (
    id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    record_date DATE NOT NULL,
    amount NUMERIC(18, 2) NOT NULL,
    category VARCHAR(100) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    is_approved BOOLEAN DEFAULT FALSE,
    approver_notes TEXT,
    FOREIGN KEY (department_id) REFERENCES departments (id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_impacted VARCHAR(100) NOT NULL,
    operation_performed VARCHAR(50) NOT NULL,
    impacted_record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    original_data TEXT,
    updated_data TEXT
);

ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);

INSERT INTO departments (department_name, department_code, budget, manager_name, description_text) VALUES
('Executive Leadership', 'EXEC', 1250000.00, 'Jane Doe', 'Strategic guidance and upper management operations.'),
('Human Resources', 'HR', 450000.00, 'John Smith', 'Recruitment, employee relations, and talent retention.'),
('Engineering', 'ENG', 3500000.00, 'Alice Williams', 'Core software development, architecture, and infrastructure management.'),
('Marketing and Sales', 'MKT', 1200000.00, 'Bob Johnson', 'Global outreach campaigns, sales funnels, and customer success management.'),
('Finance and Accounting', 'FIN', 850000.00, 'Charlie Brown', 'Corporate accounting, tax reporting, audit, and payroll oversight.');

INSERT INTO employees (department_id, first_name, last_name, email_address, phone_number, hire_date, job_title, salary_amount, bonus_percentage, middle_name)
SELECT
    d.id,
    'EmpFirst_' || d.department_code || '_' || gs.id,
    'EmpLast_' || gs.id,
    'employee_' || lower(d.department_code) || '_' || gs.id || '@enterprise-db.com',
    '+1-555-01' || lpad((d.id * 10 + gs.id)::text, 2, '0'),
    CAST(CURRENT_DATE - (gs.id * 45 || ' days')::interval AS DATE),
    CASE
        WHEN gs.id = 1 THEN 'Director of ' || d.department_name
        WHEN gs.id % 2 = 0 THEN 'Senior Principal'
        ELSE 'Associate Analyst'
    END,
    d.budget * 0.04 + (gs.id * 1850.50),
    CASE WHEN gs.id % 3 = 0 THEN 12.50 ELSE 4.50 END,
    'M.'
FROM departments d
CROSS JOIN generate_series(1, 6) gs(id);

INSERT INTO projects (project_name, project_key, start_date, target_end_date, estimated_budget, current_status, risk_level, client_name) VALUES
('Project Alpha Initiative', 'PROJ-ALP', '2023-01-15', '2023-12-31', 500000.00, 'ACTIVE', 'MEDIUM', 'Apex Corp'),
('Beta Platform Upgrade', 'PROJ-BET', '2023-03-01', '2024-06-30', 1200000.00, 'ACTIVE', 'HIGH', 'Global Logistics Ltd'),
('Gamma Marketing Campaign', 'PROJ-GAM', '2023-06-01', '2023-11-30', 150000.00, 'COMPLETED', 'LOW', 'Internal Initiatives'),
('Delta Security Audit', 'PROJ-DEL', '2023-09-01', '2023-10-31', 75000.00, 'COMPLETED', 'LOW', 'Internal Security'),
('Epsilon Data Warehouse', 'PROJ-EPS', '2024-01-01', '2024-12-31', 850000.00, 'PLANNING', 'HIGH', 'Finance Department');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT
    e.id,
    p.id,
    CASE
        WHEN e.job_title LIKE 'Director%' THEN 'Project Sponsor'
        WHEN e.job_title LIKE 'Senior%' THEN 'Technical Lead'
        ELSE 'Developer Consultant'
    END,
    CASE
        WHEN e.job_title LIKE 'Director%' THEN 8.00
        WHEN e.job_title LIKE 'Senior%' THEN 32.50
        ELSE 40.00
    END
FROM employees e
CROSS JOIN projects p
WHERE (e.department_id = 3 AND p.project_key IN ('PROJ-BET', 'PROJ-EPS'))
   OR (e.department_id = 4 AND p.project_key = 'PROJ-GAM')
   OR (e.department_id = 5 AND p.project_key = 'PROJ-DEL')
   OR (e.job_title LIKE 'Director%');

INSERT INTO financial_records (department_id, record_date, amount, category, payment_method, is_approved, approver_notes)
SELECT
    d.id,
    CAST(CURRENT_DATE - (gs.id * 18 || ' days')::interval AS DATE),
    (gs.id * 3200.50) + 150.00,
    CASE
        WHEN gs.id % 4 = 0 THEN 'Infrastructure Procurement'
        WHEN gs.id % 4 = 1 THEN 'SaaS Licences'
        WHEN gs.id % 4 = 2 THEN 'Professional Advisory Services'
        ELSE 'Internal Travel Expenses'
    END,
    CASE
        WHEN gs.id % 2 = 0 THEN 'Corporate Multi-currency Card'
        ELSE 'ACH Bank Settlement'
    END,
    CASE
        WHEN gs.id % 6 = 0 THEN FALSE
        ELSE TRUE
    END,
    CASE
        WHEN gs.id % 6 = 0 THEN 'Flagged for missing compliance receipt. Required prior to final ledger integration.'
        ELSE 'Approved automatically via organizational unit policy integration engine'
    END
FROM departments d
CROSS JOIN generate_series(1, 8) gs(id);

INSERT INTO audit_logs (table_impacted, operation_performed, impacted_record_id, original_data, updated_data)
SELECT
    'departments',
    'INSERT_SEED',
    d.id,
    'NONE',
    'NAME: ' || d.department_name || ' | CODE: ' || d.department_code || ' | BUDGET: ' || d.budget::text
FROM departments d;

GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT SELECT ON departments TO app_reader;
GRANT SELECT ON employees TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON employee_projects TO app_reader;
GRANT SELECT ON financial_records TO app_reader;
GRANT SELECT ON audit_logs TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON financial_records TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_writer;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE departments_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE employees_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE financial_records_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_id_seq TO app_writer;