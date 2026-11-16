DROP VIEW IF EXISTS financial_summary_report;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS financial_ledgers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;

ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS fk_department_manager;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS regions;
DROP TABLE IF EXISTS companies;

DROP USER IF EXISTS app_analyst;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;

CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    tax_identifier VARCHAR(50) UNIQUE NOT NULL,
    incorporation_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE regions (
    region_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id) ON DELETE CASCADE,
    region_name VARCHAR(100) NOT NULL,
    country_code VARCHAR(3) NOT NULL,
    timezone VARCHAR(50) DEFAULT 'UTC',
    is_operational BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    region_id INTEGER REFERENCES regions(region_id) ON DELETE CASCADE,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(12, 2) NOT NULL,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    identity_card_number VARCHAR(100) DEFAULT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    performance_score INTEGER,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    CONSTRAINT chk_performance_score CHECK (performance_score >= 1 AND performance_score <= 5),
    CONSTRAINT chk_employee_salary CHECK (salary > 0.00)
);

ALTER TABLE departments ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id) ON DELETE CASCADE;

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    project_name VARCHAR(150) NOT NULL,
    budget NUMERIC(12, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    is_critical BOOLEAN DEFAULT FALSE,
    CONSTRAINT chk_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_role VARCHAR(100) NOT NULL,
    hours_per_week NUMERIC(4, 2) NOT NULL,
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_hours CHECK (hours_per_week > 0.0 AND hours_per_week <= 168.0)
);

CREATE TABLE financial_ledgers (
    ledger_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    transaction_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC(15, 2) NOT NULL,
    entry_type VARCHAR(10) NOT NULL,
    description TEXT,
    CONSTRAINT chk_entry_type CHECK (entry_type IN ('DEBIT', 'CREDIT'))
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    acted_by VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_state TEXT,
    new_state TEXT
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    reviewer_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    review_date DATE NOT NULL,
    technical_score INTEGER,
    communication_score INTEGER,
    reliability_score INTEGER,
    overall_feedback TEXT,
    CONSTRAINT chk_tech_score CHECK (technical_score >= 1 AND technical_score <= 10),
    CONSTRAINT chk_comm_score CHECK (communication_score >= 1 AND communication_score <= 10),
    CONSTRAINT chk_rel_score CHECK (reliability_score >= 1 AND reliability_score <= 10)
);

INSERT INTO companies (company_name, tax_identifier, incorporation_date, is_active, annual_revenue)
VALUES
('Global Tech Corp', 'TX-99281-X', '2010-05-15', TRUE, 45000000.00),
('Apex Systems LLC', 'TX-11822-Y', '2015-11-01', TRUE, 12500000.00),
('Quantum Solutions', 'TX-55431-Z', '2018-02-28', TRUE, 8200000.00);

INSERT INTO regions (company_id, region_name, country_code, timezone, is_operational)
SELECT
    company_id,
    CASE
        WHEN company_name = 'Global Tech Corp' THEN 'North America'
        WHEN company_name = 'Apex Systems LLC' THEN 'Europe'
        ELSE 'Asia Pacific'
    END,
    CASE
        WHEN company_name = 'Global Tech Corp' THEN 'USA'
        WHEN company_name = 'Apex Systems LLC' THEN 'DEU'
        ELSE 'SGP'
    END,
    CASE
        WHEN company_name = 'Global Tech Corp' THEN 'EST'
        WHEN company_name = 'Apex Systems LLC' THEN 'CET'
        ELSE 'SST'
    END,
    TRUE
FROM companies;

INSERT INTO departments (region_id, department_name, budget, manager_id, is_active, description)
SELECT
    region_id,
    CASE
        WHEN country_code = 'USA' THEN 'Research and Development'
        WHEN country_code = 'DEU' THEN 'European Sales'
        ELSE 'APAC Operations'
    END,
    CASE
        WHEN country_code = 'USA' THEN 5000000.00
        WHEN country_code = 'DEU' THEN 3000000.00
        ELSE 2000000.00
    END,
    NULL,
    TRUE,
    'Primary operational department for the ' || region_name || ' region.'
FROM regions;

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score, status)
SELECT
    department_id,
    'John',
    'Doe',
    'john.doe@' || LOWER(REPLACE(department_name, ' ', '')) || '.com',
    '2020-01-15',
    85000.00,
    4,
    'ACTIVE'
FROM departments WHERE department_name LIKE '%Research%';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score, status)
SELECT
    department_id,
    'Alice',
    'Smith',
    'alice.smith@' || LOWER(REPLACE(department_name, ' ', '')) || '.com',
    '2021-03-22',
    92000.00,
    5,
    'ACTIVE'
