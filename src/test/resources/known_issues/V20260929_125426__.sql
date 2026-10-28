ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS fk_department_manager;

DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS department_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS job_positions;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS hr_manager;
DROP USER IF EXISTS payroll_clerk;
DROP USER IF EXISTS auditor;

CREATE USER hr_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER payroll_clerk WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0.00),
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE job_positions (
    position_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    min_salary NUMERIC(12, 2) NOT NULL,
    max_salary NUMERIC(12, 2) NOT NULL,
    requirements TEXT,
    grade_level INTEGER CHECK (grade_level >= 1 AND grade_level <= 15),
    CONSTRAINT chk_salary_range CHECK (max_salary >= min_salary)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    birth_date DATE NOT NULL,
    assigned_status VARCHAR(20) DEFAULT 'ACTIVE',
    hire_date DATE NOT NULL CHECK (hire_date >= '2000-01-01'),
    department_id INTEGER REFERENCES departments(department_id),
    position_id INTEGER REFERENCES job_positions(position_id),
    status VARCHAR(20) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'SUSPENDED', 'TERMINATED', 'LEAVE_OF_ABSENCE')),
    performance_score NUMERIC(3, 2) DEFAULT 3.00 CHECK (performance_score >= 1.00 AND performance_score <= 5.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_age CHECK (birth_date <= hire_date - INTERVAL '18 years')
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    base_amount NUMERIC(12, 2) NOT NULL CHECK (base_amount > 0.00),
    allowances NUMERIC(12, 2) DEFAULT 0.00 CHECK (allowances >= 0.00),
    deductions NUMERIC(12, 2) DEFAULT 0.00 CHECK (deductions >= 0.00),
    tax_rate NUMERIC(4, 3) DEFAULT 0.200 CHECK (tax_rate >= 0.000 AND tax_rate <= 0.999),
    calculated_net_pay NUMERIC(12, 2) NOT NULL CHECK (calculated_net_pay >= 0.00),
    pay_date DATE NOT NULL,
    payment_method VARCHAR(50) DEFAULT 'BANK_TRANSFER' CHECK (payment_method IN ('BANK_TRANSFER', 'CHECK', 'CASH'))
);

CREATE TABLE department_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0.00),
    start_date DATE NOT NULL,
    end_date DATE CHECK (end_date >= start_date),
    status VARCHAR(30) DEFAULT 'PLANNING' CHECK (status IN ('PLANNING', 'IN_PROGRESS', 'COMPLETED', 'ON_HOLD', 'CANCELLED')),
    CONSTRAINT chk_project_budget CHECK (budget <= 50000000.00)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES department_projects(project_id),
    role VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00 CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00),
    assigned_at DATE NOT NULL DEFAULT CURRENT_DATE,
    released_at DATE CHECK (released_at >= assigned_at)
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL DEFAULT CURRENT_DATE,
    strengths TEXT,
    areas_of_improvement TEXT,
    rating_integrity INTEGER CHECK (rating_integrity >= 1 AND rating_integrity <= 5),
    rating_delivery INTEGER CHECK (rating_delivery >= 1 AND rating_delivery <= 5),
    rating_collaboration INTEGER CHECK (rating_collaboration >= 1 AND rating_collaboration <= 5),
    overall_score NUMERIC(3, 2) NOT NULL CHECK (overall_score >= 1.00 AND overall_score <= 5.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    original_data TEXT,
    new_data TEXT,
    client_ip VARCHAR(45)
);

ALTER TABLE departments ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

INSERT INTO job_positions (title, min_salary, max_salary, requirements, grade_level) VALUES
('Chief Executive Officer', 150000.00, 300000.00, 'Requires 15+ years of strategic management experience and executive leadership capabilities.', 15),
('Senior Software Architect', 110000.00, 180000.00, 'Requires 10+ years of software design, database optimizations, and distributed paradigms.', 12),
('Lead HR Specialist', 70000.00, 110000.00, 'Requires 7+ years in organizational management, labor mediation, and talent acquisition structures.', 9),
('Senior Payroll Accountant', 65000.00, 95000.00, 'Requires CPP designation, 5+ years of taxation analysis and payroll operations.', 8),
('Junior Software Engineer', 55000.00, 85000.00, 'Requires CS degree, familiarity with procedural languages and relational schema concepts.', 5);

