DROP TABLE IF EXISTS monthly_project_summaries;
DROP TABLE IF EXISTS timesheets;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP ROLE IF EXISTS erp_admin;
DROP ROLE IF EXISTS erp_analyst;
DROP ROLE IF EXISTS erp_read_only;

CREATE ROLE erp_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE erp_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE erp_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    contact_phone VARCHAR(50),
    billing_address TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    credit_limit NUMERIC(15, 2) DEFAULT 50000.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_credit_limit CHECK (credit_limit >= 0)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    office_location VARCHAR(255) NOT NULL,
    manager_id INTEGER,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_budget CHECK (budget > 0)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_salary CHECK (salary > 0)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_estimated_budget CHECK (estimated_budget >= 0),
    CONSTRAINT chk_status CHECK (status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    status VARCHAR(50) DEFAULT 'TODO',
    estimated_hours NUMERIC(6, 2),
    due_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_estimated_hours CHECK (estimated_hours > 0),
    CONSTRAINT chk_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    CONSTRAINT chk_task_status CHECK (status IN ('TODO', 'IN_PROGRESS', 'REVIEW', 'DONE'))
);

CREATE TABLE timesheets (
    timesheet_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(4, 2) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_hours_worked CHECK (hours_worked > 0 AND hours_worked <= 24)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    old_values TEXT,
    new_values TEXT
);

CREATE TABLE monthly_project_summaries (
    summary_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    month_start DATE NOT NULL,
    total_hours_logged NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    labor_cost_estimate NUMERIC(15, 2) DEFAULT 0.00 NOT NULL,
    allocated_budget NUMERIC(15, 2),
    budget_burn_rate_pct NUMERIC(6, 2),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE departments ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_notes TEXT;

INSERT INTO departments (department_name, budget, office_location, last_updated_by) VALUES
('Executive', 1500000.00, 'HQ Floor 10', 'system'),
('Engineering', 5000000.00, 'HQ Floor 4-6', 'system'),
('Sales & Marketing', 3000000.00, 'HQ Floor 2', 'system'),
('Customer Success', 1200000.00, 'HQ Floor 1', 'system'),
('Finance & HR', 800000.00, 'HQ Floor 9', 'system');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, department_id) VALUES
('Alice', 'Smith', 'alice.smith@enterprise.com', '+1-555-0101', '2020-01-15', 'CEO', 250000.00, (SELECT department_id FROM departments WHERE department_name = 'Executive')),
('Bob', 'Jones', 'bob.jones@enterprise.com', '+1-555-0102', '2020-02-01', 'VP of Engineering', 180000.00, (SELECT department_id FROM departments WHERE department_name = 'Engineering')),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '+1-555-0103', '2021-06-10', 'Senior Software Engineer', 140000.00, (SELECT department_id FROM departments WHERE department_name = 'Engineering')),
('Diana', 'Prince', 'diana.prince@enterprise.com', '+1-555-0104', '2021-08-15', 'Software Engineer', 105000.00, (SELECT department_id FROM departments WHERE department_name = 'Engineering')),
('Evan', 'Wright', 'evan.wright@enterprise.com', '+1-555-0105', '2019-11-01', 'VP of Sales', 160000.00, (SELECT department_id FROM departments WHERE department_name = 'Sales & Marketing')),
('Fiona', 'Gallagher', 'fiona.gallagher@enterprise.com', '+1-555-0106', '2022-03-22', 'Marketing Specialist', 75000.00, (SELECT department_id FROM departments WHERE department_name = 'Sales & Marketing')),
('George', 'Costanza', 'george.costanza@enterprise.com', '+1-555-0107', '2022-05-01', 'Customer Support Manager', 85000.00, (SELECT department_id FROM departments WHERE department_name = 'Customer Success')),
('Harriet', 'Tubman', 'harriet.tubman@enterprise.com', '+1-555-0108', '2018-04-12', 'HR Director', 110000.00, (SELECT department_id FROM departments WHERE department_name = 'Finance & HR'));

UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'alice.smith@enterprise.com') WHERE department_name = 'Executive';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'bob.jones@enterprise.com') WHERE department_name = 'Engineering';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'evan.wright@enterprise.com') WHERE department_name = 'Sales & Marketing';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'george.costanza@enterprise.com') WHERE department_name = 'Customer Success';
UPDATE departments SET manager_id = (SELECT employee_id FROM employees WHERE email = 'harriet.tubman@enterprise.com') WHERE department_name = 'Finance & HR';

INSERT INTO customers (company_name, contact_name, contact_email, contact_phone, billing_address, credit_limit) VALUES
('Apex Global', 'John Doe', 'jdoe@apexglobal.com', '+1-800-555-0199', '123 Business Rd, New York, NY 10001', 250000.00),
('Stark Industries', 'Pepper Potts', 'ppotts@starkcorp.com', '+1-800-555-1234', '10880 Malibu Point, Malibu, CA 90265', 1000000.00),
('Acme Corporation', 'Wile E. Coyote', 'wecoyote@acme.com', '+1-800-555-9876', 'Desert Highway 66, Flagstaff, AZ 86001', 15000.00),
('Wayne Enterprises', 'Lucius Fox', 'lfox@waynecorp.com', '+1-800-555-7777', '1007 Mountain Drive, Gotham City, NJ 07001', 1500000.00);

INSERT INTO projects (project_name, description, customer_id, lead_employee_id, start_date, end_date, estimated_budget, status) VALUES
('Cloud Migration', 'Migrate on-premise infrastructure to AWS cloud environments.', 
    (SELECT customer_id FROM customers WHERE company_name = 'Apex Global'),
    (SELECT employee_id FROM employees WHERE email = 'bob.jones@enterprise.com'),
    '2023-01-01', '2023-12-31', 180000.00, 'ACTIVE'),
