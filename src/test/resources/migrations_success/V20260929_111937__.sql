DROP TABLE IF EXISTS department_performance_report;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS financial_records;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS erp_read_only_user;
DROP ROLE IF EXISTS erp_read_write_user;
DROP ROLE IF EXISTS erp_admin_user;

CREATE USER erp_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_read_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER erp_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_department_budget CHECK (budget >= 0.00),
    CONSTRAINT chk_department_code_length CHECK (LENGTH(department_code) >= 2)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_rating INT,
    job_title VARCHAR(100) NOT NULL,
    metadata JSONB,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_salary CHECK (salary > 0.00),
    CONSTRAINT chk_performance_rating CHECK (performance_rating IS NULL OR (performance_rating >= 1 AND performance_rating <= 5)),
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%')
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    allocated_budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'Planning',
    lead_employee_id INT REFERENCES employees(employee_id),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_budget CHECK (allocated_budget >= 0.00),
    CONSTRAINT chk_project_status CHECK (status IN ('Planning', 'Active', 'Suspended', 'Completed', 'Cancelled'))
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_employee_id INT REFERENCES employees(employee_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(20) NOT NULL DEFAULT 'Medium',
    estimated_hours NUMERIC(6, 2) NOT NULL DEFAULT 0.00,
    actual_hours NUMERIC(6, 2) DEFAULT 0.00,
    created_date DATE DEFAULT CURRENT_DATE,
    due_date DATE,
    completed_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT chk_task_hours CHECK (estimated_hours >= 0.00 AND (actual_hours IS NULL OR actual_hours >= 0.00)),
    CONSTRAINT chk_task_priority CHECK (priority IN ('Low', 'Medium', 'High', 'Critical'))
);

