DROP DATABASE IF EXISTS enterprise_analytics_db;
CREATE DATABASE enterprise_analytics_db;

DROP VIEW IF EXISTS migration_schema.vw_project_financial_efficiency;
DROP VIEW IF EXISTS migration_schema.vw_employee_financials;
DROP TABLE IF EXISTS migration_schema.audit_logs;
DROP TABLE IF EXISTS migration_schema.employee_projects;
DROP TABLE IF EXISTS migration_schema.salaries;
DROP TABLE IF EXISTS migration_schema.projects;
DROP TABLE IF EXISTS migration_schema.employees;
DROP TABLE IF EXISTS migration_schema.departments;
DROP TABLE IF EXISTS migration_schema.companies;
DROP SCHEMA IF EXISTS migration_schema;

DROP USER IF EXISTS migration_reporter;
DROP USER IF EXISTS migration_analyst;

CREATE SCHEMA migration_schema;

CREATE USER migration_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE migration_schema.companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(50) UNIQUE NOT NULL,
    incorporation_date DATE NOT NULL DEFAULT CURRENT_DATE,
    revenue NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_schema.departments (
    department_id SERIAL PRIMARY KEY,
    company_id INT NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    budget NUMERIC(12, 2) NOT NULL DEFAULT 10000.00,
    is_operational BOOLEAN NOT NULL DEFAULT TRUE,
    description TEXT,
    CONSTRAINT fk_departments_company FOREIGN KEY (company_id) REFERENCES migration_schema.companies (company_id),
    CONSTRAINT uq_dept_company UNIQUE (company_id, department_name)
);

CREATE TABLE migration_schema.employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hourly_rate NUMERIC(8, 2) NOT NULL,
    is_full_time BOOLEAN NOT NULL DEFAULT TRUE,
    profile_summary TEXT,
    performance_score INTEGER DEFAULT 3,
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES migration_schema.departments (department_id),
    CONSTRAINT chk_perf_score CHECK (performance_score BETWEEN 1 AND 5)
);

CREATE TABLE migration_schema.salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL UNIQUE,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    allowances NUMERIC(12, 2) DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    last_review_date TIMESTAMP WITH TIME ZONE,
    CONSTRAINT fk_salaries_employee FOREIGN KEY (employee_id) REFERENCES migration_schema.employees (employee_id)
);

CREATE TABLE migration_schema.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'PLANNING',
    project_specification TEXT,
    CONSTRAINT chk_proj_status CHECK (status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE migration_schema.employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    role_assigned VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_emp_proj_employee FOREIGN KEY (employee_id) REFERENCES migration_schema.employees (employee_id),
    CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES migration_schema.projects (project_id)
);

CREATE TABLE migration_schema.audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_data JSONB,
    new_data JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO migration_schema.companies (company_name, tax_identifier, incorporation_date, revenue, is_active, metadata)
VALUES 
('Apex Global Solutions Inc.', 'TX-99887766-A', '2010-04-12', 45000000.00, TRUE, '{"legal_form": "Corporation", "hq_location": "New York, USA", "iso_certified": true}'),
('Nexus Tech Laboratories', 'TX-11223344-B', '2018-11-01', 12500000.00, TRUE, '{"legal_form": "LLC", "hq_location": "San Francisco, USA", "iso_certified": false}'),
('Starlight Logistics', 'TX-55667788-C', '2015-06-23', 8900000.00, FALSE, '{"legal_form": "Partnership", "hq_location": "Chicago, USA", "iso_certified": true}');

INSERT INTO migration_schema.departments (company_id, department_name, budget, is_operational, description)
VALUES
(1, 'Executive Board', 1200000.00, TRUE, 'Corporate leadership and major strategic decision makers.'),
(1, 'Research and Development', 5000000.00, TRUE, 'Developing state-of-the-art consumer products and software.'),
(1, 'Global Marketing', 2300000.00, TRUE, 'Brand management, public relations, and targeted search campaigns.'),
(2, 'Core Engineering', 4200000.00, TRUE, 'Maintaining base architectures, database layers, and APIs.'),
(2, 'Customer Success', 800000.00, TRUE, 'Dedicated 24/7 technical assistance and customer onboarding plans.');

