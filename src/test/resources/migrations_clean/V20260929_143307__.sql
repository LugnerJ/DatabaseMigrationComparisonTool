DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporting;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporting WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    cost_center_code VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    CONSTRAINT chk_department_budget CHECK (budget >= 0.00),
    CONSTRAINT chk_cost_center_format CHECK (cost_center_code ~ '^[A-Z]{3}-[0-9]{4}$')
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    salary_grade VARCHAR(5) DEFAULT 'A1',
    employment_status VARCHAR(30) DEFAULT 'Full-Time',
    performance_score INTEGER DEFAULT 3,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_email CHECK (email LIKE '%@%.%'),
    CONSTRAINT chk_performance_score CHECK (performance_score BETWEEN 1 AND 5),
    CONSTRAINT chk_employment_status CHECK (employment_status IN ('Full-Time', 'Part-Time', 'Contractor', 'Intern'))
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    code_name VARCHAR(50) NOT NULL UNIQUE,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    target_end_date DATE,
    actual_end_date DATE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 50000.00,
    estimated_hours NUMERIC(10, 2) DEFAULT 0.00,
    priority VARCHAR(10) DEFAULT 'Medium',
    status VARCHAR(30) DEFAULT 'Planning',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (target_end_date IS NULL OR target_end_date >= start_date),
    CONSTRAINT chk_project_actual_end CHECK (actual_end_date IS NULL OR actual_end_date >= start_date),
    CONSTRAINT chk_project_budget CHECK (budget >= 0.00),
    CONSTRAINT chk_project_priority CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
    CONSTRAINT chk_project_status CHECK (status IN ('Planning', 'Active', 'On Hold', 'Completed', 'Cancelled'))
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    assigned_at DATE NOT NULL DEFAULT CURRENT_DATE,
    released_at DATE,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocation CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00),
    CONSTRAINT chk_assignment_dates CHECK (released_at IS NULL OR released_at >= assigned_at)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    base_salary NUMERIC(12, 2) NOT NULL,
    allowances NUMERIC(12, 2) DEFAULT 0.00,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    deductions NUMERIC(12, 2) DEFAULT 0.00,
    effective_from DATE NOT NULL,
    effective_to DATE,
    is_current BOOLEAN DEFAULT TRUE,
    currency VARCHAR(3) DEFAULT 'USD',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_base_salary CHECK (base_salary > 0.00),
    CONSTRAINT chk_allowances CHECK (allowances >= 0.00),
    CONSTRAINT chk_bonus CHECK (bonus >= 0.00),
    CONSTRAINT chk_deductions CHECK (deductions >= 0.00),
    CONSTRAINT chk_salary_dates CHECK (effective_to IS NULL OR effective_to >= effective_from)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    old_value TEXT,
    new_value TEXT,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(100),
    CONSTRAINT chk_action_type CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

INSERT INTO departments (department_name, budget, cost_center_code, description) VALUES
('Engineering', 2500000.00, 'ENG-1001', 'Core engineering and software development team'),
('Human Resources', 450000.00, 'HRD-2002', 'Recruitment, benefits, and employee relations'),
('Finance', 600000.00, 'FIN-3003', 'Corporate accounting, treasury, and financial planning'),
('Marketing', 850000.00, 'MKT-4004', 'Global product marketing and brand management'),
('Operations', 1200000.00, 'OPS-5005', 'Infrastructure management and customer support');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, manager_id, salary_grade, employment_status, performance_score) VALUES
('Alice', 'Smith', 'alice.smith@enterprise.com', '555-0101', '2020-01-15', 'VP of Engineering', 1, NULL, 'E1', 'Full-Time', 5),
('Bob', 'Jones', 'bob.jones@enterprise.com', '555-0102', '2020-03-10', 'Engineering Manager', 1, 1, 'M2', 'Full-Time', 4),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '555-0103', '2021-06-01', 'Senior Software Engineer', 1, 2, 'I4', 'Full-Time', 4),
('Diana', 'Prince', 'diana.prince@enterprise.com', '555-0104', '2022-01-10', 'Software Engineer', 1, 2, 'I3', 'Full-Time', 3),
('Evan', 'Wright', 'evan.wright@enterprise.com', '555-0105', '2023-05-15', 'Junior Software Engineer', 1, 2, 'I2', 'Full-Time', 3),
('Fiona', 'Gallagher', 'fiona.gallagher@enterprise.com', '555-0201', '2019-11-01', 'HR Director', 2, NULL, 'M3', 'Full-Time', 4),
('George', 'Costanza', 'george.costanza@enterprise.com', '555-0202', '2021-02-15', 'HR Specialist', 2, 6, 'I3', 'Full-Time', 2),
('Harriet', 'Specter', 'harriet.specter@enterprise.com', '555-0301', '2018-05-01', 'Chief Financial Officer', 3, NULL, 'E2', 'Full-Time', 5),
('Ian', 'Malcolm', 'ian.malcolm@enterprise.com', '555-0401', '2020-08-20', 'Marketing Director', 4, NULL, 'M3', 'Full-Time', 4),
('Julia', 'Roberts', 'julia.roberts@enterprise.com', '555-0501', '2017-04-12', 'VP of Operations', 5, NULL, 'E1', 'Full-Time', 5);

