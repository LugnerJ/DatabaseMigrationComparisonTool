DROP VIEW IF EXISTS v_employee_details;
ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS fk_departments_manager;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_read;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    description TEXT,
    manager_id INTEGER,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(5, 2) DEFAULT 0.00,
    performance_rating INTEGER DEFAULT 3,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary CHECK (salary > 0),
    CONSTRAINT chk_rating CHECK (performance_rating >= 1 AND performance_rating <= 5)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    project_id INTEGER NOT NULL REFERENCES projects(id),
    role_in_project VARCHAR(100) NOT NULL,
    allocated_hours_weekly NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_hours CHECK (allocated_hours_weekly > 0 AND allocated_hours_weekly <= 168)
);

CREATE TABLE salaries_history (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(id),
    old_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    reason_for_change TEXT,
    approved_by VARCHAR(100)
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    row_id INTEGER NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_name, department_code, description, budget) VALUES
('Executive Management', 'EXEC', 'Top-level direction, strategic planning, and corporate governance.', 1500000.00),
('Human Resources', 'HR', 'Recruitment, employee relations, policy enforcement, and benefits.', 450000.00),
('Engineering', 'ENG', 'Product development, core infrastructure, and quality assurance systems.', 3500000.00),
('Sales and Marketing', 'SALES', 'Customer acquisition, brand management, campaigns, and retention.', 2200000.00),
('Customer Success', 'CS', 'Post-sales support, implementation training, and corporate client relations.', 800000.00);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, performance_rating) VALUES
(1, 'Alice', 'Smith', 'alice.smith@company.com', '+1-555-0100', '2020-01-15', 'Chief Executive Officer', 250000.00, 5),
(1, 'Bob', 'Johnson', 'bob.johnson@company.com', '+1-555-0101', '2020-02-01', 'Chief Technology Officer', 220000.00, 5),
(2, 'Carol', 'Williams', 'carol.williams@company.com', '+1-555-0200', '2021-03-10', 'HR Director', 110000.00, 4),
(3, 'David', 'Brown', 'david.brown@company.com', '+1-555-0300', '2019-06-01', 'Principal Engineer', 180000.00, 5),
(3, 'Emma', 'Davis', 'emma.davis@company.com', '+1-555-0301', '2022-01-10', 'Senior Software Engineer', 140000.00, 4),
(3, 'Frank', 'Miller', 'frank.miller@company.com', '+1-555-0302', '2023-05-15', 'QA Automation Engineer', 95000.00, 3),
(4, 'Grace', 'Wilson', 'grace.wilson@company.com', '+1-555-0400', '2021-09-01', 'Sales Director', 130000.00, 4),
(4, 'Henry', 'Moore', 'henry.moore@company.com', '+1-555-0401', '2022-11-01', 'Account Executive', 85000.00, 3),
(5, 'Ivy', 'Taylor', 'ivy.taylor@company.com', '+1-555-0500', '2020-10-15', 'Customer Success Manager', 95000.00, 4);

UPDATE departments SET manager_id = 1 WHERE department_code = 'EXEC';
UPDATE departments SET manager_id = 3 WHERE department_code = 'HR';
UPDATE departments SET manager_id = 4 WHERE department_code = 'ENG';
UPDATE departments SET manager_id = 7 WHERE department_code = 'SALES';
UPDATE departments SET manager_id = 9 WHERE department_code = 'CS';

ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(id);

INSERT INTO projects (project_name, project_code, budget, spent_amount, start_date, end_date, status, description) VALUES
('NextGen Platform', 'PROJ-NGP', 1200000.00, 450000.00, '2023-01-01', '2024-12-31', 'IN_PROGRESS', 'Rebuilding the core system to support cloud-native scalable microservices.'),
('Automation Framework', 'PROJ-AUT', 250000.00, 80000.00, '2023-06-01', '2024-06-01', 'IN_PROGRESS', 'Developing a centralized tool for automated regression and integration tests.'),
('Global Sales Expansion', 'PROJ-GSE', 500000.00, 120000.00, '2023-09-01', '2024-08-31', 'IN_PROGRESS', 'Extending market pipelines across major APAC and EMEA metropolitan sectors.'),
('Customer Portal Redesign', 'PROJ-CPR', 150000.00, 150000.00, '2022-03-01', '2023-03-01', 'COMPLETED', 'Redesigning existing customer portal UI to support rich dashboard analytics.');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_weekly) VALUES
(2, 1, 'Technical Architect', 20.00),
(4, 1, 'Lead Developer', 30.00),
(5, 1, 'Backend Engineer', 40.00),
(6, 2, 'QA Lead', 35.00),
(4, 2, 'Advisory Architect', 5.00),
(7, 3, 'Campaign Director', 15.00),
(8, 3, 'Lead Account Executive', 40.00),
(9, 4, 'Success Liaison', 10.00);

