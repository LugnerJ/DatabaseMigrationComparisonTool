DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS financial_transactions;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_reporting_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    manager_name VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0.00)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'active',
    performance_score INTEGER DEFAULT 3,
    system_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary CHECK (salary > 0.00),
    CONSTRAINT chk_status CHECK (status IN ('active', 'suspended', 'terminated', 'on_leave')),
    CONSTRAINT chk_performance CHECK (performance_score BETWEEN 1 AND 5)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    allocated_budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'planning',
    description TEXT,
    CONSTRAINT chk_project_budget CHECK (budget > 0.00),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_status CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled'))
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_assigned VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocation CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00)
);

CREATE TABLE financial_transactions (
    transaction_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    project_id INTEGER REFERENCES projects(project_id),
    transaction_type VARCHAR(10) NOT NULL,
    amount NUMERIC(15, 2) NOT NULL,
    transaction_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(500),
    is_approved BOOLEAN DEFAULT FALSE,
    CONSTRAINT chk_transaction_type CHECK (transaction_type IN ('credit', 'debit')),
    CONSTRAINT chk_transaction_amount CHECK (amount > 0.00)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    executed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    execution_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data JSONB,
    new_data JSONB
);

INSERT INTO departments (department_name, budget, manager_name) VALUES
('Engineering', 5000000.00, 'Alice Smith'),
('Sales', 2000000.00, 'Bob Johnson'),
('Marketing', 1500000.00, 'Charlie Brown'),
('Human Resources', 800000.00, 'Diana Prince'),
('Finance', 1200000.00, 'Evan Wright');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, status, performance_score, system_notes)
SELECT
    d.department_id,
    names.first_name,
    names.last_name,
    LOWER(names.first_name || '.' || names.last_name || '.' || REPLACE(LOWER(d.department_name), ' ', '') || '@company.com') AS email,
    CASE
        WHEN d.department_name = 'Engineering' THEN 80000.00 + (RANDOM() * 40000.00)
        WHEN d.department_name = 'Sales' THEN 50000.00 + (RANDOM() * 30000.00)
        WHEN d.department_name = 'Marketing' THEN 45000.00 + (RANDOM() * 25000.00)
        WHEN d.department_name = 'Finance' THEN 60000.00 + (RANDOM() * 35000.00)
        ELSE 40000.00 + (RANDOM() * 15000.00)
    END::NUMERIC(12, 2) AS salary,
    CURRENT_DATE - (INTERVAL '1 day' * (100 + (RANDOM() * 1000)::INT)) AS hire_date,
    'active' AS status,
    (1 + (RANDOM() * 4)::INT) AS performance_score,
    'Auto-generated profile during DB migration. Initial base salary determined by department scale: ' || d.department_name AS system_notes
FROM departments d
CROSS JOIN (
    VALUES
    ('John', 'Doe'), ('Jane', 'Miller'), ('Michael', 'Davis'), ('Emily', 'Wilson'),
    ('David', 'Taylor'), ('Sarah', 'Anderson'), ('James', 'Thomas'), ('Jessica', 'Jackson'),
    ('Robert', 'White'), ('Karen', 'Harris'), ('William', 'Martin'), ('Nancy', 'Thompson')
) AS names(first_name, last_name)
WHERE d.department_id IS NOT NULL;

INSERT INTO projects (project_name, budget, allocated_budget, start_date, end_date, status, description)
VALUES
(
    'Project Apollo',
    1200000.00,
    0.00,
    CURRENT_DATE - INTERVAL '30 days',
    CURRENT_DATE + INTERVAL '335 days',
    'active',
    'Next-gen platform scaling project'
),
(
    'Project Zeus',
    850000.00,
    0.00,
    CURRENT_DATE - INTERVAL '60 days',
    CURRENT_DATE + INTERVAL '120 days',
    'active',
    'Legacy infrastructure virtualization and optimization initiative'
),
(
    'Project Hermes',
    300000.00,
    0.00,
    CURRENT_DATE + INTERVAL '15 days',
    CURRENT_DATE + INTERVAL '180 days',
    'planning',
    'Internal tool improvement and automated pipelines'
),
(
    'Project Athena',
    450000.00,
    0.00,
    CURRENT_DATE - INTERVAL '120 days',
    CURRENT_DATE - INTERVAL '10 days',
    'completed',
    'Analytics engine for business intelligence'
);

INSERT INTO employee_projects (employee_id, project_id, role_assigned, allocation_percentage, assigned_date)
SELECT
    e.employee_id,
    p.project_id,
    CASE
        WHEN e.performance_score >= 4 THEN 'Lead Engineer'
        WHEN e.salary > 80000 THEN 'Senior Architect'
        ELSE 'Contributor'
    END AS role_assigned,
    CASE
        WHEN e.performance_score = 5 THEN 100.00
        ELSE 50.00
    END AS allocation_percentage,
    p.start_date AS assigned_date
FROM employees e
CROSS JOIN projects p
WHERE (e.department_id IN (SELECT department_id FROM departments WHERE department_name = 'Engineering') AND p.project_name IN ('Project Apollo', 'Project Zeus'))
   OR (e.department_id IN (SELECT department_id FROM departments WHERE department_name = 'Sales') AND p.project_name = 'Project Hermes')
LIMIT 25;

UPDATE projects p
SET allocated_budget = COALESCE((
    SELECT SUM((e.salary * (ep.allocation_percentage / 100.00))::NUMERIC(15, 2))
    FROM employee_projects ep
    JOIN employees e ON ep.employee_id = e.employee_id
    WHERE ep.project_id = p.project_id
), 0.00);

INSERT INTO financial_transactions (department_id, project_id, transaction_type, amount, transaction_date, description, is_approved)
SELECT
    d.department_id,
    p.project_id,
    CASE WHEN MOD(d.department_id + COALESCE(p.project_id, 1), 2) = 0 THEN 'credit' ELSE 'debit' END AS transaction_type,
    (5000.00 + (RANDOM() * 25000.00))::NUMERIC(15, 2) AS amount,
    CURRENT_TIMESTAMP - (INTERVAL '1 hour' * (RANDOM() * 500)::INT) AS transaction_date,
    'Financial transfer for ' || COALESCE(p.project_name, 'general ops') || ' under department ' || d.department_name AS description,
    CASE WHEN (RANDOM() * 10) > 2 THEN TRUE ELSE FALSE END AS is_approved
FROM departments d
LEFT JOIN projects p ON (p.budget < d.budget * 0.5)
WHERE d.department_id IS NOT NULL;

UPDATE departments d
SET budget = budget + COALESCE((
    SELECT SUM(CASE WHEN transaction_type = 'credit' THEN amount ELSE -amount END)
    FROM financial_transactions f
    WHERE f.department_id = d.department_id AND f.is_approved = TRUE
), 0.00);

INSERT INTO audit_logs (table_name, action_type, executed_by, old_data, new_data)
SELECT
    'departments' AS table_name,
    'UPDATE' AS action_type,
    'migration_system' AS executed_by,
    ('{"budget": ' || (budget - 50000)::TEXT || '}')::jsonb AS old_data,
    ('{"budget": ' || budget::TEXT || '}')::jsonb AS new_data
FROM departments;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reporting_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;