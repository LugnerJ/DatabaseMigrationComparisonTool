DROP VIEW IF EXISTS employee_details_view;
DROP VIEW IF EXISTS project_budget_summary_view;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_readwrite;
DROP ROLE IF EXISTS migration_admin;

CREATE ROLE migration_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    uuid_identifier UUID NOT NULL UNIQUE,
    name VARCHAR(150) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL UNIQUE,
    code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(30) DEFAULT 'PLANNING',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    manager_id BIGINT REFERENCES employees(id),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id BIGINT REFERENCES employees(id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(id) ON DELETE CASCADE,
    role_in_project VARCHAR(100) NOT NULL,
    hours_allocated INTEGER DEFAULT 40,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT REFERENCES employees(id) ON DELETE CASCADE,
    amount NUMERIC(12, 2) NOT NULL,
    effective_date DATE NOT NULL,
    payment_frequency VARCHAR(20) DEFAULT 'MONTHLY',
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    old_value JSONB,
    new_value JSONB,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_salaries_emp_curr ON salaries(employee_id, is_current);
CREATE INDEX idx_audit_logs_performed_at ON audit_logs(performed_at);

CREATE VIEW employee_details_view AS
SELECT 
    e.id AS employee_id,
    e.first_name,
    e.last_name,
    e.email,
    e.job_title,
    e.salary,
    d.name AS department_name,
    d.code AS department_code,
    m.first_name || ' ' || m.last_name AS manager_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.id
LEFT JOIN employees m ON e.manager_id = m.id;

CREATE VIEW project_budget_summary_view AS
SELECT 
    p.id AS project_id,
    p.name AS project_name,
    p.estimated_budget,
    p.actual_cost,
    (p.estimated_budget - p.actual_cost) AS budget_variance,
    COUNT(ep.employee_id) AS total_assigned_employees,
    SUM(ep.hours_allocated) AS total_allocated_hours
FROM projects p
LEFT JOIN employee_projects ep ON p.id = ep.project_id
GROUP BY p.id, p.name, p.estimated_budget, p.actual_cost;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT USAGE ON SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

INSERT INTO departments (uuid_identifier, name, code, description, budget, is_active) VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Human Resources', 'HR', 'Responsible for company culture and recruiting.', 150000.00, TRUE),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'Engineering', 'ENG', 'Building core infrastructure and customer-facing products.', 850000.00, TRUE),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'Marketing', 'MKT', 'Driving brand awareness and inbound leads.', 300000.00, TRUE),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a14', 'Sales', 'SLS', 'Converting prospects to active enterprise clients.', 500000.00, TRUE),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a15', 'Finance', 'FIN', 'Managing company budget, financial reporting and payroll.', 200000.00, TRUE);

