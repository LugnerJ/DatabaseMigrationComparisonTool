-- ============================================================================
-- MIGRATION SCRIPT: CORPORATE HUMAN RESOURCES AND DATABASE INFRASTRUCTURE
-- Target Engine: PostgreSQL 16
-- Description: Re-architecting departmental and architectural tracking schemas,
--              provisioning users with secure credentials, setting up isolation
--              privileges, and establishing full structural tracking capabilities.
-- ============================================================================

-- Drop existing relational components to avoid collision vectors
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- Drop existing user access structures
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

-- Create secure operations actors
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Table 1: Departments tracking cost-centers, status, and aggregate budgets
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center_code VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Table 2: Employee records containing personnel metadata, identifiers, and payroll targets
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    base_salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(5, 2) DEFAULT 0.00,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Table 3: Multi-phase active enterprise engineering projects
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Table 4: Project allocations resolving N-to-N relationships with contribution values
CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_assigned VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

-- Table 5: Base remuneration and history records for internal governance audit pipelines
CREATE TABLE salary_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    previous_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    effective_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    approved_by VARCHAR(100) NOT NULL,
    comments TEXT
);

-- Table 6: System modifications ledger for state-tracing and diagnostic evaluations
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_value TEXT,
    new_value TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Insert foundational records: Departments
INSERT INTO departments (department_name, cost_center_code, budget, description)
VALUES 
('Executive Management', 'EXEC-' || LOWER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 4)), 1500000.00, 'Strategic steering and corporate planning department.'),
('Research and Development', 'RND-' || LOWER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 4)), 2800000.00, 'Focus on core product development, innovation, and technical prototypes.'),
('Global Sales and Marketing', 'SALES-' || LOWER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 4)), 1950000.00, 'Outbound sales, digital marketing, partnerships, and customer relations.'),
('Customer Experience and Support', 'CX-' || LOWER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 4)), 850000.00, 'Post-sale client retention, onboarding support, and escalation matrix management.'),
('Human Resources and Culture', 'HR-' || LOWER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 4)), 450000.00, 'Talent acquisition, organizational design, payroll processing, and internal culture initiatives.'),
('Finance and Compliance', 'FIN-' || LOWER(SUBSTRING(MD5(RANDOM()::TEXT) FROM 1 FOR 4)), 600000.00, 'Tax optimization, accounting audits, compliance checks, and investor reporting.');

-- Insert foundational records: Employees
INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, base_salary, commission_pct, status, notes)
VALUES
(
    (SELECT department_id FROM departments WHERE department_name = 'Executive Management'), 
    'Jonathan', 
    'Halsey', 
    'jonathan.halsey@enterprise-corp.com', 
    '+1-555-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 
    DATE '2018-01-15', 
    'Chief Executive Officer', 
    320000.00, 
    15.50, 
    'ACTIVE', 
    'Primary shareholder and corporate visionary. Base contract signed in ' || TO_CHAR(DATE '2018-01-15', 'YYYY')
),
(
    (SELECT department_id FROM departments WHERE department_name = 'Executive Management'), 
    'Eleanor', 
    'Vance', 
    'eleanor.vance@enterprise-corp.com', 
    '+1-555-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 
    DATE '2018-03-01', 
    'Chief Financial Officer', 
    245000.00, 
    8.25, 
    'ACTIVE', 
    'Oversees fiscal strategy. Prior experience in Tier-1 investment banking.'
),
(
    (SELECT department_id FROM departments WHERE department_name = 'Research and Development'), 
    'Marcus', 
    'Aurelius', 
    'marcus.aurelius@enterprise-corp.com', 
    '+1-555-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 
    DATE '2019-06-10', 
    'Principal Research Scientist', 
    185000.00, 
    5.00, 
    'ACTIVE', 
    'Lead researcher for Project Quantum. Author of multiple published whitepapers.'
),
(
    (SELECT department_id FROM departments WHERE department_name = 'Research and Development'), 
    'Ada', 
    'Lovelace', 
    'ada.lovelace@enterprise-corp.com', 
    '+1-555-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 
    DATE '2020-02-15', 
    'Senior Software Architect', 
    165000.00, 
    4.50, 
    'ACTIVE', 
    'System architect specializing in distributed computing frameworks and database optimizations.'
),
(
    (SELECT department_id FROM departments WHERE department_name = 'Global Sales and Marketing'), 
    'David', 
    'Ogilvy', 
    'david.ogilvy@enterprise-corp.com', 
    '+1-555-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 
    DATE '2021-08-01', 
    'VP of Enterprise Sales', 
    140000.00, 
    20.00, 
    'ACTIVE', 
    'Manages North American enterprise pipelines. Commission rate adjusts based on quarterly goals.'
),
(
    (SELECT department_id FROM departments WHERE department_name = 'Global Sales and Marketing'), 
    'Sarah', 
    'Bernhardt', 
    'sarah.bernhardt@enterprise-corp.com', 
    '+1-555-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 
    DATE '2022-11-20', 
    'Marketing Director', 
    115000.00, 
    10.00, 
    'ACTIVE', 
    'Acquisitions and retention driver. Coordinates global campaigns across three active channels.'
),
(
    (SELECT department_id FROM departments WHERE department_name = 'Customer Experience and Support'), 
    'Florence', 
    'Nightingale', 
    'florence.nightingale@enterprise-corp.com', 
    '+1-555-' || LPAD(FLOOR(RANDOM() * 10000)::TEXT, 4, '0'), 
    DATE '2021-05-12', 
    'Customer Success Manager', 
    95000.00, 
    0.00, 
    'ACTIVE', 
    'Maintains standard SLAs across Tier-1 enterprise customers.'
);

