DROP SCHEMA IF EXISTS corporate_ops CASCADE;
DROP ROLE IF EXISTS ops_user_ro;
DROP ROLE IF EXISTS ops_user_rw;
DROP ROLE IF EXISTS ops_user_analyst;
DROP ROLE IF EXISTS ops_user_admin;
DROP ROLE IF EXISTS ops_readonly;
DROP ROLE IF EXISTS ops_writer;
DROP ROLE IF EXISTS ops_analyst;
DROP ROLE IF EXISTS ops_admin;

CREATE ROLE ops_readonly NOLOGIN;
CREATE ROLE ops_writer NOLOGIN;
CREATE ROLE ops_analyst NOLOGIN;
CREATE ROLE ops_admin NOLOGIN;

CREATE ROLE ops_user_ro LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ops_user_rw LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ops_user_analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ops_user_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ops_readonly TO ops_user_ro;
GRANT ops_writer TO ops_user_rw;
GRANT ops_analyst TO ops_user_analyst;
GRANT ops_admin TO ops_user_admin;

CREATE SCHEMA IF NOT EXISTS corporate_ops;

CREATE TABLE corporate_ops.countries
(
    country_id BIGSERIAL PRIMARY KEY,
    country_code VARCHAR(2) NOT NULL UNIQUE,
    country_name VARCHAR(100) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_ops.offices
(
    office_id BIGSERIAL PRIMARY KEY,
    office_code VARCHAR(20) NOT NULL UNIQUE,
    office_name VARCHAR(150) NOT NULL,
    country_id BIGINT NOT NULL,
    city_name VARCHAR(120) NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    postal_code VARCHAR(20) NOT NULL,
    is_headquarters BOOLEAN NOT NULL DEFAULT FALSE,
    opened_on DATE NOT NULL,
    active_flag BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_offices_country
        FOREIGN KEY (country_id)
        REFERENCES corporate_ops.countries(country_id)
        ON DELETE RESTRICT
);

CREATE TABLE corporate_ops.departments
(
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(30) NOT NULL UNIQUE,
    department_name VARCHAR(150) NOT NULL,
    office_id BIGINT NOT NULL,
    parent_department_id BIGINT,
    budget_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    status_text VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_departments_office
        FOREIGN KEY (office_id)
        REFERENCES corporate_ops.offices(office_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_departments_parent
        FOREIGN KEY (parent_department_id)
        REFERENCES corporate_ops.departments(department_id)
        ON DELETE RESTRICT
);

CREATE TABLE corporate_ops.job_grades
(
    job_grade_id BIGSERIAL PRIMARY KEY,
    grade_code VARCHAR(10) NOT NULL UNIQUE,
    grade_name VARCHAR(100) NOT NULL,
    min_salary NUMERIC(12,2) NOT NULL,
    max_salary NUMERIC(12,2) NOT NULL,
    grade_description TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_job_grade_range UNIQUE (min_salary, max_salary),
    CONSTRAINT chk_job_grade_salary_band CHECK (max_salary > min_salary)
);

CREATE TABLE corporate_ops.employees
(
    employee_id BIGSERIAL PRIMARY KEY,
    employee_number VARCHAR(30) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    hire_date DATE NOT NULL,
    department_id BIGINT NOT NULL,
    office_id BIGINT NOT NULL,
    job_grade_id BIGINT NOT NULL,
    manager_employee_id BIGINT,
    base_salary NUMERIC(12,2) NOT NULL,
    annual_bonus_target NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    date_of_birth DATE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id)
        REFERENCES corporate_ops.departments(department_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_employees_office
        FOREIGN KEY (office_id)
        REFERENCES corporate_ops.offices(office_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_employees_job_grade
        FOREIGN KEY (job_grade_id)
        REFERENCES corporate_ops.job_grades(job_grade_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_employee_id)
        REFERENCES corporate_ops.employees(employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT chk_employee_salary_non_negative CHECK (base_salary >= 0),
    CONSTRAINT chk_employee_bonus_non_negative CHECK (annual_bonus_target >= 0)
);

CREATE TABLE corporate_ops.projects
(
    project_id BIGSERIAL PRIMARY KEY,
    project_code VARCHAR(40) NOT NULL UNIQUE,
    project_name VARCHAR(255) NOT NULL,
    sponsoring_department_id BIGINT NOT NULL,
    owning_office_id BIGINT NOT NULL,
    project_type VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    planned_end_date DATE NOT NULL,
    actual_end_date DATE,
    budget_amount NUMERIC(14,2) NOT NULL,
    status_text VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    risk_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (sponsoring_department_id)
        REFERENCES corporate_ops.departments(department_id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_projects_office
        FOREIGN KEY (owning_office_id)
        REFERENCES corporate_ops.offices(office_id)
        ON DELETE RESTRICT,
    CONSTRAINT chk_projects_dates CHECK (planned_end_date >= start_date),
    CONSTRAINT chk_projects_budget CHECK (budget_amount >= 0)
);

CREATE TABLE corporate_ops.project_assignments
(
    assignment_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    assignment_role VARCHAR(80) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL,
    assignment_start DATE NOT NULL,
    assignment_end DATE,
    billable_flag BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_assignments_project
        FOREIGN KEY (project_id)
        REFERENCES corporate_ops.projects(project_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_assignments_employee
        FOREIGN KEY (employee_id)
        REFERENCES corporate_ops.employees(employee_id)
        ON DELETE CASCADE,
    CONSTRAINT uq_assignment_unique_employee_project_dates
        UNIQUE (project_id, employee_id, assignment_start),
    CONSTRAINT chk_assignment_allocation_range
        CHECK (allocation_percent > 0 AND allocation_percent <= 100)
);

CREATE TABLE corporate_ops.payroll_cycles
(
    payroll_cycle_id BIGSERIAL PRIMARY KEY,
    cycle_code VARCHAR(40) NOT NULL UNIQUE,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    payment_date DATE NOT NULL,
    status_text VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_payroll_cycle_dates CHECK (period_end >= period_start AND payment_date >= period_end)
);

CREATE TABLE corporate_ops.payroll_entries
(
    payroll_entry_id BIGSERIAL PRIMARY KEY,
    payroll_cycle_id BIGINT NOT NULL,
    employee_id BIGINT NOT NULL,
    gross_salary NUMERIC(12,2) NOT NULL,
    bonus_paid NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    tax_withheld NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    retirement_contribution NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    health_insurance_deduction NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    other_deductions NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    net_salary NUMERIC(12,2) NOT NULL,
    payment_reference VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_payroll_entries_cycle
        FOREIGN KEY (payroll_cycle_id)
        REFERENCES corporate_ops.payroll_cycles(payroll_cycle_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_payroll_entries_employee
        FOREIGN KEY (employee_id)
        REFERENCES corporate_ops.employees(employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT uq_payroll_entry_employee_cycle
        UNIQUE (payroll_cycle_id, employee_id),
    CONSTRAINT chk_payroll_values_non_negative
        CHECK (
            gross_salary >= 0
            AND bonus_paid >= 0
            AND tax_withheld >= 0
            AND retirement_contribution >= 0
            AND health_insurance_deduction >= 0
            AND other_deductions >= 0
            AND net_salary >= 0
        )
);

CREATE TABLE corporate_ops.leave_requests
(
    leave_request_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    leave_type VARCHAR(40) NOT NULL,
    request_date DATE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    reason_text TEXT NOT NULL,
    approval_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    approver_employee_id BIGINT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_leave_employee
        FOREIGN KEY (employee_id)
        REFERENCES corporate_ops.employees(employee_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_leave_approver
        FOREIGN KEY (approver_employee_id)
        REFERENCES corporate_ops.employees(employee_id)
        ON DELETE RESTRICT,
    CONSTRAINT chk_leave_dates CHECK (end_date >= start_date)
);

CREATE TABLE corporate_ops.audit_events
(
    audit_event_id BIGSERIAL PRIMARY KEY,
    event_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(150) NOT NULL,
    actor_role VARCHAR(80) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_primary_key VARCHAR(120) NOT NULL,
    action_name VARCHAR(40) NOT NULL,
    old_value_text TEXT,
    new_value_text TEXT,
    metadata_text TEXT NOT NULL,
    ip_address_text VARCHAR(60),
    success_flag BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE INDEX idx_offices_country_id ON corporate_ops.offices(country_id);
CREATE INDEX idx_departments_office_id ON corporate_ops.departments(office_id);
CREATE INDEX idx_departments_parent_id ON corporate_ops.departments(parent_department_id);
CREATE INDEX idx_employees_department_id ON corporate_ops.employees(department_id);
CREATE INDEX idx_employees_manager_id ON corporate_ops.employees(manager_employee_id);
CREATE INDEX idx_employees_office_id ON corporate_ops.employees(office_id);
CREATE INDEX idx_projects_department_id ON corporate_ops.projects(sponsoring_department_id);
CREATE INDEX idx_projects_status_text ON corporate_ops.projects(status_text);
CREATE INDEX idx_assignments_project_employee ON corporate_ops.project_assignments(project_id, employee_id);
CREATE INDEX idx_payroll_entries_cycle_employee ON corporate_ops.payroll_entries(payroll_cycle_id, employee_id);
CREATE INDEX idx_leave_requests_employee_status ON corporate_ops.leave_requests(employee_id, approval_status);
CREATE INDEX idx_audit_events_entity_action_time ON corporate_ops.audit_events(entity_name, action_name, event_time);

INSERT INTO corporate_ops.countries (country_code, country_name, region_name)
VALUES
('US', 'United States', 'North America'),
('DE', 'Germany', 'Europe'),
('JP', 'Japan', 'Asia Pacific'),
('BR', 'Brazil', 'South America'),
('ZA', 'South Africa', 'Africa');

INSERT INTO corporate_ops.offices
(
    office_code,
    office_name,
    country_id,
    city_name,
    address_line_1,
    address_line_2,
    postal_code,
    is_headquarters,
    opened_on,
    active_flag
)
VALUES
('NYC-HQ', 'New York Global Headquarters', (SELECT country_id FROM corporate_ops.countries WHERE country_code = 'US'), 'New York', '100 Enterprise Plaza', 'Floor 24', '10001', TRUE, DATE '2012-06-01', TRUE),
('BER-01', 'Berlin Regional Office', (SELECT country_id FROM corporate_ops.countries WHERE country_code = 'DE'), 'Berlin', '42 Innovation Strasse', 'Building B', '10115', FALSE, DATE '2015-09-15', TRUE),
('TOK-01', 'Tokyo Delivery Center', (SELECT country_id FROM corporate_ops.countries WHERE country_code = 'JP'), 'Tokyo', '8-3-1 Marunouchi', 'Level 12', '100-0005', FALSE, DATE '2017-01-20', TRUE),
('SAO-01', 'Sao Paulo Operations Hub', (SELECT country_id FROM corporate_ops.countries WHERE country_code = 'BR'), 'Sao Paulo', '550 Avenida Central', 'Suite 18', '01310-100', FALSE, DATE '2019-04-10', TRUE),
('JHB-01', 'Johannesburg Support Office', (SELECT country_id FROM corporate_ops.countries WHERE country_code = 'ZA'), 'Johannesburg', '77 Market Road', 'Wing C', '2001', FALSE, DATE '2020-11-05', TRUE);

INSERT INTO corporate_ops.departments
(
    department_code,
    department_name,
    office_id,
    parent_department_id,
    budget_amount,
    status_text
)
VALUES
('EXEC', 'Executive Leadership', (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'NYC-HQ'), NULL, 2500000.00, 'ACTIVE'),
('FIN', 'Finance and Accounting', (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'NYC-HQ'), (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'EXEC'), 1800000.00, 'ACTIVE'),
('ENG', 'Engineering', (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'BER-01'), (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'EXEC'), 4200000.00, 'ACTIVE'),
('HR', 'Human Resources', (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'NYC-HQ'), (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'EXEC'), 950000.00, 'ACTIVE'),
('OPS', 'Operations', (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'TOK-01'), (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'EXEC'), 2100000.00, 'ACTIVE');

INSERT INTO corporate_ops.job_grades
(
    grade_code,
    grade_name,
    min_salary,
    max_salary,
    grade_description
)
VALUES
('A1', 'Associate I', 35000.00, 50000.00, 'Entry level individual contributor role focused on onboarding, operational readiness, structured mentoring and foundational delivery responsibilities.'),
('A2', 'Associate II', 50001.00, 70000.00, 'Developing contributor role with cross-team exposure, increased accountability, measurable ownership and expanding technical or business domain capabilities.'),
('M1', 'Manager I', 70001.00, 100000.00, 'Front line manager role responsible for team outcomes, planning cycles, coaching, hiring inputs, stakeholder communication and execution quality controls.'),
('M2', 'Manager II', 100001.00, 140000.00, 'Experienced manager role owning multi-team initiatives, strategic planning horizons, resource balancing, risk management and performance calibration governance.'),
('D1', 'Director I', 140001.00, 220000.00, 'Senior leadership role accountable for organizational direction, portfolio tradeoff decisions, long-range capability planning and executive-level reporting cadence.');

INSERT INTO corporate_ops.employees
(
    employee_number,
    first_name,
    last_name,
    email_address,
    phone_number,
    hire_date,
    department_id,
    office_id,
    job_grade_id,
    manager_employee_id,
    base_salary,
    annual_bonus_target,
    employment_status,
    date_of_birth
)
VALUES
('EMP-00001', 'Elena', 'Hart', 'elena.hart@corp.example', '+1-212-555-0101', DATE '2013-02-11', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'EXEC'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'NYC-HQ'), (SELECT job_grade_id FROM corporate_ops.job_grades WHERE grade_code = 'D1'), NULL, 205000.00, 45000.00, 'ACTIVE', DATE '1982-09-17'),
('EMP-00002', 'Martin', 'Keller', 'martin.keller@corp.example', '+49-30-555-0191', DATE '2016-08-23', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'ENG'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'BER-01'), (SELECT job_grade_id FROM corporate_ops.job_grades WHERE grade_code = 'M2'), 1, 132000.00, 22000.00, 'ACTIVE', DATE '1986-01-09'),
('EMP-00003', 'Aiko', 'Tanaka', 'aiko.tanaka@corp.example', '+81-3-555-0135', DATE '2018-04-16', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'OPS'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'TOK-01'), (SELECT job_grade_id FROM corporate_ops.job_grades WHERE grade_code = 'M1'), 1, 98000.00, 15000.00, 'ACTIVE', DATE '1989-11-30'),
('EMP-00004', 'Lucas', 'Mendes', 'lucas.mendes@corp.example', '+55-11-555-0174', DATE '2020-03-02', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'FIN'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'SAO-01'), (SELECT job_grade_id FROM corporate_ops.job_grades WHERE grade_code = 'A2'), 1, 65000.00, 6000.00, 'ACTIVE', DATE '1992-06-12'),
('EMP-00005', 'Nandi', 'Dlamini', 'nandi.dlamini@corp.example', '+27-11-555-0188', DATE '2021-07-19', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'HR'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'JHB-01'), (SELECT job_grade_id FROM corporate_ops.job_grades WHERE grade_code = 'A2'), 1, 62000.00, 5500.00, 'ACTIVE', DATE '1993-04-04');

INSERT INTO corporate_ops.employees
(
    employee_number,
    first_name,
    last_name,
    email_address,
    phone_number,
    hire_date,
    department_id,
    office_id,
    job_grade_id,
    manager_employee_id,
    base_salary,
    annual_bonus_target,
    employment_status,
    date_of_birth
)
SELECT
    'EMP-' || LPAD((500 + gs)::TEXT, 5, '0') AS employee_number,
    'AutoFirst' || gs::TEXT AS first_name,
    'AutoLast' || gs::TEXT AS last_name,
    LOWER('autofirst' || gs::TEXT || '.autolast' || gs::TEXT || '@corp.example') AS email_address,
    '+1-646-555-' || LPAD((1000 + gs)::TEXT, 4, '0') AS phone_number,
    DATE '2022-01-01' + (((gs * 17) % 500)::INTEGER) AS hire_date,
    CASE
        WHEN gs % 5 = 0 THEN (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'ENG')
        WHEN gs % 5 = 1 THEN (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'OPS')
        WHEN gs % 5 = 2 THEN (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'FIN')
        WHEN gs % 5 = 3 THEN (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'HR')
        ELSE (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'ENG')
    END AS department_id,
    CASE
        WHEN gs % 4 = 0 THEN (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'NYC-HQ')
        WHEN gs % 4 = 1 THEN (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'BER-01')
        WHEN gs % 4 = 2 THEN (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'TOK-01')
        ELSE (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'SAO-01')
    END AS office_id,
    CASE
        WHEN gs % 7 = 0 THEN (SELECT job_grade_id FROM corporate_ops.job_grades WHERE grade_code = 'M1')
        WHEN gs % 3 = 0 THEN (SELECT job_grade_id FROM corporate_ops.job_grades WHERE grade_code = 'A2')
        ELSE (SELECT job_grade_id FROM corporate_ops.job_grades WHERE grade_code = 'A1')
    END AS job_grade_id,
    CASE
        WHEN gs % 9 = 0 THEN 2
        WHEN gs % 11 = 0 THEN 3
        ELSE 1
    END AS manager_employee_id,
    ROUND(
        (
            42000
            + (gs * 1350)
            + CASE
                WHEN gs % 7 = 0 THEN 8500
                WHEN gs % 5 = 0 THEN 4300
                ELSE 1200
              END
        )::NUMERIC,
        2
    ) AS base_salary,
    ROUND(
        (
            (42000 + gs * 1350) * CASE
                WHEN gs % 8 = 0 THEN 0.14
                WHEN gs % 4 = 0 THEN 0.10
                ELSE 0.06
            END
        )::NUMERIC,
        2
    ) AS annual_bonus_target,
    CASE
        WHEN gs % 13 = 0 THEN 'ON_LEAVE'
        ELSE 'ACTIVE'
    END AS employment_status,
    DATE '1988-01-01' + (((gs * 97) % 9000)::INTEGER) AS date_of_birth
FROM generate_series(1, 45) AS gs;

INSERT INTO corporate_ops.projects
(
    project_code,
    project_name,
    sponsoring_department_id,
    owning_office_id,
    project_type,
    start_date,
    planned_end_date,
    actual_end_date,
    budget_amount,
    status_text,
    risk_level
)
VALUES
('PRJ-ERP-2026', 'Global ERP Harmonization Program', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'FIN'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'NYC-HQ'), 'TRANSFORMATION', DATE '2026-01-05', DATE '2027-12-20', NULL, 6800000.00, 'IN_PROGRESS', 'HIGH'),
('PRJ-PLT-2026', 'Unified Data Platform Expansion', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'ENG'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'BER-01'), 'PLATFORM', DATE '2026-02-10', DATE '2027-08-30', NULL, 4200000.00, 'IN_PROGRESS', 'MEDIUM'),
('PRJ-OPS-2026', 'Regional Operations Automation', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'OPS'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'TOK-01'), 'AUTOMATION', DATE '2026-03-15', DATE '2026-12-15', NULL, 1850000.00, 'IN_PROGRESS', 'MEDIUM'),
('PRJ-HR-2026', 'Workforce Experience Initiative', (SELECT department_id FROM corporate_ops.departments WHERE department_code = 'HR'), (SELECT office_id FROM corporate_ops.offices WHERE office_code = 'JHB-01'), 'PEOPLE', DATE '2026-04-01', DATE '2027-03-31', NULL, 960000.00, 'PLANNED', 'LOW');

INSERT INTO corporate_ops.project_assignments
(
    project_id,
    employee_id,
    assignment_role,
    allocation_percent,
    assignment_start,
    assignment_end,
    billable_flag
)
SELECT
    p.project_id,
    e.employee_id,
    CASE
        WHEN e.employee_id % 10 = 0 THEN 'Technical Lead'
        WHEN e.employee_id % 6 = 0 THEN 'Business Analyst'
        WHEN e.employee_id % 4 = 0 THEN 'Quality Engineer'
        ELSE 'Contributor'
    END AS assignment_role,
    CASE
        WHEN e.employee_id % 8 = 0 THEN 75.00
        WHEN e.employee_id % 5 = 0 THEN 60.00
        WHEN e.employee_id % 3 = 0 THEN 40.00
        ELSE 25.00
    END AS allocation_percent,
    GREATEST(p.start_date, DATE '2026-01-01' + (((e.employee_id * 5) % 120)::INTEGER)) AS assignment_start,
    NULL,
    CASE
        WHEN e.employee_id % 7 = 0 THEN FALSE
        ELSE TRUE
    END AS billable_flag
FROM corporate_ops.projects p
JOIN corporate_ops.employees e
    ON e.employee_id BETWEEN 1 AND 30
WHERE
    (p.project_code = 'PRJ-ERP-2026' AND e.employee_id % 2 = 0)
    OR (p.project_code = 'PRJ-PLT-2026' AND e.employee_id % 3 = 0)
    OR (p.project_code = 'PRJ-OPS-2026' AND e.employee_id % 5 = 0)
    OR (p.project_code = 'PRJ-HR-2026' AND e.employee_id % 7 = 0);

INSERT INTO corporate_ops.payroll_cycles
(
    cycle_code,
    period_start,
    period_end,
    payment_date,
    status_text
)
VALUES
('2026-01', DATE '2026-01-01', DATE '2026-01-31', DATE '2026-02-05', 'CLOSED'),
('2026-02', DATE '2026-02-01', DATE '2026-02-28', DATE '2026-03-05', 'CLOSED'),
('2026-03', DATE '2026-03-01', DATE '2026-03-31', DATE '2026-04-05', 'OPEN');

INSERT INTO corporate_ops.payroll_entries
(
    payroll_cycle_id,
    employee_id,
    gross_salary,
    bonus_paid,
    tax_withheld,
    retirement_contribution,
    health_insurance_deduction,
    other_deductions,
    net_salary,
    payment_reference
)
SELECT
    c.payroll_cycle_id,
    e.employee_id,
    ROUND((e.base_salary / 12.0)::NUMERIC, 2) AS gross_salary,
    ROUND(
        (
            (e.annual_bonus_target / 12.0)
            * CASE
                WHEN e.employee_id % 10 = 0 THEN 1.50
                WHEN e.employee_id % 6 = 0 THEN 1.20
                ELSE 1.00
              END
        )::NUMERIC,
        2
    ) AS bonus_paid,
    ROUND(((e.base_salary / 12.0) * 0.23)::NUMERIC, 2) AS tax_withheld,
    ROUND(((e.base_salary / 12.0) * 0.05)::NUMERIC, 2) AS retirement_contribution,
    ROUND(((e.base_salary / 12.0) * 0.03)::NUMERIC, 2) AS health_insurance_deduction,
    ROUND(
        (
            CASE
                WHEN e.employee_id % 9 = 0 THEN 75.00
                WHEN e.employee_id % 7 = 0 THEN 45.50
                ELSE 20.00
            END
        )::NUMERIC,
        2
    ) AS other_deductions,
    ROUND(
        (
            (e.base_salary / 12.0)
            + ((e.annual_bonus_target / 12.0) * CASE WHEN e.employee_id % 4 = 0 THEN 1.10 ELSE 1.00 END)
            - ((e.base_salary / 12.0) * 0.23)
            - ((e.base_salary / 12.0) * 0.05)
            - ((e.base_salary / 12.0) * 0.03)
            - CASE
                WHEN e.employee_id % 9 = 0 THEN 75.00
                WHEN e.employee_id % 7 = 0 THEN 45.50
                ELSE 20.00
              END
        )::NUMERIC,
        2
    ) AS net_salary,
    'PAY-' || c.cycle_code || '-' || LPAD(e.employee_id::TEXT, 6, '0') AS payment_reference
FROM corporate_ops.payroll_cycles c
JOIN corporate_ops.employees e
    ON e.employee_id <= 35
WHERE c.cycle_code IN ('2026-01', '2026-02');

REVOKE ALL ON SCHEMA corporate_ops FROM PUBLIC;
GRANT USAGE ON SCHEMA corporate_ops TO ops_readonly;
GRANT USAGE ON SCHEMA corporate_ops TO ops_writer;
GRANT USAGE ON SCHEMA corporate_ops TO ops_analyst;
GRANT USAGE, CREATE ON SCHEMA corporate_ops TO ops_admin;

REVOKE ALL ON ALL TABLES IN SCHEMA corporate_ops FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA corporate_ops TO ops_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA corporate_ops TO ops_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_ops TO ops_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_ops TO ops_admin;

REVOKE ALL ON ALL SEQUENCES IN SCHEMA corporate_ops FROM PUBLIC;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA corporate_ops TO ops_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA corporate_ops TO ops_analyst;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA corporate_ops TO ops_writer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_ops TO ops_admin;