DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS activity_logs;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_read_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    manager_name VARCHAR(150),
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city VARCHAR(100),
    location_country VARCHAR(100),
    cost_center_code VARCHAR(50) UNIQUE,
    description TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    lead_developer VARCHAR(150),
    client_name VARCHAR(200),
    technical_stack TEXT,
    created_by VARCHAR(100),
    updated_by VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary_grade VARCHAR(10),
    is_full_time BOOLEAN DEFAULT TRUE,
    birth_date DATE,
    emergency_contact_name VARCHAR(150),
    emergency_contact_phone VARCHAR(50),
    notes TEXT
);

CREATE TABLE salaries (
    salary_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    base_salary NUMERIC(12, 2) NOT NULL,
    allowances NUMERIC(12, 2) DEFAULT 0.00,
    bonuses NUMERIC(12, 2) DEFAULT 0.00,
    deductions NUMERIC(12, 2) DEFAULT 0.00,
    net_pay NUMERIC(12, 2) NOT NULL,
    pay_period_start DATE NOT NULL,
    pay_period_end DATE NOT NULL,
    payment_date TIMESTAMP WITHOUT TIME ZONE,
    payment_method VARCHAR(50) DEFAULT 'DIRECT_DEPOSIT',
    transaction_reference VARCHAR(100) UNIQUE,
    is_processed BOOLEAN DEFAULT FALSE
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_in_project VARCHAR(100),
    hours_allocated INT DEFAULT 0,
    assigned_date DATE DEFAULT CURRENT_DATE,
    release_date DATE,
    performance_rating NUMERIC(3, 2),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE activity_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    client_application VARCHAR(255)
);

CREATE INDEX idx_employees_dept ON employees(department_id);
CREATE INDEX idx_salaries_emp ON salaries(employee_id);
CREATE INDEX idx_emp_proj_proj ON employee_projects(project_id);
CREATE INDEX idx_activity_logs_perf ON activity_logs(performed_at);

REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE salaries FROM PUBLIC;
REVOKE ALL ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL ON TABLE activity_logs FROM PUBLIC;

GRANT SELECT ON TABLE departments TO migration_read_user;
GRANT SELECT ON TABLE projects TO migration_read_user;
GRANT SELECT ON TABLE employees TO migration_read_user;
GRANT SELECT ON TABLE salaries TO migration_read_user;
GRANT SELECT ON TABLE employee_projects TO migration_read_user;
GRANT SELECT ON TABLE activity_logs TO migration_read_user;

GRANT ALL PRIVILEGES ON TABLE departments TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE salaries TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO migration_admin_user;
GRANT ALL PRIVILEGES ON TABLE activity_logs TO migration_admin_user;

INSERT INTO departments (department_id, department_name, manager_name, budget, location_city, location_country, cost_center_code, description) VALUES
(1, 'Engineering', 'John Doe', 500000.00, 'San Francisco', 'USA', 'ENG-001', 'Core engineering division'),
(2, 'Human Resources', 'Jane Smith', 120000.00, 'New York', 'USA', 'HR-992', 'Recruitment and personnel management'),
(3, 'Marketing', 'Alice Johnson', 250000.00, 'London', 'UK', 'MKT-301', 'Global marketing and brand strategy'),
(4, 'Finance', 'Bob Miller', 300000.00, 'Frankfurt', 'Germany', 'FIN-404', 'Corporate treasury and financial planning');

INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, hire_date, job_title, department_id, salary_grade, is_full_time, birth_date, emergency_contact_name, emergency_contact_phone, notes) VALUES
(101, 'Alex', 'Turner', 'alex.turner@company.com', '+1-555-0199', '2020-03-15', 'Principal Software Engineer', 1, 'E9', TRUE, '1985-07-22', 'Helen Turner', '+1-555-0198', 'Expert in distributed systems and systems migration'),
(102, 'Emily', 'Blunt', 'emily.blunt@company.com', '+1-555-0231', '2021-06-01', 'HR Specialist', 2, 'H4', TRUE, '1990-11-05', 'Thomas Blunt', '+1-555-0230', 'Focus on global diversity and employee retention programs'),
(103, 'Marcus', 'Aurelius', 'marcus.a@company.com', '+44-20-7946-0192', '2019-11-20', 'Marketing Lead', 3, 'M7', TRUE, '1980-04-26', 'Faustina Aurelius', '+44-20-7946-0191', 'Manages strategic digital advertising budgets'),
(104, 'Sophia', 'Loren', 'sophia.loren@company.com', '+49-69-5050', '2022-01-10', 'Senior Financial Analyst', 4, 'F6', TRUE, '1988-09-20', 'Carlo Ponti', '+49-69-5051', 'Responsible for European market consolidation audits');