-- Insert foundational records: Projects
INSERT INTO projects (project_name, start_date, end_date, estimated_budget, actual_cost, project_status)
VALUES 
('Project Helios - Solar Array Integration', DATE '2023-01-10', DATE '2024-06-30', 500000.00, 485000.00, 'COMPLETED'),
('Project Quantum - Distributed Database Architecture', DATE '2023-07-01', NULL, 1200000.00, 450000.00, 'ACTIVE'),
('Project Horizon - Global Marketing Campaign', DATE '2024-02-01', DATE '2024-12-31', 350000.00, 120000.00, 'ACTIVE'),
('Project Polaris - Compliance Automation Engine', DATE '2024-05-15', NULL, 280000.00, 15000.00, 'PLANNING');

-- Insert relational allocations: Employee Projects
INSERT INTO employee_projects (employee_id, project_id, role_assigned, allocation_percentage, assigned_date)
VALUES 
(
    (SELECT employee_id FROM employees WHERE email = 'marcus.aurelius@enterprise-corp.com'),
    (SELECT project_id FROM projects WHERE project_name = 'Project Quantum - Distributed Database Architecture'),
    'Technical Lead Researcher',
    80.00,
    DATE '2023-07-01'
),
(
    (SELECT employee_id FROM employees WHERE email = 'ada.lovelace@enterprise-corp.com'),
    (SELECT project_id FROM projects WHERE project_name = 'Project Quantum - Distributed Database Architecture'),
    'Lead Systems Architect',
    100.00,
    DATE '2023-07-01'
),
(
    (SELECT employee_id FROM employees WHERE email = 'sarah.bernhardt@enterprise-corp.com'),
    (SELECT project_id FROM projects WHERE project_name = 'Project Horizon - Global Marketing Campaign'),
    'Campaign Coordinator',
    50.00,
    DATE '2024-02-01'
),
(
    (SELECT employee_id FROM employees WHERE email = 'david.ogilvy@enterprise-corp.com'),
    (SELECT project_id FROM projects WHERE project_name = 'Project Horizon - Global Marketing Campaign'),
    'Executive Sponsor',
    20.00,
    DATE '2024-02-01'
),
(
    (SELECT employee_id FROM employees WHERE email = 'eleanor.vance@enterprise-corp.com'),
    (SELECT project_id FROM projects WHERE project_name = 'Project Polaris - Compliance Automation Engine'),
    'Financial Auditor',
    30.00,
    DATE '2024-05-15'
);

-- Populate initial Salary History benchmarks
INSERT INTO salary_history (employee_id, previous_salary, new_salary, effective_date, approved_by, comments)
VALUES 
(
    (SELECT employee_id FROM employees WHERE email = 'marcus.aurelius@enterprise-corp.com'),
    170000.00,
    185000.00,
    TIMESTAMP '2023-12-31 23:59:59',
    'Eleanor Vance',
    'Performance adjustment for outstanding contribution to quantum engine prototype.'
),
(
    (SELECT employee_id FROM employees WHERE email = 'ada.lovelace@enterprise-corp.com'),
    155000.00,
    165000.00,
    TIMESTAMP '2023-12-31 23:59:59',
    'Eleanor Vance',
    'Standard annual cost of living adjustment combined with promotions pathing.'
);

-- Execute systemic upgrade calculations on active salaries using math operations
UPDATE employees
SET base_salary = base_salary * (
    CASE 
        WHEN job_title = 'Chief Executive Officer' THEN 1.05
        WHEN job_title = 'Chief Financial Officer' THEN 1.07
        WHEN job_title LIKE '%Senior%' OR job_title LIKE '%Principal%' THEN 1.10
        ELSE 1.04
    END
) + (
    CASE 
        WHEN hire_date < DATE '2020-01-01' THEN 5000.00
        ELSE 1500.00
    END
)
WHERE status = 'ACTIVE';

-- Aggregate and write historical analytics into audit logs
INSERT INTO audit_logs (table_name, operation_type, record_id, old_value, new_value, changed_by)
SELECT 
    'employees'::VARCHAR(100),
    'BULK_UPGRADE'::VARCHAR(20),
    e.employee_id,
    'Old base salary: ' || TO_CHAR(e.base_salary, 'FM999,999.00'),
    'New calculated state base: ' || TO_CHAR(e.base_salary, 'FM999,999.00') || ' | Dept Rank: ' || 
        RANK() OVER(PARTITION BY e.department_id ORDER BY e.base_salary DESC),
    'migration_runner'::VARCHAR(100)
FROM employees e;

-- Change security profiles and execution rules
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

-- Assign app_writer access permissions
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salary_history TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_writer;

-- Assign app_reader access permissions
GRANT SELECT ON TABLE departments TO app_reader;
GRANT SELECT ON TABLE employees TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE employee_projects TO app_reader;
GRANT SELECT ON TABLE salary_history TO app_reader;
GRANT SELECT ON TABLE audit_logs TO app_reader;

-- Grant explicit usage controls on logical ID sequences
GRANT USAGE, SELECT, UPDATE ON SEQUENCE departments_department_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE employees_employee_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_project_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE salary_history_history_id_seq TO app_writer;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO app_writer;