INSERT INTO departments (department_name, budget, description, is_active) VALUES
('Executive Suite', 1200000.00, 'Strategic governance body coordinating corporate vision and departmental initiatives.', TRUE),
('Engineering & Technology', 4500000.00, 'Development core creating software systems and managing computational framework architectures.', TRUE),
('Human Resources & Talents', 800000.00, 'Department managing human asset sourcing, onboarding pipelines, and operational policy structures.', TRUE),
('Finance & Accounting', 1500000.00, 'Finance wing overseeing accounting streams, payroll logistics, and annual audits.', TRUE);

INSERT INTO employees (first_name, last_name, email, phone_number, birth_date, hire_date, department_id, position_id, status, performance_score) VALUES
(
    'Alexander',
    'Hamilton',
    LOWER(CONCAT('alexander', '.', 'hamilton', '@', 'enterprise-domain.com')),
    '+1-555-0100-EXT-' || CAST(FLOOR(RANDOM() * 9000 + 1000) AS VARCHAR),
    CAST('1975-01-11' AS DATE),
    CAST('2015-03-12' AS DATE),
    (SELECT department_id FROM departments WHERE department_name = 'Executive Suite'),
    (SELECT position_id FROM job_positions WHERE title = 'Chief Executive Officer'),
    'ACTIVE',
    4.85
),
(
    'Ada',
    'Lovelace',
    LOWER(CONCAT('ada', '.', 'lovelace', '@', 'enterprise-domain.com')),
    '+1-555-0200-EXT-' || CAST(FLOOR(RANDOM() * 9000 + 1000) AS VARCHAR),
    CAST('1985-12-10' AS DATE),
    CAST('2017-06-18' AS DATE),
    (SELECT department_id FROM departments WHERE department_name = 'Engineering & Technology'),
    (SELECT position_id FROM job_positions WHERE title = 'Senior Software Architect'),
    'ACTIVE',
    4.95
),
(
    'Emmeline',
    'Pankhurst',
    LOWER(CONCAT('emmeline', '.', 'pankhurst', '@', 'enterprise-domain.com')),
    '+1-555-0300-EXT-' || CAST(FLOOR(RANDOM() * 9000 + 1000) AS VARCHAR),
    CAST('1980-07-15' AS DATE),
    CAST('2019-09-01' AS DATE),
    (SELECT department_id FROM departments WHERE department_name = 'Human Resources & Talents'),
    (SELECT position_id FROM job_positions WHERE title = 'Lead HR Specialist'),
    'ACTIVE',
    4.20
),
(
    'Charles',
    'Babbage',
    LOWER(CONCAT('charles', '.', 'babbage', '@', 'enterprise-domain.com')),
    '+1-555-0400-EXT-' || CAST(FLOOR(RANDOM() * 9000 + 1000) AS VARCHAR),
    CAST('1998-12-26' AS DATE),
    CAST('2021-02-15' AS DATE),
    (SELECT department_id FROM departments WHERE department_name = 'Engineering & Technology'),
    (SELECT position_id FROM job_positions WHERE title = 'Junior Software Engineer'),
    'ACTIVE',
    3.80
),
(
    'Grace',
    'Hopper',
    LOWER(CONCAT('grace', '.', 'hopper', '@', 'enterprise-domain.com')),
    '+1-555-0500-EXT-' || CAST(FLOOR(RANDOM() * 9000 + 1000) AS VARCHAR),
    CAST('1982-12-09' AS DATE),
    CAST('2016-01-15' AS DATE),
    (SELECT department_id FROM departments WHERE department_name = 'Engineering & Technology'),
    (SELECT position_id FROM job_positions WHERE title = 'Senior Software Architect'),
    'ACTIVE',
    5.00
);

UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE last_name = 'Hamilton') WHERE department_name = 'Executive Suite';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE last_name = 'Lovelace') WHERE department_name = 'Engineering & Technology';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE last_name = 'Pankhurst') WHERE department_name = 'Human Resources & Talents';

INSERT INTO salaries (employee_id, base_amount, allowances, deductions, tax_rate, calculated_net_pay, pay_date, payment_method)
SELECT
    e.employee_id,
    jp.min_salary + (jp.max_salary - jp.min_salary) * (e.performance_score - 1.0) / 4.0 AS base_amount,
    1800.00 AS allowances,
    420.00 AS deductions,
    0.215 AS tax_rate,
    ((jp.min_salary + (jp.max_salary - jp.min_salary) * (e.performance_score - 1.0) / 4.0) + 1800.00 - 420.00) * (1.000 - 0.215) AS calculated_net_pay,
    CAST('2023-11-30' AS DATE) AS pay_date,
    'BANK_TRANSFER' AS payment_method