INSERT INTO projects (name, code, description, start_date, end_date, estimated_budget, actual_cost, status) VALUES
('Enterprise Platform Revamp', 'PRJ-ENG-001', 'Complete modernization of our cloud web portal.', '2024-01-15', '2024-12-20', 450000.00, 120000.00, 'IN_PROGRESS'),
('Global Brand Initiative', 'PRJ-MKT-002', 'Rebranding campaign for international target demographics.', '2024-03-01', NULL, 125000.00, 30000.00, 'IN_PROGRESS'),
('SOC 2 Compliance Prep', 'PRJ-OPS-003', 'Security audit preparedness and documentation compilation.', '2024-05-01', '2024-09-01', 50000.00, 5000.00, 'PLANNING'),
('Inbound Funnel Optimization', 'PRJ-MKT-004', 'Improving landing page conversion rates and SEO.', '2024-02-10', '2024-05-15', 35000.00, 32000.00, 'COMPLETED');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, manager_id, status) VALUES
(2, 'Sarah', 'Connor', 'sarah.connor@enterprise.io', '555-0199', '2020-05-10', 'VP of Engineering', 185000.00, NULL, 'ACTIVE'),
(1, 'Michael', 'Scott', 'michael.scott@enterprise.io', '555-0122', '2019-04-01', 'HR Director', 110000.00, NULL, 'ACTIVE'),
(3, 'John', 'Draper', 'john.draper@enterprise.io', '555-0133', '2021-02-15', 'Marketing Lead', 115000.00, NULL, 'ACTIVE'),
(4, 'Glengarry', 'Ross', 'glengarry.ross@enterprise.io', '555-0144', '2018-11-12', 'VP of Sales', 160000.00, NULL, 'ACTIVE');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, manager_id, status) VALUES
(2, 'Ada', 'Lovelace', 'ada.lovelace@enterprise.io', '555-0211', '2021-06-01', 'Senior Principal Engineer', 155000.00, 1, 'ACTIVE'),
(2, 'Alan', 'Turing', 'alan.turing@enterprise.io', '555-0222', '2022-03-15', 'Senior Software Engineer', 130000.00, 1, 'ACTIVE'),
(2, 'Grace', 'Hopper', 'grace.hopper@enterprise.io', '555-0233', '2023-01-10', 'Software Engineer II', 105000.00, 1, 'ACTIVE'),
(2, 'Linus', 'Torvalds', 'linus.torvalds@enterprise.io', '555-0244', '2023-08-01', 'DevOps Specialist', 125000.00, 1, 'ACTIVE');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, manager_id, status) VALUES
(3, 'Peggy', 'Olson', 'peggy.olson@enterprise.io', '555-0311', '2022-05-20', 'Content Copywriter', 75000.00, 3, 'ACTIVE'),
(4, 'Shelley', 'Levene', 'shelley.levene@enterprise.io', '555-0411', '2020-01-10', 'Account Executive', 90000.00, 4, 'ACTIVE');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated) VALUES
(5, 1, 'Technical Architect', 30),
(6, 1, 'Core Platform Developer', 40),
(7, 1, 'Frontend UI Developer', 40),
(8, 1, 'Infrastructure Engineer', 20),
(9, 2, 'Creative Lead', 25),
(5, 3, 'Security Compliance Auditor', 10),
(8, 3, 'Infrastructure Hardener', 20),
(9, 4, 'Growth Lead', 35);

INSERT INTO salaries (employee_id, amount, effective_date, payment_frequency, is_current) VALUES
(1, 175000.00, '2020-05-10', 'MONTHLY', FALSE),
(1, 185000.00, '2022-05-10', 'MONTHLY', TRUE),
(2, 105000.00, '2019-04-01', 'MONTHLY', FALSE),
(2, 110000.00, '2021-04-01', 'MONTHLY', TRUE),
(3, 115000.00, '2021-02-15', 'MONTHLY', TRUE),
(4, 160000.00, '2018-11-12', 'MONTHLY', TRUE),
(5, 145000.00, '2021-06-01', 'MONTHLY', FALSE),
(5, 155000.00, '2023-06-01', 'MONTHLY', TRUE),
(6, 130000.00, '2022-03-15', 'MONTHLY', TRUE),
(7, 105000.00, '2023-01-10', 'MONTHLY', TRUE),
(8, 125000.00, '2023-08-01', 'MONTHLY', TRUE),
(9, 70000.00, '2022-05-20', 'MONTHLY', FALSE),
(9, 75000.00, '2023-05-20', 'MONTHLY', TRUE),
(10, 90000.00, '2020-01-10', 'MONTHLY', TRUE);

INSERT INTO audit_logs (table_name, operation, old_value, new_value, performed_by) VALUES
('departments', 'INSERT', NULL, '{"id": 1, "name": "Human Resources", "code": "HR"}', 'migration_admin'),
('departments', 'INSERT', NULL, '{"id": 2, "name": "Engineering", "code": "ENG"}', 'migration_admin'),
('departments', 'INSERT', NULL, '{"id": 3, "name": "Marketing", "code": "MKT"}', 'migration_admin'),
('employees', 'INSERT', NULL, '{"id": 1, "first_name": "Sarah", "last_name": "Connor", "email": "sarah.connor@enterprise.io"}', 'migration_admin'),
('employees', 'INSERT', NULL, '{"id": 2, "first_name": "Michael", "last_name": "Scott", "email": "michael.scott@enterprise.io"}', 'migration_admin'),
('salaries', 'UPDATE', '{"id": 1, "amount": 175000.00, "is_current": true}', '{"id": 1, "amount": 175000.00, "is_current": false}', 'migration_admin'),
('salaries', 'INSERT', NULL, '{"id": 2, "amount": 185000.00, "is_current": true}', 'migration_admin');