INSERT INTO projects (project_name, code_name, start_date, target_end_date, budget, estimated_hours, priority, status) VALUES
('Project Apollo', 'APO-99', '2023-01-01', '2023-12-31', 750000.00, 12000.00, 'Critical', 'Active'),
('Project Zeus', 'ZEU-08', '2023-06-01', '2024-06-01', 500000.00, 8000.00, 'High', 'Active'),
('Project Hermes', 'HER-12', '2024-01-15', '2024-09-30', 250000.00, 4500.00, 'Medium', 'Planning'),
('Legacy Migration', 'LEG-01', '2022-03-01', '2023-05-01', 150000.00, 3000.00, 'Low', 'Completed');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocation_percentage, assigned_at, released_at) VALUES
(2, 1, 'Technical Lead', 50.00, '2023-01-01', NULL),
(2, 2, 'Technical Lead', 50.00, '2023-06-01', NULL),
(3, 1, 'Senior Backend Developer', 100.00, '2023-01-01', NULL),
(4, 1, 'Frontend Developer', 100.00, '2023-01-01', NULL),
(4, 2, 'Frontend Developer', 50.00, '2023-06-01', NULL),
(5, 2, 'Fullstack Developer', 100.00, '2023-06-01', NULL),
(3, 4, 'Senior Backend Developer', 100.00, '2022-03-01', '2023-05-01');

INSERT INTO salaries (employee_id, base_salary, allowances, bonus, deductions, effective_from, effective_to, is_current) VALUES
(1, 180000.00, 15000.00, 25000.00, 5000.00, '2020-01-15', NULL, TRUE),
(2, 130000.00, 10000.00, 15000.00, 4000.00, '2020-03-10', '2022-03-10', FALSE),
(2, 145000.00, 12000.00, 18000.00, 4500.00, '2022-03-10', NULL, TRUE),
(3, 115000.00, 8000.00, 10000.00, 3000.00, '2021-06-01', NULL, TRUE),
(4, 95000.00, 6000.00, 7000.00, 2500.00, '2022-01-10', NULL, TRUE),
(5, 75000.00, 4000.00, 5000.00, 2000.00, '2023-05-15', NULL, TRUE),
(6, 125000.00, 9000.00, 12000.00, 3500.00, '2019-11-01', NULL, TRUE),
(7, 65000.00, 3000.00, 2000.00, 1500.00, '2021-02-15', NULL, TRUE),
(8, 210000.00, 20000.00, 40000.00, 6000.00, '2018-05-01', NULL, TRUE),
(9, 120000.00, 8000.00, 10000.00, 3000.00, '2020-08-20', NULL, TRUE),
(10, 175000.00, 14000.00, 22000.00, 4800.00, '2017-04-12', NULL, TRUE);

INSERT INTO audit_logs (table_name, action_type, record_id, old_value, new_value, ip_address, session_id) VALUES
('departments', 'INSERT', 1, NULL, 'Engineering department initialized with ENG-1001', '192.168.1.50', 'SESS-98721'),
('departments', 'INSERT', 2, NULL, 'HR department initialized with HRD-2002', '192.168.1.50', 'SESS-98721'),
('employees', 'INSERT', 1, NULL, 'Alice Smith hired as VP of Engineering', '192.168.1.52', 'SESS-10492'),
('salaries', 'INSERT', 1, NULL, 'Initial salary profile set for Alice Smith', '192.168.1.52', 'SESS-10492');

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_reporting;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;

GRANT SELECT ON departments TO app_reporting;
GRANT SELECT ON employees TO app_reporting;
GRANT SELECT ON projects TO app_reporting;
GRANT SELECT ON employee_projects TO app_reporting;
GRANT SELECT ON salaries TO app_reporting;
GRANT SELECT ON audit_logs TO app_reporting;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reporting;

GRANT ALL PRIVILEGES ON TABLE departments TO app_developer;
GRANT ALL PRIVILEGES ON TABLE employees TO app_developer;
GRANT ALL PRIVILEGES ON TABLE projects TO app_developer;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_developer;
GRANT ALL PRIVILEGES ON TABLE salaries TO app_developer;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_developer;