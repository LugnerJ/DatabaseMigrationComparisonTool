DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS asset_types;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 50000.00,
    cost_center_code VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 10000.00 AND budget <= 50000000.00),
    CONSTRAINT chk_cost_center_format CHECK (LENGTH(cost_center_code) >= 5 AND cost_center_code LIKE 'CC-%')
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    initiation_date DATE NOT NULL DEFAULT CURRENT_DATE,
    dept_id INT NOT NULL,
    employee_role VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    performance_rating INT,
    base_salary NUMERIC(12, 2) NOT NULL,
    annual_bonus NUMERIC(12, 2) DEFAULT 0.00,
    system_notes TEXT,
    CONSTRAINT fk_employee_department FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    CONSTRAINT chk_employee_status CHECK (status IN ('active', 'inactive', 'on_leave', 'suspended', 'terminated')),
    CONSTRAINT chk_performance_rating CHECK (performance_rating IS NULL OR (performance_rating >= 1 AND performance_rating <= 5)),
    CONSTRAINT chk_employee_email CHECK (email LIKE '%@company.com' OR email LIKE '%@subsidiary.com'),
    CONSTRAINT chk_salary_range CHECK (base_salary >= 20000.00 AND base_salary <= 10000000.00)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    emp_id INT NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    effective_date DATE NOT NULL,
    approved_by VARCHAR(100) NOT NULL,
    is_current BOOLEAN DEFAULT TRUE,
    notes VARCHAR(500),
    CONSTRAINT fk_salary_employee FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    CONSTRAINT chk_salary_amount CHECK (amount > 0.00)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    estimated_end_date DATE NOT NULL,
    actual_end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    priority_level VARCHAR(10) NOT NULL DEFAULT 'medium',
    CONSTRAINT chk_project_dates CHECK (estimated_end_date >= start_date),
    CONSTRAINT chk_project_actual_end CHECK (actual_end_date IS NULL OR actual_end_date >= start_date),
    CONSTRAINT chk_project_priority CHECK (priority_level IN ('low', 'medium', 'high', 'critical')),
    CONSTRAINT chk_project_budget CHECK (budget > 0.00)
);

CREATE TABLE employee_projects (
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    role_assigned VARCHAR(100) NOT NULL,
    hours_allocated INT NOT NULL DEFAULT 40,
    assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (emp_id, project_id),
    CONSTRAINT fk_emp_proj_employee FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES projects(project_id),
    CONSTRAINT chk_hours_allocated CHECK (hours_allocated > 0 AND hours_allocated <= 168)
);