INSERT INTO projects (project_id, project_name, start_date, end_date, estimated_budget, actual_cost, project_status, lead_developer, client_name, technical_stack, created_by, updated_by) VALUES
(501, 'Cloud Migration Phase 2', '2023-01-15', '2023-12-31', 450000.00, 420000.00, 'COMPLETED', 'Alex Turner', 'Internal Cloud Ops', 'PostgreSQL, Kubernetes, Terraform, Go', 'SystemAdmin', 'SystemAdmin'),
(502, 'Global Recruitment Platform', '2023-05-01', NULL, 150000.00, 85000.00, 'ACTIVE', 'Emily Blunt', 'HR Internal', 'React, Node.js, PostgreSQL', 'SystemAdmin', 'SystemAdmin'),
(503, 'Q4 Brand Awareness Campaign', '2023-09-01', '2023-12-15', 85000.00, 92000.00, 'COMPLETED', 'Marcus Aurelius', 'Global Brand Org', 'SEO, Adwords, Analytics', 'SystemAdmin', 'SystemAdmin');

INSERT INTO salaries (salary_id, employee_id, base_salary, allowances, bonuses, deductions, net_pay, pay_period_start, pay_period_end, payment_date, payment_method, transaction_reference, is_processed) VALUES
(1001, 101, 140000.00, 15000.00, 20000.00, 5000.00, 170000.00, '2023-12-01', '2023-12-31', '2023-12-28 10:00:00', 'DIRECT_DEPOSIT', 'TXN-2023-DEC-101', TRUE),
(1002, 102, 75000.00, 5000.00, 3000.00, 2500.00, 80500.00, '2023-12-01', '2023-12-31', '2023-12-28 10:05:00', 'DIRECT_DEPOSIT', 'TXN-2023-DEC-102', TRUE),
(1003, 103, 95000.00, 8000.00, 13800.00, 3800.00, 113000.00, '2023-12-01', '2023-12-31', '2023-12-28 10:10:00', 'DIRECT_DEPOSIT', 'TXN-2023-DEC-103', TRUE),
(1004, 104, 85000.00, 6500.00, 5000.00, 3100.00, 93400.00, '2023-12-01', '2023-12-31', '2023-12-28 10:15:00', 'DIRECT_DEPOSIT', 'TXN-2023-DEC-104', TRUE);

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated, assigned_date, release_date, performance_rating) VALUES
(101, 501, 'Lead Architect', 40, '2023-01-15', '2023-12-31', 4.95),
(101, 502, 'Database Advisor', 10, '2023-05-01', NULL, 4.50),
(102, 502, 'HR Lead Coordinator', 30, '2023-05-01', NULL, 4.80),
(103, 503, 'Campaign Director', 45, '2023-09-01', '2023-12-15', 4.90);

INSERT INTO activity_logs (table_name, operation_type, record_id, old_values, new_values, performed_by, performed_at, ip_address, client_application) VALUES
('employees', 'INSERT', 101, NULL, '{"employee_id": 101, "first_name": "Alex", "last_name": "Turner"}', 'admin_migration', CURRENT_TIMESTAMP - INTERVAL '10 days', '192.168.1.50', 'Migration Script'),
('employees', 'INSERT', 102, NULL, '{"employee_id": 102, "first_name": "Emily", "last_name": "Blunt"}', 'admin_migration', CURRENT_TIMESTAMP - INTERVAL '9 days', '192.168.1.50', 'Migration Script'),
('salaries', 'UPDATE', 1001, '{"net_pay": 170000.00}', '{"net_pay": 172000.00}', 'payroll_service', CURRENT_TIMESTAMP - INTERVAL '2 days', '10.0.4.12', 'Payroll Automated Worker');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_rank INT DEFAULT 1;

UPDATE employees
SET notes = CASE
    WHEN department_id = 1 THEN 'Assigned to high-priority Engineering team. Eligible for technical leadership tracks.'
    WHEN department_id = 2 THEN 'Assigned to Human Resources. Key contact for organizational development and culture.'
    WHEN department_id = 3 THEN 'Assigned to Marketing. Focus on external messaging and customer growth initiatives.'
    WHEN department_id = 4 THEN 'Assigned to Finance. Core reviewer for international fiscal standards and regional compliance.'
    ELSE 'General employee profile with standard performance metrics.'
END;

UPDATE salaries
SET net_pay = (base_salary + allowances + bonuses) - deductions,
    bonuses = bonuses + (base_salary * 0.05)
WHERE is_processed = TRUE;

UPDATE projects
SET actual_cost = COALESCE(actual_cost, 0.00) + 1500.00
WHERE project_status = 'ACTIVE';