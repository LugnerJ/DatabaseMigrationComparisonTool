ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS fk_departments_manager;

DROP VIEW IF EXISTS view_employee_project_summary;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;

DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    manager_id INT,
    budget NUMERIC(18, 4) NOT NULL,
    cost_center VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary_grade CHAR(2) NOT NULL,
    department_id INT NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    code_name VARCHAR(50) UNIQUE,
    budget NUMERIC(18, 4) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(30) DEFAULT 'PLANNING' NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employee_projects (
    employee_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    role_assigned VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    joined_date DATE NOT NULL,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_amount NUMERIC(18, 4) NOT NULL,
    bonus_amount NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    effective_from DATE NOT NULL,
    effective_to DATE,
    payment_frequency VARCHAR(20) DEFAULT 'MONTHLY' NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_values TEXT,
    new_values TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

INSERT INTO departments (department_name, manager_id, budget, cost_center, is_active) VALUES
('Executive Leadership', NULL, 5000000.0000, 'CC-EXEC-01', TRUE),
('Research and Development', NULL, 12000000.0000, 'CC-RD-02', TRUE),
('Global Sales', NULL, 8000000.0000, 'CC-SALES-03', TRUE),
('Customer Success', NULL, 3000000.0000, 'CC-CS-04', TRUE),
('Human Resources', NULL, 1500000.0000, 'CC-HR-05', TRUE);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary_grade, department_id, is_active) VALUES
('Alice', 'Smith', 'alice.smith@company.com', '+1-555-0101', '2018-03-15', 'Chief Executive Officer', 'E1', 1, TRUE),
('Bob', 'Jones', 'bob.jones@company.com', '+1-555-0102', '2019-06-01', 'VP of R&D', 'E2', 2, TRUE),
('Charlie', 'Brown', 'charlie.brown@company.com', '+1-555-0103', '2020-01-15', 'Director of Sales', 'E2', 3, TRUE),
('Diana', 'Prince', 'diana.prince@company.com', '+1-555-0104', '2020-08-20', 'Customer Success Director', 'E2', 4, TRUE),
('Evan', 'Wright', 'evan.wright@company.com', '+1-555-0105', '2021-02-10', 'HR Director', 'E2', 5, TRUE),
('Frank', 'Miller', 'frank.miller@company.com', '+1-555-0106', '2021-05-12', 'Principal Architect', 'T4', 2, TRUE),
('Grace', 'Hopper', 'grace.hopper@company.com', '+1-555-0107', '1947-09-09', 'Senior Compiler Engineer', 'T3', 2, TRUE),
('Hank', 'Pym', 'hank.pym@company.com', '+1-555-0108', '2015-11-03', 'Quantum Biophysicist', 'T4', 2, TRUE),
('Ivy', 'Pepper', 'ivy.pepper@company.com', '+1-555-0109', '2022-03-01', 'Enterprise Account Executive', 'S3', 3, TRUE),
('Jack', 'Ryan', 'jack.ryan@company.com', '+1-555-0110', '2022-07-15', 'Security Analyst', 'T2', 2, TRUE);

UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 2 WHERE department_id = 2;
UPDATE departments SET manager_id = 3 WHERE department_id = 3;
UPDATE departments SET manager_id = 4 WHERE department_id = 4;
UPDATE departments SET manager_id = 5 WHERE department_id = 5;

ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

INSERT INTO projects (project_name, code_name, budget, start_date, end_date, status) VALUES
('Project Apollo', 'APO-11', 1500000.0000, '2023-01-01', '2024-12-31', 'ACTIVE'),
('Project Manhattan', 'MAN-45', 5000000.0000, '2022-06-15', NULL, 'ACTIVE'),
('Project Voyager', 'VOY-77', 750000.0000, '2023-05-10', '2025-06-30', 'ACTIVE'),
('Project Turing', 'TUR-36', 1200000.0000, '2024-02-01', NULL, 'PLANNING');

INSERT INTO employee_projects (employee_id, project_id, role_assigned, allocation_percentage, joined_date) VALUES
(2, 1, 'Technical Sponsor', 15.00, '2023-01-01'),
(6, 1, 'Lead Architect', 80.00, '2023-01-01'),
(7, 1, 'Systems Specialist', 50.00, '2023-03-01'),
(2, 2, 'Executive Sponsor', 10.00, '2022-06-15'),
(8, 2, 'Lead Scientist', 100.00, '2022-06-15'),
(6, 2, 'Consulting Engineer', 20.00, '2022-09-01'),
(3, 3, 'Sales Liaison', 30.00, '2023-05-10'),
(9, 3, 'Account Manager', 70.00, '2023-05-10'),
(10, 4, 'Security Evaluator', 40.00, '2024-02-01');