INSERT INTO salaries_history (employee_id, old_salary, new_salary, change_date, reason_for_change, approved_by) VALUES
(5, 130000.00, 140000.00, '2023-01-01 09:00:00', 'Annual performance adjustment base review', 'Carol Williams'),
(4, 170000.00, 180000.00, '2023-01-01 09:15:00', 'Market salary realignment and competitive pricing', 'Alice Smith'),
(9, 90000.00, 95000.00, '2023-06-01 10:00:00', 'Promotion to Senior Customer Success Manager role', 'Alice Smith');

INSERT INTO audit_logs (table_name, operation_type, row_id, old_values, new_values, performed_by) VALUES
('employees', 'UPDATE', 5, '{"salary": 130000.00}', '{"salary": 140000.00}', 'migration_admin'),
('employees', 'UPDATE', 4, '{"salary": 170000.00}', '{"salary": 180000.00}', 'migration_admin'),
('employees', 'UPDATE', 9, '{"salary": 90000.00, "job_title": "Senior Specialist"}', '{"salary": 95000.00, "job_title": "Customer Success Manager"}', 'migration_admin');

CREATE VIEW v_employee_details AS
SELECT 
    e.id AS employee_id,
    e.first_name,
    e.last_name,
    (e.first_name || ' ' || e.last_name) AS full_name,
    e.email,
    e.job_title,
    e.salary,
    d.department_name,
    d.department_code,
    COALESCE((
        SELECT SUM(ep.allocated_hours_weekly) 
        FROM employee_projects ep 
        WHERE ep.employee_id = e.id
    ), 0.00) AS total_project_hours,
    (
        SELECT COUNT(ep.project_id) 
        FROM employee_projects ep 
        WHERE ep.employee_id = e.id
    ) AS active_projects_count,
    CASE 
        WHEN e.performance_rating = 5 THEN 'Excellent Performance'
        WHEN e.performance_rating = 4 THEN 'Above Average Performance'
        WHEN e.performance_rating = 3 THEN 'Average Performance'
        WHEN e.performance_rating = 2 THEN 'Below Average Performance'
        ELSE 'Unsatisfactory Performance'
    END AS performance_summary,
    CASE 
        WHEN e.is_active = TRUE THEN 'Active Employee'
        ELSE 'Inactive Employee'
    END AS employment_status
FROM employees e
JOIN departments d ON e.department_id = d.id;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_read;

GRANT SELECT ON departments TO migration_read;
GRANT SELECT ON employees TO migration_read;
GRANT SELECT ON projects TO migration_read;
GRANT SELECT ON employee_projects TO migration_read;
GRANT SELECT ON salaries_history TO migration_read;
GRANT SELECT ON audit_logs TO migration_read;
GRANT SELECT ON v_employee_details TO migration_read;

GRANT ALL PRIVILEGES ON departments TO migration_admin;
GRANT ALL PRIVILEGES ON employees TO migration_admin;
GRANT ALL PRIVILEGES ON projects TO migration_admin;
GRANT ALL PRIVILEGES ON employee_projects TO migration_admin;
GRANT ALL PRIVILEGES ON salaries_history TO migration_admin;
GRANT ALL PRIVILEGES ON audit_logs TO migration_admin;
GRANT ALL PRIVILEGES ON v_employee_details TO migration_admin;

GRANT USAGE, SELECT ON SEQUENCE departments_id_seq TO migration_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_id_seq TO migration_admin;
GRANT USAGE, SELECT ON SEQUENCE projects_id_seq TO migration_admin;
GRANT USAGE, SELECT ON SEQUENCE salaries_history_id_seq TO migration_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_id_seq TO migration_admin;