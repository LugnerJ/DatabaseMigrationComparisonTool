DROP USER IF EXISTS erp_admin;
DROP USER IF EXISTS erp_analyst;
DROP USER IF EXISTS erp_auditor;

CREATE USER erp_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS financial_transactions;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    cost_center_code VARCHAR(50) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0.00 AND budget <= 100000000.00),
    CONSTRAINT chk_cost_center_format CHECK (cost_center_code ~ '^[A-Z]{3}-[0-9]{4}$')
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    performance_score INTEGER DEFAULT 3,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    security_clearance_level INTEGER DEFAULT 1,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_salary CHECK (salary >= 30000.00 AND salary <= 500000.00),
    CONSTRAINT chk_employee_dates CHECK (termination_date IS NULL OR termination_date >= hire_date),
    CONSTRAINT chk_performance_range CHECK (performance_score >= 1 AND performance_score <= 5),
    CONSTRAINT chk_security_level CHECK (security_clearance_level BETWEEN 1 AND 5),
    CONSTRAINT chk_status_values CHECK (status IN ('ACTIVE', 'ON_LEAVE', 'TERMINATED', 'SUSPENDED'))
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL UNIQUE,
    description TEXT,
    allocated_budget NUMERIC(15, 2) NOT NULL,
    spent_budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE NOT NULL,
    estimated_end_date DATE NOT NULL,
    actual_end_date DATE,
    lead_emp_id INTEGER REFERENCES employees(emp_id),
    complexity_rating INTEGER DEFAULT 1,
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_budget CHECK (allocated_budget > 0.00),
    CONSTRAINT chk_spent_budget CHECK (spent_budget >= 0.00 AND spent_budget <= allocated_budget * 1.5),
    CONSTRAINT chk_project_dates CHECK (estimated_end_date >= start_date),
    CONSTRAINT chk_actual_end_date CHECK (actual_end_date IS NULL OR actual_end_date >= start_date),
    CONSTRAINT chk_complexity CHECK (complexity_rating BETWEEN 1 AND 10),
    CONSTRAINT chk_project_status CHECK (project_status IN ('PLANNING', 'ACTIVE', 'PAUSED', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    emp_id INTEGER NOT NULL REFERENCES employees(emp_id),
    assignment_role VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    released_at TIMESTAMP WITHOUT TIME ZONE,
    weekly_hours_cap INTEGER DEFAULT 40,
    CONSTRAINT chk_allocation CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00),
    CONSTRAINT chk_weekly_hours CHECK (weekly_hours_cap > 0 AND weekly_hours_cap <= 80),
    CONSTRAINT uq_project_emp UNIQUE (project_id, emp_id)
);

