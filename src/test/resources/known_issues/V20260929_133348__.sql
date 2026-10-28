DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS equipment;
DROP TABLE IF EXISTS benefits;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_reader;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    manager_name VARCHAR(150),
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    lead_emp_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE employee_projects (
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated NUMERIC(5, 2) DEFAULT 0.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (emp_id, project_id)
);

CREATE TABLE salaries_history (
    history_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    old_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    reason VARCHAR(255)
);

CREATE TABLE benefits (
    benefit_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    plan_name VARCHAR(100) NOT NULL,
    coverage_type VARCHAR(50) NOT NULL,
    monthly_premium NUMERIC(10, 2) NOT NULL,
    enrollment_date DATE NOT NULL
);

CREATE TABLE equipment (
    equip_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    device_name VARCHAR(100) NOT NULL,
    serial_number VARCHAR(100) UNIQUE NOT NULL,
    purchase_value NUMERIC(10, 2) NOT NULL,
    assignment_date DATE NOT NULL
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50) NOT NULL,
    table_affected VARCHAR(100) NOT NULL,
    record_id INTEGER,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload_details TEXT
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';

INSERT INTO departments (dept_name, manager_name, budget, description) VALUES
('Engineering', 'Alice Smith', 1500000.00, 'Core engineering and software development'),
('Marketing', 'Bob Jones', 500000.00, 'Growth, branding, and user acquisition'),
('Human Resources', 'Charlie Brown', 250000.00, 'Talent acquisition and employee relations'),
('Finance', 'Diana Prince', 800000.00, 'Financial planning, accounting, and audits'),
('Sales', 'Evan Wright', 1200000.00, 'Direct and indirect sales pipelines'),
('Customer Success', 'Fiona Gallagher', 300000.00, 'Customer onboarding and support services'),
('Legal', 'Harvey Specter', 450000.00, 'Corporate legal compliance and contracts'),
('Product Management', 'Grace Hopper', 900000.00, 'Product strategy, planning, and design');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, middle_name, nickname) VALUES
('John', 'Doe', 'john.doe@company.com', '2020-01-15', 95000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'), 'Edward', 'Johnny'),
('Jane', 'Miller', 'jane.miller@company.com', '2021-03-22', 110000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'), 'Marie', 'Janey'),
('Michael', 'Johnson', 'michael.j@company.com', '2019-07-10', 85000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Marketing'), NULL, 'Mike'),
('Sarah', 'Connor', 'sarah.c@company.com', '2018-05-14', 125000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Finance'), 'Jean', 'Sallie'),
('David', 'Clark', 'david.clark@company.com', '2022-11-01', 75000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Sales'), 'Lee', 'Dave'),
('Emily', 'Watson', 'emily.w@company.com', '2023-02-15', 65000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Human Resources'), 'Rose', 'Em'),
('Rachel', 'Green', 'rachel.g@company.com', '2021-09-18', 72000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Customer Success'), 'Karen', 'Rach'),
('Louis', 'Litt', 'louis.l@company.com', '2017-04-01', 140000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Legal'), 'Marlowe', 'Litt'),
('Donna', 'Paulsen', 'donna.p@company.com', '2017-04-05', 130000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Legal'), 'Regina', 'Donna'),
('Peter', 'Parker', 'peter.p@company.com', '2022-05-20', 88000.00, (SELECT dept_id FROM departments WHERE dept_name = 'Product Management'), 'Benjamin', 'Spidey');

INSERT INTO projects (project_name, start_date, end_date, budget, lead_emp_id, priority_level)
SELECT 'Project Apollo', '2023-01-01', '2023-12-31', 500000.00, emp_id, 'HIGH'
FROM employees WHERE email = 'jane.miller@company.com';

INSERT INTO projects (project_name, start_date, end_date, budget, lead_emp_id, priority_level)
SELECT 'Project Horizon', '2023-06-01', '2024-06-01', 350000.00, emp_id, 'MEDIUM'
FROM employees WHERE email = 'john.doe@company.com';

INSERT INTO projects (project_name, start_date, end_date, budget, lead_emp_id, priority_level)
SELECT 'Global Campaign 2024', '2024-01-10', NULL, 120000.00, emp_id, 'HIGH'
FROM employees WHERE email = 'michael.j@company.com';

INSERT INTO projects (project_name, start_date, end_date, budget, lead_emp_id, priority_level)
SELECT 'Product Roadmap Q3', '2024-07-01', '2024-09-30', 90000.00, emp_id, 'CRITICAL'
FROM employees WHERE email = 'peter.p@company.com';

INSERT INTO projects (project_name, start_date, end_date, budget, lead_emp_id, priority_level)
SELECT 'Legal Compliance Audit', '2023-10-15', '2024-03-15', 150000.00, emp_id, 'MEDIUM'
FROM employees WHERE email = 'louis.l@company.com';

INSERT INTO employee_projects (emp_id, project_id, hours_allocated)
SELECT
    e.emp_id,
    p.project_id,
    CASE
        WHEN e.email = 'john.doe@company.com' AND p.project_name = 'Project Horizon' THEN 35.50
        WHEN e.email = 'john.doe@company.com' AND p.project_name = 'Project Apollo' THEN 10.00
        WHEN e.email = 'jane.miller@company.com' AND p.project_name = 'Project Apollo' THEN 40.00
        WHEN e.email = 'peter.p@company.com' AND p.project_name = 'Product Roadmap Q3' THEN 45.00
        WHEN e.email = 'louis.l@company.com' AND p.project_name = 'Legal Compliance Audit' THEN 25.00
        WHEN e.email = 'donna.p@company.com' AND p.project_name = 'Legal Compliance Audit' THEN 30.00
        ELSE 15.00
    END
FROM employees e
CROSS JOIN projects p
WHERE
    (p.project_name = 'Project Apollo' AND e.dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'Engineering'))
    OR (p.project_name = 'Project Horizon' AND e.email = 'john.doe@company.com')
    OR (p.project_name = 'Product Roadmap Q3' AND e.email = 'peter.p@company.com')
    OR (p.project_name = 'Legal Compliance Audit' AND e.dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'Legal'));

INSERT INTO salaries_history (emp_id, old_salary, new_salary, change_date, reason)
SELECT
    emp_id,
    salary - (salary * 0.10),
    salary,
    hire_date + INTERVAL '1 year',
    'Annual performance merit increase'
FROM employees
WHERE hire_date + INTERVAL '1 year' <= CURRENT_DATE;

INSERT INTO benefits (emp_id, plan_name, coverage_type, monthly_premium, enrollment_date)
SELECT
    emp_id,
    CASE 
        WHEN salary > 100000.00 THEN 'Platinum Care PPO'
        ELSE 'Gold Standard HMO'
    END,
    'HEALTH_DENTAL',
    CASE 
        WHEN salary > 100000.00 THEN 450.00
        ELSE 300.00
    END,
    hire_date + INTERVAL '30 days'
FROM employees;

INSERT INTO equipment (emp_id, device_name, serial_number, purchase_value, assignment_date)
SELECT
    emp_id,
    CASE 
        WHEN dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'Engineering') THEN 'MacBook Pro 16 Inch'
        ELSE 'ThinkPad T14'
    END,
    'SN-' || emp_id || '-X77A',
    CASE 
        WHEN dept_id = (SELECT dept_id FROM departments WHERE dept_name = 'Engineering') THEN 2499.00
        ELSE 1299.00
    END,
    hire_date
FROM employees;

INSERT INTO audit_logs (action_type, table_affected, record_id, performed_by, action_timestamp, payload_details)
SELECT
    'INITIAL_DATA_LOAD',
    'employees',
    emp_id,
    'SYSTEM_MIGRATION_AGENT',
    CURRENT_TIMESTAMP,
    'Migrated record for employee: ' || first_name || ' ' || last_name || ' (Email: ' || email || ') into department ID: ' || COALESCE(CAST(dept_id AS VARCHAR), 'N/A')
FROM employees;

INSERT INTO audit_logs (action_type, table_affected, record_id, performed_by, action_timestamp, payload_details)
SELECT
    'PROJECT_ASSIGNMENT',
    'employee_projects',
    emp_id,
    'SYSTEM_MIGRATION_AGENT',
    CURRENT_TIMESTAMP,
    'Assigned employee ID ' || CAST(emp_id AS VARCHAR) || ' to project ID ' || CAST(project_id AS VARCHAR) || ' with ' || CAST(hours_allocated AS VARCHAR) || ' hours allocated.'
FROM employee_projects;

UPDATE departments d
SET budget = d.budget + (
    SELECT COALESCE(SUM(p.budget), 0) * 0.15
    FROM projects p
    JOIN employees e ON p.lead_emp_id = e.emp_id
    WHERE e.dept_id = d.dept_id
)
WHERE d.dept_id IN (
    SELECT DISTINCT e.dept_id
    FROM employees e
    JOIN projects p ON p.lead_emp_id = e.emp_id
);

UPDATE employees
SET salary = salary * 1.05
WHERE emp_id IN (
    SELECT lead_emp_id
    FROM projects
    WHERE priority_level = 'CRITICAL' OR priority_level = 'HIGH'
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT ALL PRIVILEGES ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT USAGE ON SCHEMA public TO report_reader;
GRANT SELECT ON departments TO report_reader;
GRANT SELECT ON employees TO report_reader;
GRANT SELECT ON projects TO report_reader;
GRANT SELECT ON employee_projects TO report_reader;
GRANT SELECT ON salaries_history TO report_reader;
GRANT SELECT ON benefits TO report_reader;
GRANT SELECT ON equipment TO report_reader;
GRANT SELECT ON audit_logs TO report_reader;