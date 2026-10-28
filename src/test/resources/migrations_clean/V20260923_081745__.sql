DROP VIEW IF EXISTS employee_comprehensive_report;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_read_user;
DROP USER IF EXISTS analytics_reporter;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center VARCHAR(100) NOT NULL,
    manager_id INT,
    description TEXT,
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_cost_center CHECK (char_length(cost_center) >= 4 AND cost_center LIKE 'CC-%')
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(15, 2) NOT NULL,
    bonus_percentage NUMERIC(5, 2) DEFAULT 0.00,
    department_id INT REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    employee_metadata JSONB,
    CONSTRAINT chk_salary CHECK (salary > 0),
    CONSTRAINT chk_bonus CHECK (bonus_percentage >= 0 AND bonus_percentage <= 100),
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%.%')
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(20, 2) NOT NULL,
    spent_amount NUMERIC(20, 2) DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    project_details JSONB,
    CONSTRAINT chk_budget CHECK (budget >= 0),
    CONSTRAINT chk_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_status CHECK (status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE employee_projects (
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_assigned VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocation CHECK (allocation_percentage > 0 AND allocation_percentage <= 100.00)
);

CREATE TABLE salary_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    previous_salary NUMERIC(15, 2) NOT NULL,
    new_salary NUMERIC(15, 2) NOT NULL,
    change_reason TEXT,
    approved_by INT REFERENCES employees(employee_id),
    effective_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_salary_diff CHECK (new_salary <> previous_salary)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    old_data JSONB,
    new_data JSONB,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE VIEW employee_comprehensive_report AS
WITH project_summary AS (
    SELECT
        ep.employee_id,
        COUNT(ep.project_id) AS total_projects,
        SUM(p.budget * (ep.allocation_percentage / 100.0)) AS total_allocated_budget,
        ARRAY_TO_STRING(ARRAY_AGG(p.project_name), ', ') AS assigned_projects
    FROM employee_projects ep
    JOIN projects p ON ep.project_id = p.project_id
    GROUP BY ep.employee_id
),
salary_progression AS (
    SELECT
        employee_id,
        COUNT(history_id) AS salary_changes_count,
        AVG(new_salary - previous_salary) AS average_raise,
        MAX(new_salary) - MIN(previous_salary) AS total_lifetime_raise
    FROM salary_history
    GROUP BY employee_id
)
SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    e.job_title,
    e.salary,
    e.bonus_percentage,
    (e.salary * (1 + (e.bonus_percentage / 100.0))) AS total_compensation,
    d.dept_name AS department_name,
    d.cost_center AS department_cost_center,
    COALESCE(ps.total_projects, 0) AS total_projects_assigned,
    COALESCE(ps.total_allocated_budget, 0.00) AS total_allocated_budget,
    COALESCE(ps.assigned_projects, 'None') AS assigned_projects,
    COALESCE(sp.salary_changes_count, 0) AS salary_changes_count,
    COALESCE(sp.average_raise, 0.00) AS average_raise,
    COALESCE(sp.total_lifetime_raise, 0.00) AS total_lifetime_raise,
    CASE
        WHEN e.salary > 120000 THEN 'Tier 1 (High)'
        WHEN e.salary > 80000 THEN 'Tier 2 (Mid-High)'
        WHEN e.salary > 50000 THEN 'Tier 3 (Mid)'
        ELSE 'Tier 4 (Entry)'
    END AS salary_tier,
    CASE
        WHEN COALESCE(ps.total_projects, 0) >= 3 THEN 'Over-allocated'
        WHEN COALESCE(ps.total_projects, 0) = 0 THEN 'Under-allocated'
        ELSE 'Optimal'
    END AS allocation_status,
    e.employee_metadata->>'skills' AS recorded_skills,
    e.employee_metadata->'emergency_contact'->>'name' AS emergency_contact_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN project_summary ps ON e.employee_id = ps.employee_id
LEFT JOIN salary_progression sp ON e.employee_id = sp.employee_id;

INSERT INTO departments (dept_name, cost_center, description, metadata) VALUES
('Executive Office', 'CC-1000', 'Top level executive management', '{"tier": "Tier-1", "level": "Corporate"}'::jsonb),
('Software Engineering', 'CC-2000', 'Core product design and development', '{"tier": "Tier-2", "level": "Operational"}'::jsonb),
('Data & Analytics', 'CC-2100', 'Business intelligence, data science, and analytics infrastructure', '{"tier": "Tier-2", "level": "Operational"}'::jsonb),
('Human Resources', 'CC-3000', 'Talent acquisition, retention, and employee relations', '{"tier": "Tier-3", "level": "Support"}'::jsonb),
('Marketing', 'CC-4000', 'Brand awareness, growth, and digital advertising campaigns', '{"tier": "Tier-3", "level": "Support"}'::jsonb);

INSERT INTO employees (first_name, last_name, email, phone, hire_date, job_title, salary, bonus_percentage, department_id, employee_metadata) VALUES
('Alice', 'Smith', 'alice.smith@corporate.com', '555-0101', '2019-03-15', 'Chief Executive Officer', 245000.00, 15.00, 1, '{"skills": ["Leadership", "Strategy", "Public Relations"], "emergency_contact": {"name": "Bob Smith", "relation": "Spouse"}}'::jsonb),
('Charlie', 'Brown', 'charlie.brown@corporate.com', '555-0102', '2020-06-10', 'VP of Engineering', 185000.00, 12.50, 2, '{"skills": ["System Design", "Agile", "Resource Allocation"], "emergency_contact": {"name": "Lucy Brown", "relation": "Spouse"}}'::jsonb),
('David', 'Miller', 'david.miller@corporate.com', '555-0103', '2021-01-15', 'Principal Data Scientist', 155000.00, 10.00, 3, '{"skills": ["Python", "SQL", "Machine Learning"], "emergency_contact": {"name": "Sarah Miller", "relation": "Sibling"}}'::jsonb),
('Emma', 'Wilson', 'emma.wilson@corporate.com', '555-0104', '2021-11-01', 'HR Director', 110000.00, 5.00, 4, '{"skills": ["Conflict Resolution", "HRIS", "Compensation Analysis"], "emergency_contact": {"name": "John Wilson", "relation": "Parent"}}'::jsonb),
('Fiona', 'Gallagher', 'fiona.gallagher@corporate.com', '555-0105', '2022-04-12', 'Senior Marketing Specialist', 92000.00, 8.00, 5, '{"skills": ["SEO", "Google Analytics", "Content Strategy"], "emergency_contact": {"name": "Liam Gallagher", "relation": "Brother"}}'::jsonb),
('George', 'Clooney', 'george.clooney@corporate.com', '555-0106', '2022-09-01', 'Senior Developer', 135000.00, 10.00, 2, '{"skills": ["PostgreSQL", "Go", "Kubernetes"], "emergency_contact": {"name": "Amal Clooney", "relation": "Spouse"}}'::jsonb),
('Hannah', 'Abbott', 'hannah.abbott@corporate.com', '555-0107', '2023-01-10', 'Data Engineer', 105000.00, 7.50, 3, '{"skills": ["SQL", "dbt", "Airflow", "Snowflake"], "emergency_contact": {"name": "Neville Abbott", "relation": "Spouse"}}'::jsonb);

UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 2 WHERE department_id = 2;
UPDATE departments SET manager_id = 3 WHERE department_id = 3;
UPDATE departments SET manager_id = 4 WHERE department_id = 4;
UPDATE departments SET manager_id = 5 WHERE department_id = 5;

INSERT INTO projects (project_name, budget, spent_amount, start_date, end_date, status, project_details) VALUES
('Data Warehouse Modernization', 350000.00, 120000.00, '2023-02-01', '2024-06-30', 'ACTIVE', '{"vendor": "Snowflake Inc", "infrastructure": "AWS"}'::jsonb),
('Core API Rewrite', 180000.00, 45000.00, '2023-08-15', '2024-04-15', 'ACTIVE', '{"language": "Go", "architecture": "Microservices"}'::jsonb),
('HR Portal Integration', 75000.00, 75000.00, '2022-10-01', '2023-05-30', 'COMPLETED', '{"software": "Workday", "consultant": "Deloitte"}'::jsonb),
('Global Branding Campaign 2024', 500000.00, 0.00, '2024-01-10', '2024-12-31', 'PLANNING', '{"agencies": ["Ogilvy", "WPP"], "channels": ["Digital", "Out-of-Home"]}'::jsonb);

INSERT INTO employee_projects (employee_id, project_id, role_assigned, allocation_percentage) VALUES
(3, 1, 'Project Lead / Lead Architect', 60.00),
(7, 1, 'Data Engineer / Pipeline Developer', 100.00),
(6, 2, 'Senior Backend Engineer', 80.00),
(2, 2, 'Executive Sponsor / Technical Oversight', 20.00),
(4, 3, 'Business Sponsor / Coordinator', 30.00),
(5, 4, 'Marketing Lead / Coordinator', 100.00);

INSERT INTO salary_history (employee_id, previous_salary, new_salary, change_reason, approved_by) VALUES
(1, 220000.00, 245000.00, 'Annual Performance Review & Equity Adjustment', 1),
(2, 170000.00, 185000.00, 'Market Adjustment & Scope Increase', 1),
(3, 140000.00, 155000.00, 'Promotion to Principal Data Scientist', 2),
(6, 125000.00, 135000.00, 'Annual Raise', 2);

INSERT INTO audit_logs (table_name, action_type, record_id, performed_by, old_data, new_data) VALUES
('employees', 'INSERT', 1, 'migration_admin_user', NULL, '{"first_name": "Alice", "last_name": "Smith", "salary": 245000.00}'::jsonb),
('employees', 'INSERT', 2, 'migration_admin_user', NULL, '{"first_name": "Charlie", "last_name": "Brown", "salary": 185000.00}'::jsonb),
('salary_history', 'INSERT', 1, 'migration_admin_user', NULL, '{"employee_id": 1, "previous_salary": 220000.00, "new_salary": 245000.00}'::jsonb);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO PUBLIC;

GRANT ALL PRIVILEGES ON SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

GRANT USAGE ON SCHEMA public TO migration_read_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_read_user;

GRANT USAGE ON SCHEMA public TO analytics_reporter;
GRANT SELECT ON TABLE employee_comprehensive_report TO analytics_reporter;
GRANT SELECT ON TABLE projects TO analytics_reporter;
GRANT SELECT ON TABLE employee_projects TO analytics_reporter;