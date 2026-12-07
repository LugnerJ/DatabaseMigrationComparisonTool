DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_writer_user;
DROP USER IF EXISTS app_reader_user;

CREATE USER app_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(5, 2) DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE financial_records (
    record_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    amount NUMERIC(15, 2) NOT NULL,
    transaction_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    description TEXT,
    balance_impact VARCHAR(20) NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    executed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    executed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    payload VARCHAR(2000)
);
COMMIT;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;
ALTER TABLE employees ADD COLUMN termination_date DATE DEFAULT NULL;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';

INSERT INTO departments (name, budget) VALUES
('Engineering Support Services', (1250000.00 + (15000.00 * 3.5))),
('Research and Development Division', (3400000.00 - (50000.00 / 2.0))),
('Global Sales and Marketing', ((500000.00 * 2.2) + (12000.00 * 1.5))),
('Human Resources and Talent Acquisition', 450000.00),
('Executive Leadership and Operations', (850000.00 + 45000.50));

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, is_active)
SELECT 
    d.department_id,
    'EmpFirst_' || d.department_id || '_A',
    'EmpLast_' || d.department_id || '_B',
    LOWER('emp_' || d.department_id || '_a.development@corporation.com'),
    CURRENT_DATE - (INTERVAL '1 day' * (d.department_id * 120))::interval,
    CASE 
        WHEN d.budget > 2000000 THEN (120000.00 + (d.department_id * 1500.00))
        WHEN d.budget > 1000000 THEN (85000.00 + (d.department_id * 1200.00))
        ELSE (55000.00 + (d.department_id * 800.00))
    END,
    TRUE
FROM departments d;

INSERT INTO projects (name, code, start_date, end_date, budget, priority_level) VALUES
('Project Alpha Core Architecture', 'PROJ-ALPHA-101', CURRENT_DATE - INTERVAL '6 months', CURRENT_DATE + INTERVAL '12 months', 750000.00, 'HIGH'),
('Project Beta Analytics Engine', 'PROJ-BETA-202', CURRENT_DATE - INTERVAL '2 months', CURRENT_DATE + INTERVAL '6 months', 450000.00, 'MEDIUM'),
('Project Gamma Security Firewall', 'PROJ-GAMMA-303', CURRENT_DATE - INTERVAL '1 month', CURRENT_DATE + INTERVAL '18 months', 1200000.00, 'CRITICAL'),
('Project Delta Resource Planning', 'PROJ-DELTA-404', CURRENT_DATE, CURRENT_DATE + INTERVAL '3 months', 150000.00, 'LOW');

INSERT INTO employee_projects (employee_id, project_id, role, hours_allocated)
SELECT 
    e.employee_id,
    p.project_id,
    CASE 
        WHEN e.salary > 100000 THEN 'Lead Enterprise Architect & Solution Coordinator'
        WHEN e.salary > 80000 THEN 'Senior Principal Software Engineer & Deliverable Owner'
        ELSE 'Junior Database associate & Developer support tier'
    END,
    CASE 
        WHEN p.priority_level = 'CRITICAL' THEN 38.50
        WHEN p.priority_level = 'HIGH' THEN 30.00
        WHEN p.priority_level = 'MEDIUM' THEN 20.00
        ELSE 10.00
    END
FROM employees e
CROSS JOIN projects p
WHERE e.is_active = TRUE AND (e.employee_id + p.project_id) % 2 = 0;

INSERT INTO financial_records (department_id, amount, transaction_date, description, balance_impact)
SELECT 
    d.department_id,
    (d.budget * (0.05 + (0.01 * d.department_id))),
    CURRENT_TIMESTAMP - (INTERVAL '1 hour' * (d.department_id * 4)),
    'Annual allocated operational and tooling overhead expense cycle code: ' || d.name,
    CASE 
        WHEN d.department_id % 2 = 0 THEN 'CREDIT_ALLOCATION'
        ELSE 'DEBIT_EXPENDITURE'
    END
FROM departments d;
COMMIT;
INSERT INTO audit_logs (table_name, action, executed_by, executed_at, payload)
VALUES 
('departments', 'INITIAL_MIGRATION_INSERT', CURRENT_USER, CURRENT_TIMESTAMP, 'Executed bulk insertion inside the initial schema table definition scripts'),
('employees', 'INITIAL_MIGRATION_INSERT', CURRENT_USER, CURRENT_TIMESTAMP, 'Successfully processed default employee profiles structured on organizational roles'),
('projects', 'INITIAL_MIGRATION_INSERT', CURRENT_USER, CURRENT_TIMESTAMP, 'Configured software development lifecycles with strict constraint policies');

GRANT USAGE ON SCHEMA public TO app_writer_user;
GRANT USAGE ON SCHEMA public TO app_reader_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reader_user;

UPDATE departments 
SET budget = budget - (
    SELECT COALESCE(SUM(fr.amount), 0.00) 
    FROM financial_records fr 
    WHERE fr.department_id = departments.department_id AND fr.balance_impact = 'DEBIT_EXPENDITURE'
)
WHERE EXISTS (
    SELECT 1 
    FROM financial_records fr 
    WHERE fr.department_id = departments.department_id
);