CREATE TABLE financial_records (
    record_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    project_id INT REFERENCES projects(project_id),
    amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    description TEXT NOT NULL,
    approved_by_employee_id INT REFERENCES employees(employee_id),
    is_audited BOOLEAN DEFAULT FALSE,
    CONSTRAINT chk_transaction_type CHECK (transaction_type IN ('Expense', 'Revenue', 'Internal_Transfer')),
    CONSTRAINT chk_amount_non_zero CHECK (amount <> 0.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    old_state JSONB,
    new_state JSONB,
    performed_by_role VARCHAR(100) DEFAULT CURRENT_USER,
    timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

INSERT INTO departments (department_name, department_code, budget, is_active) VALUES
('Human Resources', 'HR', 150000.00 + (12 * 500.00), TRUE);
INSERT INTO departments (department_name, department_code, budget, is_active) VALUES
('Engineering', 'ENG', 1250000.00 * 1.15, TRUE);
INSERT INTO departments (department_name, department_code, budget, is_active) VALUES
('Finance', 'FIN', 500000.00 - (50000.00 / 2), TRUE);
INSERT INTO departments (department_name, department_code, budget, is_active) VALUES
('Marketing', 'MKT', 350000.00, TRUE);
INSERT INTO departments (department_name, department_code, budget, is_active) VALUES
('Sales', 'SLS', 600000.00 + (1000.00 * 25), TRUE);

INSERT INTO employees (department_id, first_name, last_name, middle_name, email, hire_date, salary, performance_rating, job_title, metadata) VALUES
(1, 'Alice', 'Smith', 'Marie', 'alice.smith@enterprise.com', '2021-03-15', 75000.00, 4, 'HR Director', '{"skills": ["recruiting", "mediation"], "languages": ["English", "Spanish"]}'::jsonb);
INSERT INTO employees (department_id, first_name, last_name, middle_name, email, hire_date, salary, performance_rating, job_title, metadata) VALUES
(2, 'Bob', 'Jones', 'Alexander', 'bob.jones@enterprise.com', '2020-01-10', 120000.00, 5, 'Principal Architect', '{"skills": ["Java", "PostgreSQL", "AWS"], "certifications": ["AWS Professional"]}'::jsonb);
INSERT INTO employees (department_id, first_name, last_name, middle_name, email, hire_date, salary, performance_rating, job_title, metadata) VALUES
(2, 'Charlie', 'Brown', NULL, 'charlie.brown@enterprise.com', '2022-06-01', 85000.00, 3, 'Software Engineer', '{"skills": ["Python", "Docker"], "onboarding_completed": true}'::jsonb);
INSERT INTO employees (department_id, first_name, last_name, middle_name, email, hire_date, salary, performance_rating, job_title, metadata) VALUES
(3, 'Diana', 'Prince', 'Grace', 'diana.prince@enterprise.com', '2019-11-12', 110000.00, 5, 'Chief Financial Officer', '{"skills": ["forecasting", "sap"], "clearance": "high"}'::jsonb);
INSERT INTO employees (department_id, first_name, last_name, middle_name, email, hire_date, salary, performance_rating, job_title, metadata) VALUES
(4, 'Evan', 'Wright', 'Thomas', 'evan.wright@enterprise.com', '2023-02-20', 65000.00, NULL, 'Marketing Specialist', '{"skills": ["SEO", "AdWords"]}'::jsonb);

INSERT INTO projects (project_name, start_date, end_date, allocated_budget, status, lead_employee_id, is_confidential) VALUES
('NextGen Platform', '2023-01-01', '2024-12-31', 500000.00, 'Active', 2, FALSE);
INSERT INTO projects (project_name, start_date, end_date, allocated_budget, status, lead_employee_id, is_confidential) VALUES
('Financial Audit 2024', '2024-01-15', '2024-06-30', 50000.00, 'Active', 4, TRUE);
INSERT INTO projects (project_name, start_date, end_date, allocated_budget, status, lead_employee_id, is_confidential) VALUES
('Brand Reimagined', '2023-08-01', NULL, 120000.00, 'Planning', 5, FALSE);

INSERT INTO tasks (project_id, assigned_employee_id, task_title, description, priority, estimated_hours, actual_hours, due_date) VALUES
(1, 2, 'Architecture Design', 'Design the database and microservices layout', 'Critical', 120.00, 115.50, '2023-02-28');
INSERT INTO tasks (project_id, assigned_employee_id, task_title, description, priority, estimated_hours, actual_hours, due_date) VALUES
(1, 3, 'Backend Implementation', 'Develop REST APIs and data persistence layer', 'High', 250.00, 240.00, '2023-11-30');
INSERT INTO tasks (project_id, assigned_employee_id, task_title, description, priority, estimated_hours, actual_hours, due_date) VALUES
(2, 4, 'Ledger Verification', 'Review general ledger accounts and transactions', 'High', 80.00, 45.00, '2024-04-15');
INSERT INTO tasks (project_id, assigned_employee_id, task_title, description, priority, estimated_hours, actual_hours, due_date) VALUES
(3, 5, 'Logo Mockups', 'Create initial design drafts for the new brand identity', 'Medium', 40.00, 0.00, '2024-09-30');

INSERT INTO financial_records (department_id, project_id, amount, transaction_type, transaction_date, description, approved_by_employee_id) VALUES
(2, 1, -15000.00, 'Expense', '2023-05-10 14:30:00', 'Server infrastructure provisioning cost', 2);
INSERT INTO financial_records (department_id, project_id, amount, transaction_type, transaction_date, description, approved_by_employee_id) VALUES
(3, 2, -5000.00, 'Expense', '2024-02-01 09:00:00', 'External auditor consultant deposit', 4);
INSERT INTO financial_records (department_id, project_id, amount, transaction_type, transaction_date, description, approved_by_employee_id) VALUES
(3, NULL, 50000.00, 'Revenue', '2024-03-01 11:15:00', 'Quarterly operations funding allocation', 4);

INSERT INTO audit_logs (table_name, action_performed, old_state, new_state) VALUES
('employees', 'INSERT', NULL, '{"employee_id": 1, "email": "alice.smith@enterprise.com", "salary": 75000.00}'::jsonb);
INSERT INTO audit_logs (table_name, action_performed, old_state, new_state) VALUES
('employees', 'INSERT', NULL, '{"employee_id": 2, "email": "bob.jones@enterprise.com", "salary": 120000.00}'::jsonb);

CREATE TABLE department_performance_report (
    report_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    total_employees INT,
    average_salary NUMERIC(12, 2),
    total_projects INT,
    total_estimated_hours NUMERIC(10, 2),
    total_actual_hours NUMERIC(10, 2),
    efficiency_ratio NUMERIC(5, 2),
    top_perf_employee_name VARCHAR(205),
    generated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO department_performance_report (
    department_name,
    total_employees,
    average_salary,
    total_projects,
    total_estimated_hours,
    total_actual_hours,
    efficiency_ratio,
    top_perf_employee_name
)
WITH dept_stats AS (
    SELECT
        d.department_id,
        d.department_name,
        COUNT(e.employee_id) AS total_employees,
        ROUND(COALESCE(AVG(e.salary), 0), 2) AS average_salary
    FROM departments d
    LEFT JOIN employees e ON d.department_id = e.department_id
    GROUP BY d.department_id, d.department_name
),
proj_stats AS (
    SELECT
        e.department_id,
        COUNT(DISTINCT p.project_id) AS total_projects,
        SUM(COALESCE(t.estimated_hours, 0)) AS total_est_hours,
        SUM(COALESCE(t.actual_hours, 0)) AS total_act_hours
    FROM employees e
    LEFT JOIN projects p ON e.employee_id = p.lead_employee_id
    LEFT JOIN tasks t ON p.project_id = t.project_id
    GROUP BY e.department_id
),
best_employees AS (
    SELECT DISTINCT ON (e.department_id)
        e.department_id,
        e.first_name || ' ' || e.last_name AS employee_full_name,
        e.performance_rating
    FROM employees e
    ORDER BY e.department_id, e.performance_rating DESC NULLS LAST, e.salary DESC
)
SELECT
    ds.department_name,
    ds.total_employees,
    ds.average_salary,
    COALESCE(ps.total_projects, 0) AS total_projects,
    COALESCE(ps.total_est_hours, 0) AS total_estimated_hours,
    COALESCE(ps.total_act_hours, 0) AS total_actual_hours,
    CASE
        WHEN COALESCE(ps.total_est_hours, 0) > 0 THEN
            ROUND((COALESCE(ps.total_act_hours, 0) / COALESCE(ps.total_est_hours, 0)) * 100.0, 2)
        ELSE
            0.00
    END AS efficiency_ratio,
    COALESCE(be.employee_full_name, 'No Employees Assigned') AS top_perf_employee_name
FROM dept_stats ds
LEFT JOIN proj_stats ps ON ds.department_id = ps.department_id
LEFT JOIN best_employees be ON ds.department_id = be.department_id;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT SELECT ON departments TO erp_read_only_user;
GRANT SELECT ON employees TO erp_read_only_user;
GRANT SELECT ON projects TO erp_read_only_user;
GRANT SELECT ON tasks TO erp_read_only_user;
GRANT SELECT ON financial_records TO erp_read_only_user;
GRANT SELECT ON audit_logs TO erp_read_only_user;
GRANT SELECT ON department_performance_report TO erp_read_only_user;

GRANT SELECT, INSERT, UPDATE ON departments TO erp_read_write_user;
GRANT SELECT, INSERT, UPDATE ON employees TO erp_read_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO erp_read_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO erp_read_write_user;
GRANT SELECT, INSERT, UPDATE ON financial_records TO erp_read_write_user;
GRANT SELECT, INSERT ON audit_logs TO erp_read_write_user;
GRANT SELECT ON department_performance_report TO erp_read_write_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO erp_read_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO erp_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO erp_admin_user;