CREATE TABLE asset_types (
    type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL UNIQUE,
    depreciation_rate_annual NUMERIC(5, 2) NOT NULL DEFAULT 10.00,
    CONSTRAINT chk_depreciation_rate CHECK (depreciation_rate_annual >= 0.00 AND depreciation_rate_annual <= 100.00)
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(150) NOT NULL,
    serial_number VARCHAR(100) NOT NULL UNIQUE,
    type_id INT NOT NULL,
    purchase_date DATE NOT NULL DEFAULT CURRENT_DATE,
    purchase_price NUMERIC(12, 2) NOT NULL,
    assigned_to_emp INT,
    is_operational BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_asset_type FOREIGN KEY (type_id) REFERENCES asset_types(type_id),
    CONSTRAINT fk_asset_assigned FOREIGN KEY (assigned_to_emp) REFERENCES employees(emp_id),
    CONSTRAINT chk_asset_price CHECK (purchase_price >= 0.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    performed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    log_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    record_id INT NOT NULL,
    additional_info TEXT,
    CONSTRAINT chk_operation_type CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE'))
);

INSERT INTO departments (dept_name, budget, cost_center_code, is_active)
VALUES 
('Human Resources', 150000.00 + (12.0 * 500.00), 'CC-' || UPPER(SUBSTRING('Human Resources', 1, 3)) || '-01', TRUE),
('Engineering', 1200000.00 - (50000.00 / 2.0), 'CC-' || UPPER(SUBSTRING('Engineering', 1, 3)) || '-02', TRUE),
('Sales and Marketing', 650000.00 * 1.15, 'CC-' || UPPER(SUBSTRING('Sales and Marketing', 1, 3)) || '-03', TRUE),
('Finance & Administration', COALESCE(NULL, 450000.00, 300000.00), 'CC-' || UPPER(SUBSTRING('Finance', 1, 3)) || '-04', TRUE),
('Legal and Compliance', CASE WHEN 1=1 THEN 300000.00 ELSE 150000.00 END, 'CC-' || UPPER(SUBSTRING('Legal', 1, 3)) || '-05', TRUE);

INSERT INTO employees (first_name, last_name, email, initiation_date, dept_id, employee_role, status, performance_rating, base_salary, annual_bonus, system_notes)
SELECT 
    'John',
    'Doe',
    LOWER('John' || '.' || 'Doe' || '@company.com'),
    CAST('2021-03-15' AS DATE),
    dept_id,
    'Senior Software Engineer',
    'active',
    4,
    85000.00,
    85000.00 * 0.10,
    'Initial hire notes for John Doe. Setup complete on ' || CAST(CURRENT_TIMESTAMP AS VARCHAR(100))
FROM departments WHERE dept_name = 'Engineering';

INSERT INTO employees (first_name, last_name, email, initiation_date, dept_id, employee_role, status, performance_rating, base_salary, annual_bonus, system_notes)
SELECT 
    'Jane',
    'Smith',
    LOWER('Jane' || '.' || 'Smith' || '@company.com'),
    CAST('2020-06-01' AS DATE),
    dept_id,
    'Engineering Director',
    'active',
    5,
    145000.00,
    145000.00 * 0.15,
    'Director level system check execution'
FROM departments WHERE dept_name = 'Engineering';

INSERT INTO employees (first_name, last_name, email, initiation_date, dept_id, employee_role, status, performance_rating, base_salary, annual_bonus, system_notes)
SELECT 
    'Robert',
    'Johnson',
    LOWER('Robert' || '.' || 'Johnson' || '@company.com'),
    CAST('2019-11-10' AS DATE),
    dept_id,
    'VP of Finance',
    'active',
    5,
    180000.00,
    180000.00 * 0.25,
    'Approved by board of directors on ' || CAST('2019-10-01' AS VARCHAR(50))
FROM departments WHERE dept_name = 'Finance & Administration';

INSERT INTO employees (first_name, last_name, email, initiation_date, dept_id, employee_role, status, performance_rating, base_salary, annual_bonus, system_notes)
SELECT 
    'Emily',
    'Davis',
    LOWER('Emily' || '.' || 'Davis' || '@subsidiary.com'),
    CAST('2022-01-10' AS DATE),
    dept_id,
    'HR Specialist',
    'active',
    3,
    55000.00,
    55000.00 * 0.05,
    'Onboarded virtually due to corporate policy.'
FROM departments WHERE dept_name = 'Human Resources';

INSERT INTO salaries (emp_id, amount, effective_date, approved_by, is_current, notes)
SELECT 
    emp_id,
    base_salary,
    initiation_date,
    'HR_SYSTEM_AUTO_MODULE',
    TRUE,
    'Starting salary matching contract for ' || first_name || ' ' || last_name
FROM employees;

INSERT INTO projects (project_name, description, start_date, estimated_end_date, actual_end_date, budget, priority_level)
VALUES
('Project Alpha', 'Development of the core API platform and microservices framework', '2023-01-01', '2023-12-31', NULL, 500000.00, 'high'),
('Project Beta', 'Migration of legacy on-premises databases to postgreSQL high availability cluster', '2023-04-15', '2023-10-15', '2023-10-10', 250000.00, 'medium'),
('Project Gamma', 'Redesign of customer facing mobile portal using reactive modern components', '2023-08-01', '2024-06-30', NULL, 750000.00, 'critical');

INSERT INTO employee_projects (emp_id, project_id, role_assigned, hours_allocated, assignment_date)
SELECT 
    e.emp_id,
    p.project_id,
    'Lead Architect',
    CASE WHEN p.priority_level = 'critical' THEN 35 ELSE 20 END,
    CURRENT_DATE
FROM employees e, projects p
WHERE e.employee_role LIKE '%Director%' AND p.project_name = 'Project Alpha';

INSERT INTO employee_projects (emp_id, project_id, role_assigned, hours_allocated, assignment_date)
SELECT 
    e.emp_id,
    p.project_id,
    'Primary Developer',
    40,
    CURRENT_DATE
FROM employees e, projects p
WHERE e.first_name = 'John' AND p.project_name = 'Project Beta';

INSERT INTO asset_types (type_name, depreciation_rate_annual)
VALUES 
('Laptops and Workstations', 33.33),
('Servers and Networking Hardware', 20.00),
('Office Furniture and Fixtures', 10.00),
('Mobile Devices', 50.00);

INSERT INTO company_assets (asset_name, serial_number, type_id, purchase_date, purchase_price, assigned_to_emp, is_operational)
SELECT 
    'MacBook Pro 16 Inch M2',
    'SN-MBP16-981273',
    type_id,
    CURRENT_DATE - 180,
    2899.99,
    (SELECT emp_id FROM employees WHERE first_name = 'John' LIMIT 1),
    TRUE
FROM asset_types WHERE type_name = 'Laptops and Workstations';

INSERT INTO company_assets (asset_name, serial_number, type_id, purchase_date, purchase_price, assigned_to_emp, is_operational)
SELECT 
    'Dell XPS 15 Workstation',
    'SN-DELL15-546372',
    type_id,
    CURRENT_DATE - 90,
    2199.50,
    (SELECT emp_id FROM employees WHERE first_name = 'Jane' LIMIT 1),
    TRUE
FROM asset_types WHERE type_name = 'Laptops and Workstations';

INSERT INTO company_assets (asset_name, serial_number, type_id, purchase_date, purchase_price, assigned_to_emp, is_operational)
SELECT 
    'iPhone 14 Pro Max Enterprise Edition',
    'SN-IPH14-112938',
    type_id,
    CURRENT_DATE - 30,
    1299.00,
    (SELECT emp_id FROM employees WHERE first_name = 'Robert' LIMIT 1),
    TRUE
FROM asset_types WHERE type_name = 'Mobile Devices';

INSERT INTO audit_logs (table_name, operation_type, performed_by, record_id, additional_info)
VALUES (
    'departments', 
    'INSERT', 
    CURRENT_USER, 
    1, 
    'Created initial department HR with budget allocation of ' || CAST(150000.00 + (12.0 * 500.00) AS VARCHAR(100)) || ' dollars.'
);

UPDATE employees 
SET annual_bonus = base_salary * (CASE WHEN performance_rating = 5 THEN 0.20 WHEN performance_rating = 4 THEN 0.12 ELSE 0.05 END)
WHERE status = 'active';

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;