('Arc Reactor Portal', 'Develop a portal to monitor power consumption of industrial Arc Reactors.',
    (SELECT customer_id FROM customers WHERE company_name = 'Stark Industries'),
    (SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'),
    '2023-03-15', '2024-06-30', 750000.00, 'ACTIVE'),
('Anvil Delivery Tracking', 'Real-time GPS tracking system for heavy-duty gravity-defying deliveries.',
    (SELECT customer_id FROM customers WHERE company_name = 'Acme Corporation'),
    (SELECT employee_id FROM employees WHERE email = 'diana.prince@enterprise.com'),
    '2023-08-01', NULL, 12000.00, 'PLANNING'),
('Bat-Computer Upgrade', 'Upgrade cryptography libraries and threat-detection algorithms.',
    (SELECT customer_id FROM customers WHERE company_name = 'Wayne Enterprises'),
    (SELECT employee_id FROM employees WHERE email = 'bob.jones@enterprise.com'),
    '2023-05-10', '2023-11-30', 950000.00, 'COMPLETED');

INSERT INTO tasks (project_id, task_name, description, assigned_employee_id, priority, status, estimated_hours, due_date) VALUES
((SELECT project_id FROM projects WHERE project_name = 'Cloud Migration'), 'Database Schema Setup', 'Design and migrate the relational schema to PostgreSQL.', (SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), 'HIGH', 'DONE', 40.00, '2023-02-15'),
((SELECT project_id FROM projects WHERE project_name = 'Cloud Migration'), 'Data Ingestion Pipelines', 'Develop pipelines for historical data transfer.', (SELECT employee_id FROM employees WHERE email = 'diana.prince@enterprise.com'), 'MEDIUM', 'IN_PROGRESS', 80.00, '2023-10-31'),
((SELECT project_id FROM projects WHERE project_name = 'Arc Reactor Portal'), 'API Layer Implementation', 'Expose secure REST endpoints for metrics processing.', (SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), 'CRITICAL', 'IN_PROGRESS', 120.00, '2023-12-15'),
((SELECT project_id FROM projects WHERE project_name = 'Arc Reactor Portal'), 'Frontend Dashboard Design', 'Build a responsive interface using modern frameworks.', (SELECT employee_id FROM employees WHERE email = 'diana.prince@enterprise.com'), 'MEDIUM', 'TODO', 150.00, '2024-02-28'),
((SELECT project_id FROM projects WHERE project_name = 'Bat-Computer Upgrade'), 'Implement Advanced Encryption', 'Integrate post-quantum cryptographic primitives.', (SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), 'CRITICAL', 'DONE', 200.00, '2023-09-30'),
((SELECT project_id FROM projects WHERE project_name = 'Bat-Computer Upgrade'), 'Penetration Testing', 'Run extensive simulated cyber attacks.', (SELECT employee_id FROM employees WHERE email = 'diana.prince@enterprise.com'), 'HIGH', 'DONE', 100.00, '2023-10-31');

INSERT INTO timesheets (employee_id, task_id, work_date, hours_worked, description) VALUES
((SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT task_id FROM tasks WHERE task_name = 'Database Schema Setup'), '2023-02-10', 8.00, 'Drafted physical tables and ER diagrams.'),
((SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT task_id FROM tasks WHERE task_name = 'Database Schema Setup'), '2023-02-11', 7.50, 'Configured indexes and constraints.'),
((SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT task_id FROM tasks WHERE task_name = 'Database Schema Setup'), '2023-02-12', 6.00, 'Successfully migrated the core dataset.'),
((SELECT employee_id FROM employees WHERE email = 'diana.prince@enterprise.com'), (SELECT task_id FROM tasks WHERE task_name = 'Data Ingestion Pipelines'), '2023-10-01', 8.00, 'Set up Apache Airflow cluster.'),
((SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT task_id FROM tasks WHERE task_name = 'API Layer Implementation'), '2023-11-05', 9.00, 'Wrote auth middlewares and rate limiters.'),
((SELECT employee_id FROM employees WHERE email = 'charlie.brown@enterprise.com'), (SELECT task_id FROM tasks WHERE task_name = 'Implement Advanced Encryption'), '2023-09-15', 10.00, 'Integrated lattice-based cryptosystems.'),
((SELECT employee_id FROM employees WHERE email = 'diana.prince@enterprise.com'), (SELECT task_id FROM tasks WHERE task_name = 'Penetration Testing'), '2023-10-20', 8.50, 'Fuzzed entry points and validated memory usage.');

INSERT INTO audit_logs (table_name, operation, old_values, new_values) VALUES
('departments', 'INSERT', NULL, '{"department_name": "Executive", "budget": 1500000.00}'),
('departments', 'INSERT', NULL, '{"department_name": "Engineering", "budget": 5000000.00}'),
('customers', 'INSERT', NULL, '{"company_name": "Apex Global", "credit_limit": 250000.00}'),
('projects', 'INSERT', NULL, '{"project_name": "Cloud Migration", "status": "ACTIVE"}');

INSERT INTO monthly_project_summaries (
    project_id, 
    month_start, 
    total_hours_logged, 
    labor_cost_estimate, 
    allocated_budget, 
    budget_burn_rate_pct
)
WITH MonthlyMetrics AS (
    SELECT 
        p.project_id,
        DATE_TRUNC('month', ts.work_date)::DATE as month_start,
        SUM(ts.hours_worked) as total_hours,
        SUM(ts.hours_worked * (e.salary / 2000.00)) as estimated_labor_cost
    FROM projects p
    JOIN tasks t ON p.project_id = t.project_id
    JOIN timesheets ts ON t.task_id = ts.task_id
    JOIN employees e ON ts.employee_id = e.employee_id
    GROUP BY p.project_id, DATE_TRUNC('month', ts.work_date)::DATE
)
SELECT 
    mm.project_id,
    mm.month_start,
    mm.total_hours,
    mm.estimated_labor_cost,
    p.estimated_budget,
    CASE 
        WHEN p.estimated_budget IS NULL OR p.estimated_budget = 0 THEN 0.00
        ELSE ROUND((mm.estimated_labor_cost / p.estimated_budget) * 100.00, 2)
    END as budget_burn_rate_pct
FROM MonthlyMetrics mm
JOIN projects p ON mm.project_id = p.project_id;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO erp_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE timesheets TO erp_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE monthly_project_summaries TO erp_analyst;
GRANT SELECT ON TABLE employees TO erp_analyst;
GRANT SELECT ON TABLE departments TO erp_analyst;
GRANT SELECT ON TABLE audit_logs TO erp_analyst;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_analyst;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO erp_read_only;