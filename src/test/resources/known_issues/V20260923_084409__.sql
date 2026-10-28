DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS application_user;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    cost_center_code VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0.00),
    CONSTRAINT chk_cost_center_format CHECK (cost_center_code ~ '^[A-Z]{3}-[0-9]{4}$')
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    salary_grade INT NOT NULL DEFAULT 1,
    department_id INT REFERENCES departments(department_id) ON DELETE CASCADE,
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    is_full_time BOOLEAN NOT NULL DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_email CHECK (email LIKE '%@%.%'),
    CONSTRAINT chk_salary_grade CHECK (salary_grade BETWEEN 1 AND 15),
    CONSTRAINT chk_employee_status CHECK (status IN ('ACTIVE', 'SUSPENDED', 'TERMINATED', 'ON_LEAVE'))
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    estimated_end_date DATE,
    actual_end_date DATE,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNING',
    allocated_budget NUMERIC(15, 2) NOT NULL,
    risk_level VARCHAR(10) NOT NULL DEFAULT 'LOW',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (estimated_end_date IS NULL OR estimated_end_date >= start_date),
    CONSTRAINT chk_actual_end_date CHECK (actual_end_date IS NULL OR actual_end_date >= start_date),
    CONSTRAINT chk_project_status CHECK (project_status IN ('PLANNING', 'IN_PROGRESS', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
    CONSTRAINT chk_risk_level CHECK (risk_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL'))
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INT REFERENCES projects(project_id) ON DELETE CASCADE,
    role_in_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    released_date DATE,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocation_percentage CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00),
    CONSTRAINT chk_release_date CHECK (released_date IS NULL OR released_date >= assigned_date)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL,
    allowance NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    bonus NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    deductions NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN NOT NULL DEFAULT TRUE,
    currency VARCHAR(3) NOT NULL DEFAULT 'USD',
    payment_frequency VARCHAR(20) NOT NULL DEFAULT 'MONTHLY',
    CONSTRAINT chk_base_salary CHECK (base_salary > 0.00),
    CONSTRAINT chk_allowance CHECK (allowance >= 0.00),
    CONSTRAINT chk_bonus CHECK (bonus >= 0.00),
    CONSTRAINT chk_deductions CHECK (deductions >= 0.00),
    CONSTRAINT chk_currency CHECK (currency IN ('USD', 'EUR', 'GBP', 'CAD', 'AUD')),
    CONSTRAINT chk_payment_frequency CHECK (payment_frequency IN ('WEEKLY', 'BIWEEKLY', 'MONTHLY', 'QUARTERLY'))
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    reviewer_id INT NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL DEFAULT CURRENT_DATE,
    rating INT NOT NULL,
    comments TEXT,
    improvement_plan TEXT,
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    is_finalized BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT chk_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT chk_review_period CHECK (review_period_end >= review_period_start)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_value TEXT,
    new_value TEXT,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    CONSTRAINT chk_action_type CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

ALTER TABLE departments ADD COLUMN external_id VARCHAR(100) UNIQUE;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_score INT DEFAULT 1;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM reporting_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM application_user;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM reporting_user;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM application_user;

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO application_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON employee_projects TO reporting_user;
GRANT SELECT ON salaries TO reporting_user;
GRANT SELECT ON performance_reviews TO reporting_user;
GRANT SELECT ON audit_logs TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON performance_reviews TO application_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO application_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

INSERT INTO departments (department_name, budget, cost_center_code, is_active, external_id)
VALUES
(
    'Human Resources',
    COALESCE((SELECT SUM(v) FROM (VALUES (150000.00), (50000.00)) AS t(v)), 200000.00),
    'HRM-1001',
    TRUE,
    'DEP-EXT-01'
),
(
    'Engineering',
    CASE WHEN 10 > 5 THEN 1500000.00 ELSE 1000000.00 END,
    'ENG-2002',
    TRUE,
    'DEP-EXT-02'
),
(
    'Sales and Marketing',
    (850000.00 * 1.15) - 50000.00,
    'MKT-3003',
    TRUE,
    'DEP-EXT-03'
),
(
    'Finance & Operations',
    (500000.00 + 120000.00) * 1.05,
    'FIN-4004',
    TRUE,
    'DEP-EXT-04'
);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary_grade, department_id, manager_id, status, is_full_time, notes, passport_number)
VALUES
(
    'Alice',
    'Smith',
    'alice.smith@' || LOWER(REPLACE('Example Company.com', ' ', '')),
    '+1-555-' || LPAD(CAST(FLOOR(0.51 * 900 + 100) AS VARCHAR), 3, '0') || '-0001',
    '2020-01-15',
    'Chief Technology Officer',
    15,
    (SELECT department_id FROM departments WHERE department_name = 'Engineering'),
    NULL,
    'ACTIVE',
    TRUE,
    'Co-founder and technical visionary of the organization',
    'PASS-A87391'
),
(
    'Bob',
    'Jones',
    'bob.jones@' || LOWER(REPLACE('Example Company.com', ' ', '')),
    '+1-555-' || LPAD(CAST(FLOOR(0.62 * 900 + 100) AS VARCHAR), 3, '0') || '-0002',
    '2021-03-22',
    'Engineering Director',
    12,
    (SELECT department_id FROM departments WHERE department_name = 'Engineering'),
    (SELECT employee_id FROM employees WHERE email = 'alice.smith@examplecompany.com'),
    'ACTIVE',
    TRUE,
    'Oversees the software development and platform operations',
    'PASS-B91024'
),
(
    'Charlie',
    'Brown',
    'charlie.brown@' || LOWER(REPLACE('Example Company.com', ' ', '')),
    '+1-555-' || LPAD(CAST(FLOOR(0.73 * 900 + 100) AS VARCHAR), 3, '0') || '-0003',
    '2022-06-01',
    'Principal Software Engineer',
    10,
    (SELECT department_id FROM departments WHERE department_name = 'Engineering'),
    (SELECT employee_id FROM employees WHERE email = 'bob.jones@examplecompany.com'),
    'ACTIVE',
    TRUE,
    'Tech lead for the core microservices and cloud infrastructure development',
    'PASS-C02914'
),
(
    'Diana',
    'Prince',
    'diana.prince@' || LOWER(REPLACE('Example Company.com', ' ', '')),
    '+1-555-' || LPAD(CAST(FLOOR(0.84 * 900 + 100) AS VARCHAR), 3, '0') || '-0004',
    '2019-11-12',
    'HR Director',
    11,
    (SELECT department_id FROM departments WHERE department_name = 'Human Resources'),
    NULL,
    'ACTIVE',
    TRUE,
    'Manages global recruiting, talent retention, and corporate culture initiatives',
    'PASS-D87631'
);

INSERT INTO projects (project_name, description, start_date, estimated_end_date, project_status, allocated_budget, risk_level, priority_score)
VALUES
(
    'Apollo Migration Project',
    'Migrating legacy on-premises applications and bare-metal servers to modern cloud native systems.' || E'\n' || 'Target is AWS with high availability design.',
    '2023-01-10',
    '2024-12-31',
    'IN_PROGRESS',
    500000.00,
    'MEDIUM',
    (SELECT MAX(v) FROM (VALUES (4), (8), (5)) AS t(v))
),
(
    'Jupiter Analytics System',
    'Building a real-time analytics engine to handle billions of telemetry and business events per day.',
    '2023-06-15',
    NULL,
    'IN_PROGRESS',
    750000.00,
    'HIGH',
    (SELECT AVG(v) FROM (VALUES (10), (8)) AS t(v))
),
(
    'Project Phoenix',
    'Emergency business continuity planning and recovery system modeling across multiple regions.',
    '2024-02-01',
    '2024-08-31',
    'PLANNING',
    250000.00,
    'LOW',
    3
);

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocation_percentage, assigned_date, released_date)
VALUES
(
    (SELECT employee_id FROM employees WHERE email = 'charlie.brown@examplecompany.com'),
    (SELECT project_id FROM projects WHERE project_name = 'Apollo Migration Project'),
    'Technical Lead Architect',
    60.00,
    '2023-01-15',
    NULL
),
(
    (SELECT employee_id FROM employees WHERE email = 'charlie.brown@examplecompany.com'),
    (SELECT project_id FROM projects WHERE project_name = 'Jupiter Analytics System'),
    'Senior Consultant Developer',
    40.00,
    '2023-06-20',
    NULL
),
(
    (SELECT employee_id FROM employees WHERE email = 'bob.jones@examplecompany.com'),
    (SELECT project_id FROM projects WHERE project_name = 'Apollo Migration Project'),
    'Sponsor & Delivery Lead',
    20.00,
    '2023-01-10',
    NULL
);