INSERT INTO migration_schema.employees (department_id, first_name, last_name, email, hire_date, hourly_rate, is_full_time, profile_summary, performance_score)
VALUES
(1, 'Eleanor', 'Vance', 'e.vance@apexglobal.com', '2010-05-01', 150.00, TRUE, 'Experienced executive specialist leading strategic direction.', 5),
(2, 'Julian', 'Devonshire', 'j.devonshire@apexglobal.com', '2012-08-15', 85.00, TRUE, 'Senior R&D engineer focusing on distributed computing architectures.', 4),
(2, 'Sophia', 'Alvarez', 's.alvarez@apexglobal.com', '2019-01-10', 65.00, TRUE, 'Full-stack software developer with passion for UI usability design.', 3),
(3, 'Marcus', 'Brodie', 'm.brodie@apexglobal.com', '2021-03-20', 45.00, FALSE, 'Contract-based marketing advisor assisting with global product launches.', 3),
(4, 'Tariq', 'Mahmood', 't.mahmood@nexustech.io', '2019-06-01', 75.00, TRUE, 'Systems architect specializing in high-throughput PostgreSQL databases.', 5),
(5, 'Chloe', 'Jenkins', 'c.jenkins@nexustech.io', '2022-02-15', 38.00, TRUE, 'Support engineer handling client integrations and automated alerts.', 4);

INSERT INTO migration_schema.salaries (employee_id, base_salary, bonus, allowances, currency, last_review_date)
VALUES
(1, 280000.00, 50000.00, 15000.00, 'USD', '2023-12-15 09:30:00+00'),
(2, 165000.00, 25000.00, 8000.00, 'USD', '2023-10-10 14:00:00+00'),
(3, 115000.00, 10000.00, 4500.00, 'USD', '2024-01-05 11:15:00+00'),
(4, 75000.00, 2000.00, 1200.00, 'USD', '2023-11-20 16:45:00+00'),
(5, 145000.00, 18000.00, 6000.00, 'USD', '2024-02-01 10:00:00+00'),
(6, 68000.00, 4000.00, 2000.00, 'USD', '2024-03-10 08:30:00+00');

INSERT INTO migration_schema.projects (project_name, start_date, end_date, estimated_cost, status, project_specification)
VALUES
('Quantum Leap Computing Engine', '2022-01-10', '2025-06-30', 4500000.00, 'ACTIVE', 'A project that builds high-frequency analytical engines to evaluate real-time global telemetry.'),
('Unified Identity Portal', '2023-05-01', '2024-04-15', 780000.00, 'ACTIVE', 'Implementation of modern OAuth2 protocols and central profiles across all operational domains.'),
('E-Commerce Scale Adaptation', '2024-01-15', NULL, 350000.00, 'PLANNING', 'Upgrading legacy storefront services to microservices pattern backed by scalable cloud DB instances.'),
('Compliance Review 2024', '2024-03-01', '2024-05-30', 120000.00, 'ACTIVE', 'Bi-annual safety, fiscal transparency, and information security policy review and certification.');

INSERT INTO migration_schema.employee_projects (employee_id, project_id, role_assigned, hours_allocated)
VALUES
(1, 4, 'Executive Sponsor', 10.00),
(2, 1, 'Principal Architect', 35.00),
(3, 1, 'UI/UX Developer', 20.00),
(3, 2, 'Frontend Lead', 20.00),
(5, 2, 'Security Engineer', 40.00),
(6, 2, 'Integration Tester', 15.00);

INSERT INTO migration_schema.audit_logs (table_name, action_type, record_id, old_data, new_data)
VALUES
('companies', 'INSERT', 1, NULL, '{"company_name": "Apex Global Solutions Inc.", "tax_identifier": "TX-99887766-A"}'::jsonb),
('companies', 'INSERT', 2, NULL, '{"company_name": "Nexus Tech Laboratories", "tax_identifier": "TX-11223344-B"}'::jsonb),
('employees', 'UPDATE', 3, '{"performance_score": 2}'::jsonb, '{"performance_score": 3}'::jsonb);