CREATE TABLE financial_transactions (
    transaction_id SERIAL PRIMARY KEY,
    source_dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
    target_dept_id INTEGER REFERENCES departments(dept_id),
    amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    reference_project_id INTEGER REFERENCES projects(project_id),
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    recorded_by INTEGER REFERENCES employees(emp_id),
    approval_status VARCHAR(30) DEFAULT 'PENDING',
    reconciliation_token VARCHAR(100),
    CONSTRAINT chk_transaction_amount CHECK (amount > 0.00),
    CONSTRAINT chk_transaction_type CHECK (transaction_type IN ('DEPT_TRANSFER', 'PROJECT_FUNDING', 'EXTERNAL_EXPENSE', 'REVENUE_ALLOCATION')),
    CONSTRAINT chk_approval_status CHECK (approval_status IN ('PENDING', 'APPROVED', 'REJECTED', 'FLAGGED')),
    CONSTRAINT chk_self_transfer CHECK (source_dept_id <> target_dept_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_row_id INTEGER NOT NULL,
    old_state_summary TEXT,
    new_state_summary TEXT,
    severity_level VARCHAR(20) DEFAULT 'INFO',
    ip_address VARCHAR(50) DEFAULT '127.0.0.1',
    client_application VARCHAR(255),
    CONSTRAINT chk_operation_type CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    CONSTRAINT chk_severity_level CHECK (severity_level IN ('INFO', 'WARNING', 'CRITICAL', 'SECURITY_ALERT'))
);

ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE financial_transactions ADD COLUMN internal_notes TEXT;

INSERT INTO departments (dept_name, budget, cost_center_code, is_active, description) VALUES
('Human Resources', 250000.00, 'HRD-1001', TRUE, 'Handles personnel, recruitment, and benefits management'),
('Engineering', 1500000.00, 'ENG-2002', TRUE, 'Core product development, research, and technical deployment'),
('Finance & Treasury', 850000.00, 'FIN-3003', TRUE, 'Corporate financial strategy, allocation, and audit tracking'),
('Legal & Compliance', 400000.00, 'LGL-4004', TRUE, 'Regulatory oversight and contractual risk management'),
('Marketing', 600000.00, 'MKT-5005', TRUE, 'Global outbound campaigns, public relations, and branding');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, performance_score, status, security_clearance_level, middle_name)
VALUES
('John', 'Doe', 'john.doe@company.internal', '2020-01-15', 120000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'), 4, 'ACTIVE', 3, 'William'),
('Jane', 'Smith', 'jane.smith@company.internal', '2019-03-10', 145000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'), 5, 'ACTIVE', 4, 'Elizabeth'),
('Alice', 'Johnson', 'alice.johnson@company.internal', '2021-06-01', 95000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Finance & Treasury'), 3, 'ACTIVE', 2, 'Marie'),
('Bob', 'Miller', 'bob.miller@company.internal', '2018-11-22', 180000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Finance & Treasury'), 4, 'ACTIVE', 5, 'Franklin'),
('Charlie', 'Brown', 'charlie.brown@company.internal', '2022-02-15', 85000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Human Resources'), 3, 'ACTIVE', 1, 'Linus'),
('Diana', 'Prince', 'diana.prince@company.internal', '2015-08-08', 220000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Legal & Compliance'), 5, 'ACTIVE', 5, 'Themyscira');

INSERT INTO projects (title, description, allocated_budget, spent_budget, start_date, estimated_end_date, lead_emp_id, complexity_rating, project_status)
VALUES
('Project Apollo', 'Next-generation cloud infrastructure migration', 500000.00, 125000.00, '2023-01-01', '2024-06-30', (SELECT emp_id FROM employees WHERE email = 'jane.smith@company.internal'), 8, 'ACTIVE'),
('Project Titan', 'Internal microservices refactoring and performance tuning', 250000.00, 45000.00, '2023-05-15', '2024-03-31', (SELECT emp_id FROM employees WHERE email = 'john.doe@company.internal'), 6, 'ACTIVE'),
('Audit Consolidation 2024', 'Streamlining financial reporting across all sub-entities', 150000.00, 0.00, '2023-11-01', '2024-04-30', (SELECT emp_id FROM employees WHERE email = 'alice.johnson@company.internal'), 4, 'PLANNING');

INSERT INTO project_assignments (project_id, emp_id, assignment_role, allocation_percentage, weekly_hours_cap)
VALUES
((SELECT project_id FROM projects WHERE title = 'Project Apollo'), (SELECT emp_id FROM employees WHERE email = 'jane.smith@company.internal'), 'Lead Architect', 80.00, 32),
((SELECT project_id FROM projects WHERE title = 'Project Apollo'), (SELECT emp_id FROM employees WHERE email = 'john.doe@company.internal'), 'Senior Dev', 50.00, 20),
((SELECT project_id FROM projects WHERE title = 'Project Titan'), (SELECT emp_id FROM employees WHERE email = 'john.doe@company.internal'), 'Lead Dev', 50.00, 20),
((SELECT project_id FROM projects WHERE title = 'Audit Consolidation 2024'), (SELECT emp_id FROM employees WHERE email = 'alice.johnson@company.internal'), 'Lead Auditor', 100.00, 40);

INSERT INTO financial_transactions (source_dept_id, target_dept_id, amount, transaction_type, reference_project_id, recorded_by, approval_status, reconciliation_token, internal_notes)
VALUES
(
    (SELECT dept_id FROM departments WHERE dept_name = 'Finance & Treasury'),
    (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'),
    127500.00,
    'DEPT_TRANSFER',
    NULL,
    (SELECT emp_id FROM employees WHERE email = 'alice.johnson@company.internal'),
    'APPROVED',
    'TX-REC-100918-001',
    'Annual standard IT infrastructure support allocation'
),
(
    (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'),
    NULL,
    12000.50,
    'EXTERNAL_EXPENSE',
    (SELECT project_id FROM projects WHERE title = 'Project Apollo'),
    (SELECT emp_id FROM employees WHERE email = 'john.doe@company.internal'),
    'APPROVED',
    'TX-EXP-100918-002',
    'SaaS subscription licensing fee'
);

UPDATE projects
SET spent_budget = (
    SELECT COALESCE(SUM(amount), 0.00) 
    FROM financial_transactions 
    WHERE reference_project_id = projects.project_id
) + (
    SELECT COALESCE(SUM(e.salary / 2080 * pa.weekly_hours_cap * 12), 0.00)
    FROM project_assignments pa
    JOIN employees e ON pa.emp_id = e.emp_id
    WHERE pa.project_id = projects.project_id
)
WHERE project_status IN ('ACTIVE', 'PLANNING');

INSERT INTO audit_logs (table_name, operation_type, affected_row_id, old_state_summary, new_state_summary, severity_level, client_application)
VALUES
('departments', 'INSERT', (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'), NULL, 'New Cost Center code assigned: ENG-2002', 'INFO', 'ERP_MIGRATION_V16'),
('employees', 'INSERT', (SELECT emp_id FROM employees WHERE email = 'jane.smith@company.internal'), NULL, 'User hired with level 4 clearance', 'INFO', 'ERP_MIGRATION_V16'),
('projects', 'UPDATE', (SELECT project_id FROM projects WHERE title = 'Project Apollo'), 'spent_budget=125000.00', 'spent_budget recalculated using analytical cost aggregation model', 'WARNING', 'ERP_COST_ENGINE_v1');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin;

GRANT SELECT ON TABLE departments TO erp_analyst;
GRANT SELECT ON TABLE employees TO erp_analyst;
GRANT SELECT, UPDATE ON TABLE projects TO erp_analyst;
GRANT SELECT ON TABLE project_assignments TO erp_analyst;
GRANT SELECT, INSERT ON TABLE financial_transactions TO erp_analyst;

GRANT SELECT ON TABLE departments TO erp_auditor;
GRANT SELECT ON TABLE employees TO erp_auditor;
GRANT SELECT ON TABLE projects TO erp_auditor;
GRANT SELECT ON TABLE project_assignments TO erp_auditor;
GRANT SELECT ON TABLE financial_transactions TO erp_auditor;
GRANT SELECT, INSERT ON TABLE audit_logs TO erp_auditor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_analyst;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO erp_auditor;