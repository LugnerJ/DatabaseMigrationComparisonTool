DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS app_write_user;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center_code VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    manager_name VARCHAR(150),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INTEGER NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    performance_score INTEGER DEFAULT 3,
    metadata JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'Planning',
    estimated_cost NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_assigned VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE
);

CREATE TABLE financial_records (
    record_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL,
    fiscal_year INTEGER NOT NULL,
    quarter INTEGER NOT NULL,
    revenue NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    expenses NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    net_profit NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.25,
    audited BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_financial_dept FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_name, cost_center_code, budget, manager_name)
VALUES
(
    UPPER('Human Resources'),
    'HR-' || TO_CHAR(CURRENT_DATE, 'YYYY') || '-' || LPAD(CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR), 3, '0'),
    CAST(150000.00 + (RANDOM() * 50000.00) AS NUMERIC(15, 2)),
    'Sarah Jenkins'
),
(
    UPPER('Engineering'),
    'ENG-' || TO_CHAR(CURRENT_DATE, 'YYYY') || '-' || LPAD(CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR), 3, '0'),
    CAST(800000.00 + (RANDOM() * 200000.00) AS NUMERIC(15, 2)),
    'David Lightman'
),
(
    UPPER('Sales and Marketing'),
    'MKT-' || TO_CHAR(CURRENT_DATE, 'YYYY') || '-' || LPAD(CAST(FLOOR(100 + RANDOM() * 900) AS VARCHAR), 3, '0'),
    CAST(450000.00 + (RANDOM() * 100000.00) AS NUMERIC(15, 2)),
    'Elena Rostova'
);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, is_active, performance_score, metadata)
VALUES
(
    'John',
    'Doe',
    LOWER('john.doe@' || REPLACE(LOWER('Engineering'), ' ', '') || '.company.com'),
    CURRENT_DATE - CAST('1095 days' AS INTERVAL),
    CAST(85000.00 + (RANDOM() * 15000.00) AS NUMERIC(12, 2)),
    (SELECT department_id FROM departments WHERE department_name = UPPER('Engineering') LIMIT 1),
    TRUE,
    4,
    CAST('{"skills": ["Go", "Kubernetes", "PostgreSQL"], "certification": true}' AS JSONB)
),
(
    'Jane',
    'Smith',
    LOWER('jane.smith@' || REPLACE(LOWER('Engineering'), ' ', '') || '.company.com'),
    CURRENT_DATE - CAST('730 days' AS INTERVAL),
    CAST(95000.00 + (RANDOM() * 25000.00) AS NUMERIC(12, 2)),
    (SELECT department_id FROM departments WHERE department_name = UPPER('Engineering') LIMIT 1),
    TRUE,
    5,
    CAST('{"skills": ["Rust", "Python", "AWS"], "certification": true}' AS JSONB)
),
(
    'Alice',
    'Johnson',
    LOWER('alice.johnson@' || REPLACE(LOWER('Human Resources'), ' ', '') || '.company.com'),
    CURRENT_DATE - CAST('365 days' AS INTERVAL),
    CAST(55000.00 + (RANDOM() * 10000.00) AS NUMERIC(12, 2)),
    (SELECT department_id FROM departments WHERE department_name = UPPER('Human Resources') LIMIT 1),
    TRUE,
    3,
    CAST('{"skills": ["HRIS", "Talent Acquisition"], "certification": false}' AS JSONB)
),
(
    'Bob',
    'Brown',
    LOWER('bob.brown@' || REPLACE(LOWER('Sales and Marketing'), ' ', '') || '.company.com'),
    CURRENT_DATE - CAST('1460 days' AS INTERVAL),
    CAST(70000.00 + (RANDOM() * 30000.00) AS NUMERIC(12, 2)),
    (SELECT department_id FROM departments WHERE department_name = UPPER('Sales and Marketing') LIMIT 1),
    TRUE,
    2,
    CAST('{"skills": ["SEO", "AdWords", "CRM"], "certification": true}' AS JSONB)
);

INSERT INTO projects (project_name, start_date, end_date, status, estimated_cost, actual_cost, description)
VALUES
(
    'Project Alpha',
    CURRENT_DATE - CAST('180 days' AS INTERVAL),
    CURRENT_DATE + CAST('180 days' AS INTERVAL),
    'Active',
    CAST(250000.00 AS NUMERIC(15, 2)),
    CAST(120000.00 AS NUMERIC(15, 2)),
    'The primary initiative for scalable microservices architecture rollout across the engineering department'
),
(
    'Project Beta',
    CURRENT_DATE - CAST('30 days' AS INTERVAL),
    CURRENT_DATE + CAST('335 days' AS INTERVAL),
    'Planning',
    CAST(150000.00 AS NUMERIC(15, 2)),
    0.00,
    'Marketing automation system integration with modern cloud CRM tools and legacy reporting dashboards'
);

