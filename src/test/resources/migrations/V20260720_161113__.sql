DROP USER IF EXISTS svc_app_read_write;
DROP USER IF EXISTS svc_app_read_only;
DROP USER IF EXISTS svc_migration_admin;

CREATE USER svc_migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER svc_app_read_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER svc_app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS departmental_financial_summaries;
DROP TABLE IF EXISTS payroll_transactions;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS locations;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    building_name VARCHAR(150) NOT NULL,
    street_address VARCHAR(255) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    country_code CHAR(2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_id INTEGER REFERENCES locations(location_id),
    budget NUMERIC(15, 2) NOT NULL,
    cost_center VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(20) DEFAULT 'ACTIVE'
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    expiry_date DATE,
    is_current BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(30) DEFAULT 'PLANNING',
    budget NUMERIC(15, 2) NOT NULL
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    role_in_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE payroll_transactions (
    transaction_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    pay_period_start DATE NOT NULL,
    pay_period_end DATE NOT NULL,
    gross_amount NUMERIC(12, 2) NOT NULL,
    tax_deduction NUMERIC(12, 2) NOT NULL,
    net_amount NUMERIC(12, 2) NOT NULL,
    payment_date DATE NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    transaction_status VARCHAR(30) DEFAULT 'PENDING'
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    logged_table VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departmental_financial_summaries (
    summary_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100) NOT NULL,
    total_employees INTEGER NOT NULL,
    total_monthly_payroll NUMERIC(15, 2) NOT NULL,
    average_salary NUMERIC(15, 2) NOT NULL,
    remaining_budget NUMERIC(15, 2) NOT NULL,
    risk_level VARCHAR(50) NOT NULL,
    calculated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO locations (building_name, street_address, postal_code, city, state_province, country_code, is_active)
VALUES
('HQ Alpha', '123 Enterprise Way', '94016', 'San Francisco', 'California', 'US', TRUE),
('Beta Hub', '456 Innovation Dr', 'V6B 2T4', 'Vancouver', 'British Columbia', 'CA', TRUE),
('Gamma Lab', '789 Research Rd', 'CB4 0WN', 'Cambridge', 'Cambridgeshire', 'GB', TRUE),
('Delta Office', '321 Tech Plaza', '2000', 'Sydney', 'New South Wales', 'AU', FALSE),
('Epsilon Center', '654 Global Blvd', '10115', 'Berlin', 'Berlin', 'DE', TRUE);

INSERT INTO departments (department_name, location_id, budget, cost_center)
SELECT
    d.name,
    l.location_id,
    d.budget,
    d.cost_center
FROM (
    VALUES
    ('Engineering', 'HQ Alpha', 12500000.00, 'CC-ENG-001'),
    ('Research & Development', 'Gamma Lab', 8400000.00, 'CC-RD-002'),
    ('Global Sales', 'Beta Hub', 9500000.00, 'CC-SALES-003'),
    ('Human Resources', 'HQ Alpha', 1500000.00, 'CC-HR-004'),
    ('Technical Support', 'Delta Office', 2000000.00, 'CC-SUPP-005')
) AS d(name, bname, budget, cost_center)
JOIN locations l ON l.building_name = d.bname;

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, manager_id, status)
VALUES
('Alice', 'Smith', 'alice.smith@enterprise.corp', '555-0101', '2019-01-15', 'VP Engineering', 1, NULL, 'ACTIVE'),
('Bob', 'Johnson', 'bob.johnson@enterprise.corp', '555-0102', '2019-03-22', 'Principal Architect', 1, 1, 'ACTIVE'),
('Charlie', 'Brown', 'charlie.brown@enterprise.corp', '555-0103', '2020-05-10', 'Senior Software Engineer', 1, 2, 'ACTIVE'),
('Diana', 'Prince', 'diana.prince@enterprise.corp', '555-0104', '2021-02-01', 'Senior Researcher', 2, NULL, 'ACTIVE'),
('Evan', 'Wright', 'evan.wright@enterprise.corp', '555-0105', '2021-07-19', 'Research Scientist', 2, 4, 'ACTIVE'),
('Fiona', 'Gallagher', 'fiona.gallagher@enterprise.corp', '555-0106', '2020-11-01', 'Regional Sales Director', 3, NULL, 'ACTIVE'),
('George', 'Costanza', 'george.costanza@enterprise.corp', '555-0107', '1998-12-18', 'Assistant to the Regional Manager', 3, 6, 'ACTIVE'),
('Harriet', 'Tubman', 'harriet.tubman@enterprise.corp', '555-0108', '2018-09-01', 'HR Director', 4, NULL, 'ACTIVE'),
('Ian', 'Malcolm', 'ian.malcolm@enterprise.corp', '555-0109', '2022-04-12', 'Chaos Analyst', 2, 4, 'ACTIVE'),
('Julia', 'Roberts', 'julia.roberts@enterprise.corp', '555-0110', '2023-01-10', 'Support Coordinator', 5, NULL, 'ACTIVE');

INSERT INTO salaries (employee_id, base_salary, bonus, effective_date, expiry_date, is_current)
SELECT
    e.employee_id,
    CASE
        WHEN e.job_title LIKE 'VP%' THEN 220000.00
        WHEN e.job_title LIKE 'Principal%' THEN 180000.00
        WHEN e.job_title LIKE 'Senior%' THEN 140000.00
        WHEN e.job_title LIKE '%Director%' THEN 160000.00
        WHEN e.job_title = 'Research Scientist' THEN 115000.00
        WHEN e.job_title = 'Chaos Analyst' THEN 130000.00
        WHEN e.job_title = 'HR Director' THEN 120000.00
        ELSE 80000.00
    END AS base_salary,
    CASE
        WHEN e.job_title LIKE '%Director%' OR e.job_title LIKE 'VP%' THEN 25000.00
        WHEN e.job_title LIKE '%Senior%' OR e.job_title LIKE '%Principal%' THEN 15000.00
        ELSE 5000.00
    END AS bonus,
    e.hire_date,
    NULL,
    TRUE
FROM employees e;

INSERT INTO projects (project_name, description, start_date, end_date, status, budget)
VALUES
('Project Apollo', 'Next-generation cloud architecture engine with zero-trust security', '2022-01-01', '2024-12-31', 'IN_PROGRESS', 5000000.00),
('Project Manhattan', 'Deep learning classification engine for complex unstructured telemetry datasets', '2023-03-15', NULL, 'IN_PROGRESS', 3500000.00),
('Project Overlord', 'Strategic market penetration initiative for enterprise-level logistics customers', '2021-06-01', '2023-06-01', 'COMPLETED', 1200000.00),
('Project Genesis', 'Bootstrap framework for distributed real-time IoT device configuration rules', '2024-02-01', '2025-06-30', 'PLANNING', 850000.00);

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocation_percentage)
SELECT
    e.employee_id,
    p.project_id,
    CASE
        WHEN e.job_title LIKE '%Director%' OR e.job_title LIKE 'VP%' THEN 'Executive Sponsor'
        WHEN e.job_title LIKE '%Principal%' OR e.job_title = 'Senior Researcher' THEN 'Technical Lead'
        ELSE 'Primary Developer'
    END,
    CASE
        WHEN e.job_title LIKE '%Director%' OR e.job_title LIKE 'VP%' THEN 20.00
        WHEN e.job_title = 'Chaos Analyst' THEN 75.00
        ELSE 100.00
    END