INSERT INTO salaries (employee_id, base_salary, allowance, bonus, deductions, effective_date, is_current, currency, payment_frequency)
VALUES
(
    (SELECT employee_id FROM employees WHERE email = 'alice.smith@examplecompany.com'),
    240000.00,
    15000.00,
    COALESCE((SELECT budget * 0.05 FROM departments WHERE department_name = 'Engineering'), 50000.00),
    0.00,
    '2020-01-15',
    TRUE,
    'USD',
    'MONTHLY'
),
(
    (SELECT employee_id FROM employees WHERE email = 'bob.jones@examplecompany.com'),
    180000.00,
    10000.00,
    30000.00,
    (180000.00 * 0.02),
    '2021-03-22',
    TRUE,
    'USD',
    'MONTHLY'
),
(
    (SELECT employee_id FROM employees WHERE email = 'charlie.brown@examplecompany.com'),
    145000.00,
    8000.00,
    15000.00,
    0.00,
    '2022-06-01',
    TRUE,
    'USD',
    'MONTHLY'
),
(
    (SELECT employee_id FROM employees WHERE email = 'diana.prince@examplecompany.com'),
    160000.00,
    12000.00,
    20000.00,
    0.00,
    '2019-11-12',
    TRUE,
    'USD',
    'MONTHLY'
);

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, comments, improvement_plan, review_period_start, review_period_end, is_finalized)
VALUES
(
    (SELECT employee_id FROM employees WHERE email = 'charlie.brown@examplecompany.com'),
    (SELECT employee_id FROM employees WHERE email = 'bob.jones@examplecompany.com'),
    '2023-12-15',
    5,
    'Excellent work on migrating core services to AWS without any major outages. Highly reliable and innovative solutions proposed.',
    'Continue mentorship of junior engineers in the engineering department.',
    '2023-01-01',
    '2023-12-31',
    TRUE
),
(
    (SELECT employee_id FROM employees WHERE email = 'bob.jones@examplecompany.com'),
    (SELECT employee_id FROM employees WHERE email = 'alice.smith@examplecompany.com'),
    '2023-12-18',
    4,
    'Successfully aligned engineering deliverables with corporate strategies. High marks on system availability metrics throughout the year.',
    'Work on optimization of cloud infrastructure cost patterns next year.',
    '2023-01-01',
    '2023-12-31',
    TRUE
);

INSERT INTO audit_logs (table_name, action_type, record_id, old_value, new_value, changed_by, ip_address)
VALUES
(
    'employees',
    'INSERT',
    (SELECT employee_id FROM employees WHERE email = 'alice.smith@examplecompany.com'),
    NULL,
    '{"first_name": "Alice", "last_name": "Smith", "action": "initial migration sequence"}',
    'migration_manager_process',
    '127.0.0.1'
),
(
    'employees',
    'INSERT',
    (SELECT employee_id FROM employees WHERE email = 'bob.jones@examplecompany.com'),
    NULL,
    '{"first_name": "Bob", "last_name": "Jones", "action": "initial migration sequence"}',
    'migration_manager_process',
    '127.0.0.1'
);