FROM employees e
JOIN job_positions jp ON e.position_id = jp.position_id;

INSERT INTO department_projects (project_name, department_id, budget, start_date, end_date, status) VALUES
(
    'Project Phoenix - Core Infrastructure Migration',
    (SELECT department_id FROM departments WHERE department_name = 'Engineering & Technology'),
    750000.00,
    CAST('2023-01-15' AS DATE),
    CAST('2024-06-30' AS DATE),
    'IN_PROGRESS'
),
(
    'HR Revamp 2024 - Wellness & Efficiency Initiative',
    (SELECT department_id FROM departments WHERE department_name = 'Human Resources & Talents'),
    120000.00,
    CAST('2023-09-01' AS DATE),
    CAST('2024-03-31' AS DATE),
    'IN_PROGRESS'
);

INSERT INTO project_assignments (employee_id, project_id, role, allocation_percentage, assigned_at) VALUES
(
    (SELECT employee_id FROM employees WHERE last_name = 'Lovelace'),
    (SELECT project_id FROM department_projects WHERE project_name = 'Project Phoenix - Core Infrastructure Migration'),
    'Lead System Architect',
    80.00,
    CAST('2023-01-15' AS DATE)
),
(
    (SELECT employee_id FROM employees WHERE last_name = 'Babbage'),
    (SELECT project_id FROM department_projects WHERE project_name = 'Project Phoenix - Core Infrastructure Migration'),
    'Backend Developer',
    100.00,
    CAST('2023-01-15' AS DATE)
),
(
    (SELECT employee_id FROM employees WHERE last_name = 'Pankhurst'),
    (SELECT project_id FROM department_projects WHERE project_name = 'HR Revamp 2024 - Wellness & Efficiency Initiative'),
    'Program Director',
    50.00,
    CAST('2023-09-01' AS DATE)
);

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, strengths, areas_of_improvement, rating_integrity, rating_delivery, rating_collaboration, overall_score) VALUES
(
    (SELECT employee_id FROM employees WHERE last_name = 'Babbage'),
    (SELECT employee_id FROM employees WHERE last_name = 'Lovelace'),
    CAST('2023-12-01' AS DATE),
    'Highly diligent developer with excellent system integration focus and active learning attitude.',
    'Should deepen practical understanding of fault-tolerance frameworks and distributed locking patterns.',
    4,
    4,
    5,
    (4.0 * 0.35 + 4.0 * 0.45 + 5.0 * 0.20)
);

INSERT INTO audit_logs (table_name, operation_type, performed_by, original_data, new_data, client_ip) VALUES
('employees', 'INSERT', 'migration_system', NULL, 'Initial execution of relational HR tables and bootstrap employee allocations', '127.0.0.1');

UPDATE employees e
SET performance_score = (
    SELECT 
        COALESCE(
            ROUND(
                (CAST(pr.rating_integrity AS NUMERIC) * 0.35) + 
                (CAST(pr.rating_delivery AS NUMERIC) * 0.45) + 
                (CAST(pr.rating_collaboration AS NUMERIC) * 0.20), 
                2
            ), 
            e.performance_score
        )
    FROM performance_reviews pr
    WHERE pr.employee_id = e.employee_id
    ORDER BY pr.review_date DESC
    LIMIT 1
)
WHERE EXISTS (
    SELECT 1 FROM performance_reviews pr WHERE pr.employee_id = e.employee_id
);

UPDATE department_projects dp
SET budget = dp.budget * (
    1.0 + (
        SELECT COALESCE(SUM(pa.allocation_percentage) / 1000.0, 0.0)
        FROM project_assignments pa
        WHERE pa.project_id = dp.project_id
    )
)
WHERE dp.status = 'IN_PROGRESS';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON job_positions TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO hr_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON performance_reviews TO hr_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_manager;

GRANT SELECT ON employees TO payroll_clerk;
GRANT SELECT ON departments TO payroll_clerk;
GRANT SELECT ON job_positions TO payroll_clerk;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO payroll_clerk;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO payroll_clerk;

GRANT SELECT ON employees TO auditor;
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON job_positions TO auditor;
GRANT SELECT ON salaries TO auditor;
GRANT SELECT ON department_projects TO auditor;
GRANT SELECT ON project_assignments TO auditor;
GRANT SELECT ON performance_reviews TO auditor;
GRANT SELECT, INSERT ON audit_logs TO auditor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO auditor;