INSERT INTO salaries (employee_id, base_amount, bonus_amount, effective_from, effective_to, payment_frequency) VALUES
(1, 280000.0000, (280000.0000 * 0.35) + 1500.00, '2018-03-15', NULL, 'MONTHLY'),
(2, 195000.0000, (195000.0000 * 0.20), '2019-06-01', NULL, 'MONTHLY'),
(3, 160000.0000, (160000.0000 * 0.25) + 5000.00, '2020-01-15', NULL, 'MONTHLY'),
(4, 150000.0000, (150000.0000 * 0.15), '2020-08-20', NULL, 'MONTHLY'),
(5, 125000.0000, (125000.0000 * 0.10), '2021-02-10', NULL, 'MONTHLY'),
(6, 175000.0000, (175000.0000 * 0.15) + 2500.00, '2021-05-12', NULL, 'MONTHLY'),
(7, 185000.0000, (185000.0000 * 0.18), '1947-09-09', NULL, 'MONTHLY'),
(8, 210000.0000, (210000.0000 * 0.22) + 10000.00, '2015-11-03', NULL, 'MONTHLY'),
(9, 110000.0000, (110000.0000 * 0.40), '2022-03-01', NULL, 'MONTHLY'),
(10, 115000.0000, (115000.0000 * 0.12), '2022-07-15', NULL, 'MONTHLY');

INSERT INTO audit_logs (table_name, action_type, record_id, old_values, new_values) VALUES
('departments', 'INSERT', 1, NULL, '{"department_name": "Executive Leadership", "budget": 5000000.0000}'),
('departments', 'INSERT', 2, NULL, '{"department_name": "Research and Development", "budget": 12000000.0000}'),
('departments', 'INSERT', 3, NULL, '{"department_name": "Global Sales", "budget": 8000000.0000}'),
('departments', 'INSERT', 4, NULL, '{"department_name": "Customer Success", "budget": 3000000.0000}'),
('departments', 'INSERT', 5, NULL, '{"department_name": "Human Resources", "budget": 1500000.0000}');

CREATE VIEW view_employee_project_summary AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.job_title,
    d.department_name,
    COALESCE(p.project_name, 'No Project Assigned') AS project_name,
    COALESCE(ep.role_assigned, 'N/A') AS project_role,
    COALESCE(ep.allocation_percentage, 0.00) AS project_allocation,
    s.base_amount AS annual_salary,
    s.bonus_amount AS annual_bonus,
    (s.base_amount + s.bonus_amount) AS total_compensation,
    CASE 
        WHEN (s.base_amount + s.bonus_amount) > 200000.00 THEN 'Tier 1'
        WHEN (s.base_amount + s.bonus_amount) BETWEEN 150000.00 AND 200000.00 THEN 'Tier 2'
        ELSE 'Tier 3'
    END AS compensation_tier
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
LEFT JOIN employee_projects ep ON e.employee_id = ep.employee_id
LEFT JOIN projects p ON ep.project_id = p.project_id
LEFT JOIN salaries s ON e.employee_id = s.employee_id;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100) DEFAULT 'Enterprise';
ALTER TABLE salaries ADD COLUMN currency VARCHAR(3) DEFAULT 'USD' NOT NULL;

UPDATE salaries
SET bonus_amount = bonus_amount + (base_amount * 0.05)
WHERE employee_id IN (
    SELECT e.employee_id
    FROM employees e
    JOIN employee_projects ep ON e.employee_id = ep.employee_id
    JOIN projects p ON ep.project_id = p.project_id
    WHERE p.status = 'ACTIVE' AND ep.allocation_percentage >= 50.00
);

GRANT SELECT ON departments, employees, projects, employee_projects, salaries, audit_logs, view_employee_project_summary TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects, salaries, audit_logs, view_employee_project_summary TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq, employees_employee_id_seq, projects_project_id_seq, salaries_salary_id_seq, audit_logs_log_id_seq TO app_writer;

GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, salaries, audit_logs, view_employee_project_summary TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq, employees_employee_id_seq, projects_project_id_seq, salaries_salary_id_seq, audit_logs_log_id_seq TO migration_admin;