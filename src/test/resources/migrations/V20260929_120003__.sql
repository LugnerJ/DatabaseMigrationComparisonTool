DROP VIEW IF EXISTS project_allocation_details;
DROP VIEW IF EXISTS employee_financial_summary;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_app;
DROP USER IF EXISTS migration_read_only;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_budget CHECK (budget >= 0.00)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    performance_rating INT DEFAULT 3,
    metadata JSONB,
    salary_grade CHAR(2) NOT NULL DEFAULT 'G1',
    CONSTRAINT check_performance CHECK (performance_rating >= 1 AND performance_rating <= 5)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PLANNING',
    CONSTRAINT check_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT check_costs CHECK (estimated_cost >= 0.00 AND actual_cost >= 0.00)
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_assigned VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT check_hours CHECK (hours_allocated > 0.00 AND hours_allocated <= 168.00)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    allowances NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    CONSTRAINT check_base_salary CHECK (base_salary > 0.00),
    CONSTRAINT check_bonus CHECK (bonus >= 0.00),
    CONSTRAINT check_allowances CHECK (allowances >= 0.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    severity_level VARCHAR(10) DEFAULT 'INFO',
    client_ip VARCHAR(45)
);

CREATE VIEW employee_financial_summary AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    e.job_title,
    d.department_name,
    COALESCE(s.base_salary, 0.00) AS base_salary,
    COALESCE(s.bonus, 0.00) AS bonus,
    COALESCE(s.allowances, 0.00) AS allowances,
    (COALESCE(s.base_salary, 0.00) + COALESCE(s.bonus, 0.00) + COALESCE(s.allowances, 0.00)) AS total_compensation,
    CASE 
        WHEN (COALESCE(s.base_salary, 0.00) + COALESCE(s.bonus, 0.00) + COALESCE(s.allowances, 0.00)) > 120000.00 THEN 'HIGH_BRACKET'
        WHEN (COALESCE(s.base_salary, 0.00) + COALESCE(s.bonus, 0.00) + COALESCE(s.allowances, 0.00)) > 70000.00 THEN 'MID_BRACKET'
        ELSE 'LOW_BRACKET'
    END AS tax_bracket,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, e.hire_date)) AS years_of_service,
    CASE 
        WHEN e.performance_rating = 5 THEN (COALESCE(s.base_salary, 0.00) * 0.15)
        WHEN e.performance_rating = 4 THEN (COALESCE(s.base_salary, 0.00) * 0.10)
        WHEN e.performance_rating = 3 THEN (COALESCE(s.base_salary, 0.00) * 0.05)
        ELSE 0.00
    END AS projected_performance_bonus
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN salaries s ON e.employee_id = s.employee_id;

CREATE VIEW project_allocation_details AS
SELECT 
    p.project_id,
    p.project_name,
    p.estimated_cost,
    p.actual_cost,
    p.status,
    COUNT(ep.employee_id) AS allocated_employees_count,
    SUM(ep.hours_allocated) AS total_hours_allocated,
    AVG(ep.hours_allocated) AS average_hours_per_employee,
    (p.estimated_cost - p.actual_cost) AS remaining_budget,
    CASE 
        WHEN p.actual_cost > p.estimated_cost THEN 'OVER_BUDGET'
        WHEN p.actual_cost = p.estimated_cost THEN 'ON_BUDGET'
        ELSE 'UNDER_BUDGET'
    END AS budget_status,
    STRING_AGG(e.first_name || ' ' || e.last_name, ', ' ORDER BY e.last_name) AS team_members
FROM projects p
LEFT JOIN employee_projects ep ON p.project_id = ep.project_id
LEFT JOIN employees e ON ep.employee_id = e.employee_id
GROUP BY p.project_id, p.project_name, p.estimated_cost, p.actual_cost, p.status;

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_salaries_employee ON salaries(employee_id);
CREATE INDEX idx_employee_projects_project ON employee_projects(project_id);
CREATE INDEX idx_audit_logs_executed_at ON audit_logs(executed_at);