ALTER TABLE migration_schema.companies ADD COLUMN corporate_mission_statement TEXT DEFAULT 'To achieve industry leadership through innovation and sustainable growth.';
ALTER TABLE migration_schema.employees ADD COLUMN emergency_contact_info VARCHAR(255) DEFAULT 'Contact HR in case of any medical emergencies.';

CREATE VIEW migration_schema.vw_employee_financials AS
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    e.email,
    d.department_name,
    c.company_name,
    s.base_salary,
    s.bonus,
    s.allowances,
    (s.base_salary + s.bonus + s.allowances) AS total_gross_compensation,
    CASE 
        WHEN (s.base_salary + s.bonus + s.allowances) < 50000 THEN (s.base_salary + s.bonus + s.allowances) * 0.15
        WHEN (s.base_salary + s.bonus + s.allowances) BETWEEN 50000 AND 100000 THEN 7500 + ((s.base_salary + s.bonus + s.allowances) - 50000) * 0.25
        ELSE 20000 + ((s.base_salary + s.bonus + s.allowances) - 100000) * 0.35
    END AS estimated_income_tax,
    CASE e.performance_score
        WHEN 5 THEN 'Exceeds all expectations and displays leadership'
        WHEN 4 THEN 'Consistently exceeds expectations in major areas'
        WHEN 3 THEN 'Meets all core performance standards'
        WHEN 2 THEN 'Needs improvement in specific functional aspects'
        ELSE 'Fails to meet minimum requirements'
    END AS performance_rating_narrative,
    COALESCE(
        (SELECT STRING_AGG(p.project_name || ' (Role: ' || ep.role_assigned || ')', '; ')
         FROM migration_schema.employee_projects ep
         JOIN migration_schema.projects p ON ep.project_id = p.project_id
         WHERE ep.employee_id = e.employee_id),
        'No active projects assigned'
    ) AS active_projects_overview
FROM migration_schema.employees e
JOIN migration_schema.departments d ON e.department_id = d.department_id
JOIN migration_schema.companies c ON d.company_id = c.company_id
LEFT JOIN migration_schema.salaries s ON e.employee_id = s.employee_id;

CREATE VIEW migration_schema.vw_project_financial_efficiency AS
SELECT
    p.project_id,
    p.project_name,
    p.status AS project_status,
    p.estimated_cost,
    COALESCE(SUM(e.hourly_rate * ep.hours_allocated * 4), 0.00) AS estimated_monthly_labor_cost,
    CASE 
        WHEN p.estimated_cost IS NULL OR p.estimated_cost = 0 THEN 'N/A'
        WHEN COALESCE(SUM(e.hourly_rate * ep.hours_allocated * 4), 0.00) > p.estimated_cost * 0.15 THEN 'CRITICAL_RUN_RATE'
        WHEN COALESCE(SUM(e.hourly_rate * ep.hours_allocated * 4), 0.00) BETWEEN p.estimated_cost * 0.05 AND p.estimated_cost * 0.15 THEN 'OPTIMAL_RUN_RATE'
        ELSE 'UNDER_UTILIZED_BUDGET'
    END AS monthly_burn_evaluation,
    COUNT(ep.employee_id) AS total_assigned_headcount,
    STRING_AGG(DISTINCT d.department_name, ', ') AS cross_functional_departments
FROM migration_schema.projects p
LEFT JOIN migration_schema.employee_projects ep ON p.project_id = ep.project_id
LEFT JOIN migration_schema.employees e ON ep.employee_id = e.employee_id
LEFT JOIN migration_schema.departments d ON e.department_id = d.department_id
GROUP BY p.project_id, p.project_name, p.status, p.estimated_cost;

GRANT USAGE ON SCHEMA migration_schema TO migration_reporter;
GRANT USAGE ON SCHEMA migration_schema TO migration_analyst;

GRANT SELECT ON ALL TABLES IN SCHEMA migration_schema TO migration_reporter;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA migration_schema TO migration_analyst;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA migration_schema TO migration_reporter;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA migration_schema TO migration_analyst;