FROM departments WHERE department_name LIKE '%European%';

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_score, status)
SELECT
    department_id,
    'Bob',
    'Tan',
    'bob.tan@' || LOWER(REPLACE(department_name, ' ', '')) || '.com',
    '2019-11-01',
    78000.00,
    3,
    'ACTIVE'
FROM departments WHERE department_name LIKE '%APAC%';

UPDATE departments d
SET manager_id = (
    SELECT employee_id
    FROM employees e
    WHERE e.department_id = d.department_id
    LIMIT 1
);

INSERT INTO projects (department_id, project_name, budget, start_date, end_date, is_critical)
SELECT
    department_id,
    'Project ' || UPPER(SUBSTRING(department_name FROM 1 FOR 4)) || ' Alpha',
    budget * 0.4,
    '2023-01-01',
    '2024-12-31',
    TRUE
FROM departments;

INSERT INTO employee_projects (employee_id, project_id, assigned_role, hours_per_week, assignment_date)
SELECT
    e.employee_id,
    p.project_id,
    'Lead Architect',
    40.0,
    CURRENT_DATE - INTERVAL '180 days'
FROM employees e
JOIN projects p ON e.department_id = p.department_id;

INSERT INTO financial_ledgers (project_id, transaction_date, amount, entry_type, description)
SELECT
    project_id,
    CURRENT_TIMESTAMP - INTERVAL '30 days',
    budget * 0.1,
    'DEBIT',
    'Initial tooling allocation for project ' || project_name
FROM projects;

INSERT INTO audit_logs (acted_by, action_type, target_table, timestamp, old_state, new_state)
SELECT
    'SYSTEM',
    'INITIALIZATION',
    'companies',
    CURRENT_TIMESTAMP,
    NULL,
    'Initialized company: ' || company_name || ' with revenue ' || CAST(annual_revenue AS VARCHAR)
FROM companies;

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, technical_score, communication_score, reliability_score, overall_feedback)
SELECT
    e.employee_id,
    d.manager_id,
    CURRENT_DATE,
    CASE WHEN e.performance_score = 5 THEN 10 WHEN e.performance_score = 4 THEN 8 ELSE 6 END,
    CASE WHEN e.performance_score = 5 THEN 9 WHEN e.performance_score = 4 THEN 8 ELSE 7 END,
    CASE WHEN e.performance_score = 5 THEN 10 WHEN e.performance_score = 4 THEN 7 ELSE 5 END,
    'Overall evaluation for ' || e.first_name || ' ' || e.last_name || ' based on recent project achievements.'
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.manager_id IS NOT NULL AND e.employee_id <> d.manager_id;

CREATE OR REPLACE VIEW financial_summary_report AS
SELECT
    c.company_name,
    r.region_name,
    d.department_name,
    COUNT(DISTINCT e.employee_id) AS total_employees,
    SUM(DISTINCT e.salary) AS total_salary_expenditure,
    COUNT(DISTINCT p.project_id) AS active_projects,
    SUM(p.budget) AS total_project_budgets,
    COALESCE(SUM(fl.amount) FILTER (WHERE fl.entry_type = 'DEBIT'), 0.00) AS total_debits,
    COALESCE(SUM(fl.amount) FILTER (WHERE fl.entry_type = 'CREDIT'), 0.00) AS total_credits
FROM companies c
JOIN regions r ON c.company_id = r.company_id
JOIN departments d ON r.region_id = d.region_id
LEFT JOIN employees e ON d.department_id = e.department_id
LEFT JOIN projects p ON d.department_id = p.department_id
LEFT JOIN financial_ledgers fl ON p.project_id = fl.project_id
GROUP BY c.company_name, r.region_name, d.department_name;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_analyst;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_developer;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_reporter;

GRANT SELECT ON companies TO app_reporter;
GRANT SELECT ON regions TO app_reporter;
GRANT SELECT ON departments TO app_reporter;
GRANT SELECT ON employees TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON financial_summary_report TO app_reporter;

GRANT SELECT, INSERT, UPDATE ON companies TO app_developer;
GRANT SELECT, INSERT, UPDATE ON regions TO app_developer;
GRANT SELECT, INSERT, UPDATE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON financial_ledgers TO app_developer;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_developer;
GRANT SELECT, INSERT, UPDATE ON performance_reviews TO app_developer;

GRANT SELECT ON employees TO app_analyst;
GRANT SELECT, UPDATE ON financial_ledgers TO app_analyst;
GRANT SELECT ON projects TO app_analyst;
GRANT SELECT ON financial_summary_report TO app_analyst;