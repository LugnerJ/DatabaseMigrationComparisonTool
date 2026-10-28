DROP VIEW IF EXISTS monthly_financial_summary;
DROP VIEW IF EXISTS employee_project_details;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    cost_center_code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department 
        FOREIGN KEY (department_id) 
        REFERENCES departments(department_id) 
        ON DELETE CASCADE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    hours_allocated INT NOT NULL DEFAULT 0,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_junction_employee 
        FOREIGN KEY (employee_id) 
        REFERENCES employees(employee_id) 
        ON DELETE CASCADE,
    CONSTRAINT fk_junction_project 
        FOREIGN KEY (project_id) 
        REFERENCES projects(project_id) 
        ON DELETE CASCADE
);

CREATE TABLE financial_records (
    record_id SERIAL PRIMARY KEY,
    department_id INT NOT NULL,
    amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    description TEXT,
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_financial_department 
        FOREIGN KEY (department_id) 
        REFERENCES departments(department_id) 
        ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT NOT NULL
);

CREATE VIEW employee_project_details AS
SELECT 
    e.employee_id,
    e.first_name,
    e.last_name,
    e.email,
    d.department_name,
    p.project_name,
    p.status AS project_status,
    ep.role_in_project,
    ep.hours_allocated,
    (e.salary / 160) * ep.hours_allocated AS project_cost_share
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
INNER JOIN employee_projects ep ON e.employee_id = ep.employee_id
INNER JOIN projects p ON ep.project_id = p.project_id;

CREATE VIEW monthly_financial_summary AS
SELECT 
    d.department_name,
    EXTRACT(YEAR FROM fr.transaction_date) AS transaction_year,
    EXTRACT(MONTH FROM fr.transaction_date) AS transaction_month,
    SUM(CASE WHEN fr.transaction_type = 'REVENUE' THEN fr.amount ELSE 0 END) AS total_revenue,
    SUM(CASE WHEN fr.transaction_type = 'EXPENSE' THEN fr.amount ELSE 0 END) AS total_expense,
    SUM(CASE WHEN fr.transaction_type = 'REVENUE' THEN fr.amount ELSE -fr.amount END) AS net_profit
FROM departments d
LEFT JOIN financial_records fr ON d.department_id = fr.department_id
GROUP BY d.department_name, EXTRACT(YEAR FROM fr.transaction_date), EXTRACT(MONTH FROM fr.transaction_date);

INSERT INTO departments (department_name, budget, cost_center_code) VALUES 
('Engineering', 1500000.00, 'ENG-001'),
('Marketing', 500000.00, 'MKT-002'),
('Human Resources', 200000.00, 'HR-003'),
('Finance', 350000.00, 'FIN-004');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', '2022-01-15', 95000.00, 1),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', '2021-06-20', 110000.00, 1),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '2023-03-10', 60000.00, 2),
('Diana', 'Prince', 'diana.prince@enterprise.com', '2020-11-01', 125000.00, 4),
('Evan', 'Wright', 'evan.wright@enterprise.com', '2022-08-25', 75000.00, 3);

INSERT INTO projects (project_name, start_date, end_date, estimated_budget, status) VALUES 
('Cloud Migration', '2024-01-01', '2024-12-31', 450000.00, 'ACTIVE'),
('Global Marketing Campaign', '2024-03-01', '2024-09-30', 150000.00, 'ACTIVE'),
('HR Portal Upgrade', '2024-05-01', NULL, 50000.00, 'PLANNING');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated) VALUES 
(1, 1, 'Lead Architect', 120),
(2, 1, 'Senior DevOps Engineer', 140),
(3, 2, 'Creative Director', 80),
(5, 3, 'Project Coordinator', 40);

INSERT INTO financial_records (department_id, amount, transaction_type, description) VALUES 
(1, 12000.00, 'EXPENSE', 'AWS Cloud Infrastructure Bill January'),
(1, 12500.00, 'EXPENSE', 'AWS Cloud Infrastructure Bill February'),
(2, 45000.00, 'EXPENSE', 'Social Media Advertisement Q1'),
(4, 500000.00, 'REVENUE', 'Enterprise Client Licensing Q1'),
(3, 3500.00, 'EXPENSE', 'Recruiting Software Subscription');

INSERT INTO audit_logs (table_name, operation_type, details) VALUES 
('departments', 'INSERT', 'Created standard corporate departments: Engineering, Marketing, HR, Finance'),
('employees', 'INSERT', 'Ingested initial base of five permanent staff members'),
('projects', 'INSERT', 'Initiated Cloud Migration and marketing roadmaps for the fiscal year');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT USAGE ON SCHEMA public TO manager_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_user;