INSERT INTO employee_projects (employee_id, project_id, role_assigned, hours_allocated)
VALUES
(
    (SELECT employee_id FROM employees WHERE email = 'john.doe@engineering.company.com' LIMIT 1),
    (SELECT project_id FROM projects WHERE project_name = 'Project Alpha' LIMIT 1),
    CASE 
        WHEN (SELECT salary FROM employees WHERE email = 'john.doe@engineering.company.com') > 90000 
        THEN 'Principal Architect' 
        ELSE 'Senior Software Engineer' 
    END,
    38.50
),
(
    (SELECT employee_id FROM employees WHERE email = 'jane.smith@engineering.company.com' LIMIT 1),
    (SELECT project_id FROM projects WHERE project_name = 'Project Alpha' LIMIT 1),
    'Lead Designer',
    40.00
),
(
    (SELECT employee_id FROM employees WHERE email = 'bob.brown@salesandmarketing.company.com' LIMIT 1),
    (SELECT project_id FROM projects WHERE project_name = 'Project Beta' LIMIT 1),
    'Campaign Director',
    25.00
);

INSERT INTO financial_records (department_id, fiscal_year, quarter, revenue, expenses, net_profit, tax_rate, audited)
VALUES
(
    (SELECT department_id FROM departments WHERE department_name = UPPER('Engineering') LIMIT 1),
    CAST(TO_CHAR(CURRENT_DATE, 'YYYY') AS INTEGER),
    1,
    CAST(1500000.00 AS NUMERIC(15, 2)),
    CAST(950000.00 + (SELECT SUM(salary) FROM employees WHERE department_id = (SELECT department_id FROM departments WHERE department_name = UPPER('Engineering') LIMIT 1)) AS NUMERIC(15, 2)),
    CAST(1500000.00 - (950000.00 + (SELECT SUM(salary) FROM employees WHERE department_id = (SELECT department_id FROM departments WHERE department_name = UPPER('Engineering') LIMIT 1))) AS NUMERIC(15, 2)),
    0.21,
    TRUE
),
(
    (SELECT department_id FROM departments WHERE department_name = UPPER('Sales and Marketing') LIMIT 1),
    CAST(TO_CHAR(CURRENT_DATE, 'YYYY') AS INTEGER),
    1,
    CAST(1100000.00 AS NUMERIC(15, 2)),
    CAST(500000.00 + (SELECT SUM(salary) FROM employees WHERE department_id = (SELECT department_id FROM departments WHERE department_name = UPPER('Sales and Marketing') LIMIT 1)) AS NUMERIC(15, 2)),
    CAST(1100000.00 - (500000.00 + (SELECT SUM(salary) FROM employees WHERE department_id = (SELECT department_id FROM departments WHERE department_name = UPPER('Sales and Marketing') LIMIT 1))) AS NUMERIC(15, 2)),
    0.21,
    FALSE
);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values)
SELECT
    'employees' AS table_name,
    'MIGRATION_INIT' AS operation_type,
    employee_id,
    CAST('{}' AS JSONB) AS old_values,
    CAST(
        '{"name": "' || first_name || ' ' || last_name || 
        '", "department": "' || (SELECT department_name FROM departments WHERE department_id = employees.department_id) || 
        '", "annual_salary": ' || salary || '}' 
        AS JSONB
    ) AS new_values
FROM employees;

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM app_write_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM report_viewer;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM migration_admin;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO report_viewer;
GRANT USAGE ON SCHEMA public TO app_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE employees TO report_viewer;
GRANT SELECT ON TABLE departments TO report_viewer;
GRANT SELECT ON TABLE projects TO report_viewer;
GRANT SELECT ON TABLE employee_projects TO report_viewer;
GRANT SELECT ON TABLE financial_records TO report_viewer;
GRANT SELECT ON TABLE audit_logs TO report_viewer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE financial_records TO app_write_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_write_user;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE employees_employee_id_seq TO app_write_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE departments_department_id_seq TO app_write_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE projects_project_id_seq TO app_write_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE financial_records_record_id_seq TO app_write_user;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO app_write_user;