FROM employees e
CROSS JOIN projects p
WHERE
    (p.project_name = 'Project Apollo' AND e.department_id = 1) OR
    (p.project_name = 'Project Manhattan' AND e.department_id = 2) OR
    (p.project_name = 'Project Overlord' AND e.department_id = 3);

INSERT INTO payroll_transactions (employee_id, pay_period_start, pay_period_end, gross_amount, tax_deduction, net_amount, payment_date, payment_method, transaction_status)
WITH monthly_salaries AS (
    SELECT
        e.employee_id,
        (s.base_salary / 12.0) AS gross_payment,
        ((s.base_salary / 12.0) * (
            CASE
                WHEN s.base_salary > 200000 THEN 0.35
                WHEN s.base_salary > 150000 THEN 0.30
                WHEN s.base_salary > 100000 THEN 0.25
                ELSE 0.20
            END
        )) AS calculated_tax
    FROM employees e
    JOIN salaries s ON e.employee_id = s.employee_id
    WHERE s.is_current = TRUE
)
SELECT
    ms.employee_id,
    '2023-11-01'::DATE,
    '2023-11-30'::DATE,
    ROUND(ms.gross_payment, 2),
    ROUND(ms.calculated_tax, 2),
    ROUND(ms.gross_payment - ms.calculated_tax, 2),
    '2023-11-28'::DATE,
    'BANK_TRANSFER',
    'COMPLETED'
FROM monthly_salaries ms;