INSERT INTO departments (department_name, budget, description) VALUES
('Engineering', 500000.00, 'Core technology development and maintenance'),
('Product Management', 150000.00, 'Product strategy, roadmap and user research'),
('Quality Assurance', 120000.00, 'Testing, automation and release validation'),
('Human Resources', 80000.00, 'Talent acquisition, employee relations and culture'),
('Sales and Marketing', 300000.00, 'Customer acquisition, branding and revenue generation');

INSERT INTO employees (first_name, last_name, email, hire_date, job_title, department_id, is_active, performance_rating, salary_grade) VALUES
('Alice', 'Smith', 'alice.smith@enterprise.corp', '2021-03-15', 'Principal Engineer', 1, TRUE, 5, 'G5'),
('Bob', 'Jones', 'bob.jones@enterprise.corp', '2022-06-01', 'Software Engineer II', 1, TRUE, 4, 'G3'),
('Charlie', 'Brown', 'charlie.brown@enterprise.corp', '2020-01-10', 'QA Lead', 3, TRUE, 3, 'G4'),
('Diana', 'Prince', 'diana.prince@enterprise.corp', '2019-11-23', 'Director of Product', 2, TRUE, 5, 'G6'),
('Evan', 'Wright', 'evan.wright@enterprise.corp', '2023-02-15', 'HR Coordinator', 4, TRUE, 3, 'G2');

INSERT INTO projects (project_name, start_date, end_date, estimated_cost, actual_cost, status) VALUES
('NextGen Platform Sync', '2023-01-01', '2024-06-30', 250000.00, 180000.00, 'ACTIVE'),
('Automated Testing Suite', '2023-05-01', '2023-12-31', 50000.00, 48000.00, 'COMPLETED'),
('Global Talent Campaign', '2024-01-15', NULL, 30000.00, 5000.00, 'ACTIVE'),
('Enterprise Cloud Migration', '2024-02-01', '2025-02-01', 400000.00, 0.00, 'PLANNING');

INSERT INTO employee_projects (employee_id, project_id, role_assigned, hours_allocated) VALUES
(1, 1, 'Technical Lead', 30.00),
(1, 4, 'Consulting Architect', 10.00),
(2, 1, 'Backend Developer', 40.00),
(3, 2, 'QA Engineer', 35.00),
(4, 1, 'Product Owner', 15.00),
(4, 4, 'Product Sponsor', 5.00);

INSERT INTO salaries (employee_id, base_salary, bonus, allowances, effective_date, currency) VALUES
(1, 140000.00, 20000.00, 5000.00, '2023-01-01', 'USD'),
(2, 95000.00, 8000.00, 2000.00, '2023-06-01', 'USD'),
(3, 85000.00, 5000.00, 1500.00, '2023-01-10', 'USD'),
(4, 175000.00, 35000.00, 8000.00, '2023-01-01', 'USD'),
(5, 55000.00, 2000.00, 1000.00, '2023-02-15', 'USD');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM public;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO migration_app;
GRANT SELECT, INSERT ON TABLE audit_logs TO migration_app;
GRANT SELECT ON TABLE employee_financial_summary TO migration_app;
GRANT SELECT ON TABLE project_allocation_details TO migration_app;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app;

GRANT SELECT ON TABLE departments TO migration_read_only;
GRANT SELECT ON TABLE employees TO migration_read_only;
GRANT SELECT ON TABLE projects TO migration_read_only;
GRANT SELECT ON TABLE employee_projects TO migration_read_only;
GRANT SELECT ON TABLE salaries TO migration_read_only;
GRANT SELECT ON TABLE audit_logs TO migration_read_only;
GRANT SELECT ON TABLE employee_financial_summary TO migration_read_only;
GRANT SELECT ON TABLE project_allocation_details TO migration_read_only;