INSERT INTO audit_logs (logged_table, operation_type, record_id, old_data, new_data)
VALUES
('departments', 'INSERT', 1, NULL, '{"department_name":"Engineering","budget":12500000.00}'),
('departments', 'INSERT', 2, NULL, '{"department_name":"Research & Development","budget":8400000.00}'),
('departments', 'INSERT', 3, NULL, '{"department_name":"Global Sales","budget":9500000.00}'),
('departments', 'INSERT', 4, NULL, '{"department_name":"Human Resources","budget":1500000.00}'),
('departments', 'INSERT', 5, NULL, '{"department_name":"Technical Support","budget":2000000.00}');

UPDATE salaries
SET base_salary = salaries.base_salary * 1.05,
    bonus = salaries.bonus + 1000.00
FROM employees e
WHERE salaries.employee_id = e.employee_id
  AND salaries.is_current = TRUE
  AND e.department_id IN (
      SELECT dept.department_id
      FROM departments dept
      WHERE dept.budget > 5000000.00
  )
  AND salaries.base_salary < (
      SELECT AVG(s2.base_salary)
      FROM salaries s2
      JOIN employees e2 ON s2.employee_id = e2.employee_id
      WHERE e2.department_id = e.department_id
  );

INSERT INTO departmental_financial_summaries (
    department_name,
    location_city,
    total_employees,
    total_monthly_payroll,
    average_salary,
    remaining_budget,
    risk_level
)
WITH dept_stats AS (
    SELECT
        d.department_id,
        d.department_name,
        d.budget,
        l.city AS location_city,
        COUNT(e.employee_id) AS total_employees,
        COALESCE(SUM(s.base_salary), 0) AS annual_salary_cost,
        COALESCE(AVG(s.base_salary), 0) AS avg_salary,
        COALESCE(SUM(s.base_salary) / 12.0, 0) AS monthly_payroll
    FROM departments d
    JOIN locations l ON d.location_id = l.location_id
    LEFT JOIN employees e ON d.department_id = e.department_id AND e.status = 'ACTIVE'
    LEFT JOIN salaries s ON e.employee_id = s.employee_id AND s.is_current = TRUE
    GROUP BY d.department_id, d.department_name, d.budget, l.city
),
budget_safety AS (
    SELECT
        ds.department_name,
        ds.location_city,
        ds.total_employees,
        ROUND(ds.monthly_payroll, 2) AS total_monthly_payroll,
        ROUND(ds.avg_salary, 2) AS average_salary,
        ROUND(ds.budget - ds.annual_salary_cost, 2) AS remaining_budget,
        CASE
            WHEN ds.annual_salary_cost > ds.budget THEN 'CRITICAL_OVER_BUDGET'
            WHEN ds.annual_salary_cost > (ds.budget * 0.90) THEN 'HIGH_BUDGET_RISK'
            WHEN ds.annual_salary_cost > (ds.budget * 0.70) THEN 'MODERATE'
            ELSE 'SAFE'
        END AS risk_level
    FROM dept_stats ds
)
SELECT
    department_name,
    location_city,
    total_employees,
    total_monthly_payroll,
    average_salary,
    remaining_budget,
    risk_level
FROM budget_safety;

GRANT USAGE ON SCHEMA public TO svc_migration_admin;
GRANT USAGE ON SCHEMA public TO svc_app_read_write;
GRANT USAGE ON SCHEMA public TO svc_app_read_only;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO svc_migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO svc_migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE locations TO svc_app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO svc_app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO svc_app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO svc_app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO svc_app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO svc_app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payroll_transactions TO svc_app_read_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departmental_financial_summaries TO svc_app_read_write;
GRANT SELECT, INSERT, UPDATE ON TABLE audit_logs TO svc_app_read_write;

GRANT SELECT ON TABLE locations TO svc_app_read_only;
GRANT SELECT ON TABLE departments TO svc_app_read_only;
GRANT SELECT ON TABLE employees TO svc_app_read_only;
GRANT SELECT ON TABLE salaries TO svc_app_read_only;
GRANT SELECT ON TABLE projects TO svc_app_read_only;
GRANT SELECT ON TABLE employee_projects TO svc_app_read_only;
GRANT SELECT ON TABLE payroll_transactions TO svc_app_read_only;
GRANT SELECT ON TABLE departmental_financial_summaries TO svc_app_read_only;
GRANT SELECT ON TABLE audit_logs TO svc_app_read_only;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO svc_app_read_write;