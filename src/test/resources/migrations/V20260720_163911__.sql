-- Dropping dependent views to prevent dependency resolution blockages
DROP VIEW IF EXISTS v_department_financial_summary;
DROP VIEW IF EXISTS v_employee_project_summary;

-- Dropping tables in proper hierarchical order to handle dependency constraints
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS timesheets;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS audit_logs;

-- Clear previous constraint relations to prevent cyclic locking issues
ALTER TABLE IF EXISTS departments DROP CONSTRAINT IF EXISTS fk_departments_manager;

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- Drop obsolete or pre-existing enterprise database roles
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;

-- Provision brand new IAM roles with system compliant secure authentication
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- Create Table: departments
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0)
);

-- Create Table: employees
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
    salary_grade INTEGER DEFAULT 1,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    notes TEXT,
    meta_data JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_sal_grade CHECK (salary_grade BETWEEN 1 AND 10)
);

-- Self-referencing link added using alter table on base relation
ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id) ON DELETE RESTRICT;

-- Create Table: projects
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    estimated_cost NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_status CHECK (status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

-- Create Table: employee_projects (composite link connection)
CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    role_in_project VARCHAR(100) DEFAULT 'Contributor',
    allocated_hours_pct NUMERIC(5, 2) DEFAULT 100.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocated_hours CHECK (allocated_hours_pct > 0.00 AND allocated_hours_pct <= 100.00)
);

-- Create Table: timesheets
CREATE TABLE timesheets (
    timesheet_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    work_date DATE NOT NULL,
    hours_worked NUMERIC(4, 2) NOT NULL,
    description TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    approved_by INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_hours_worked CHECK (hours_worked > 0.00 AND hours_worked <= 24.00)
);
commit;
-- Create Table: salaries (financial audits mapping)
CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    allowance NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_base_salary CHECK (base_salary > 0)
);

-- Create Table: performance_reviews
CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    reviewer_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    review_date DATE NOT NULL,
    rating INTEGER NOT NULL,
    comments TEXT,
    goals_achieved TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_rating CHECK (rating BETWEEN 1 AND 5)
);

-- Create Table: audit_logs (historical record keeping)
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    old_data JSON,
    new_data JSON,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Complex Reporting View 1: Employee performance and project timeline aggregation status
CREATE VIEW v_employee_project_summary AS
SELECT
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.job_title,
    d.department_name,
    COUNT(DISTINCT ep.project_id) AS total_projects,
    COALESCE(SUM(t.hours_worked), 0.00) AS total_hours_worked,
    ROUND(COALESCE(AVG(t.hours_worked), 0.00), 2) AS average_hours_per_entry,
    MAX(p.project_name) AS latest_active_project,
    CASE
        WHEN COUNT(DISTINCT ep.project_id) = 0 THEN 'Bench'
        WHEN COUNT(DISTINCT ep.project_id) BETWEEN 1 AND 2 THEN 'Standard'
        ELSE 'Highly Allocated'
    END AS allocation_status,
    DENSE_RANK() OVER (PARTITION BY e.department_id ORDER BY COALESCE(SUM(t.hours_worked), 0) DESC) AS dept_hours_rank
FROM
    employees e
LEFT JOIN
    departments d ON e.department_id = d.department_id
LEFT JOIN
    employee_projects ep ON e.employee_id = ep.employee_id
LEFT JOIN
    projects p ON ep.project_id = p.project_id
LEFT JOIN
    timesheets t ON e.employee_id = t.employee_id AND p.project_id = t.project_id
GROUP BY
    e.employee_id, e.first_name, e.last_name, e.job_title, d.department_name, e.department_id;
commit;
-- Complex Reporting View 2: Financial overhead tracking across operational units
CREATE VIEW v_department_financial_summary AS
SELECT
    d.department_id,
    d.department_name,
    d.budget AS allocated_budget,
    COALESCE(SUM(s.base_salary + s.bonus + s.allowance), 0.00) AS total_payroll,
    COALESCE(SUM(p.actual_cost), 0.00) AS external_project_costs,
    d.budget - COALESCE(SUM(s.base_salary + s.bonus + s.allowance), 0.00) - COALESCE(SUM(p.actual_cost), 0.00) AS remaining_budget,
    CASE
        WHEN (COALESCE(SUM(s.base_salary + s.bonus + s.allowance), 0.00) + COALESCE(SUM(p.actual_cost), 0.00)) > d.budget THEN 'OVER_BUDGET'
        WHEN (COALESCE(SUM(s.base_salary + s.bonus + s.allowance), 0.00) + COALESCE(SUM(p.actual_cost), 0.00)) >= d.budget * 0.90 THEN 'WARNING_NEAR_LIMIT'
        ELSE 'SAFE'
    END AS financial_health_status
FROM
    departments d
LEFT JOIN
    employees e ON d.department_id = e.department_id AND e.is_active = TRUE
LEFT JOIN
    salaries s ON e.employee_id = s.employee_id AND s.is_current = TRUE
LEFT JOIN
    projects p ON d.department_id = p.department_id
GROUP BY
    d.department_id, d.department_name, d.budget;

-- Populate Base Seed Data: Departments
INSERT INTO departments (department_name, budget, is_active) VALUES
('Engineering', 2500000.00, TRUE),
('Human Resources', 450000.00, TRUE),
('Sales and Marketing', 1200000.00, TRUE),
('Product Management', 800000.00, TRUE);

-- Populate Base Seed Data: Employees
INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, department_id, salary_grade, notes, meta_data) VALUES
('Alice', 'Smith', 'alice.smith@enterprise.corp', '555-0101', '2020-03-15', 'VP of Engineering', 1, 10, 'Experienced engineering leader', '{"years_exp": 15, "skills": ["Go", "Kubernetes", "PostgreSQL"]}'),
('Bob', 'Johnson', 'bob.johnson@enterprise.corp', '555-0102', '2021-06-20', 'Senior Software Engineer', 1, 7, 'Backend developer', '{"years_exp": 8, "skills": ["Python", "AWS", "Django"]}'),
('Charlie', 'Brown', 'charlie.brown@enterprise.corp', '555-0103', '2022-01-10', 'Junior Developer', 1, 3, 'Eager to learn', '{"years_exp": 1, "skills": ["React", "CSS"]}'),
('Diana', 'Prince', 'diana.prince@enterprise.corp', '555-0104', '2019-11-01', 'Chief Human Resources Officer', 2, 9, 'Certified HR Professional', '{"certs": ["SHRM-SCP"]}'),
('Evan', 'Wright', 'evan.wright@enterprise.corp', '555-0105', '2021-02-15', 'Product Owner', 4, 6, 'Product management specialist', '{"certs": ["CSPO"]}');

-- Connect department manager linkages back
UPDATE departments SET manager_id = 1 WHERE department_name = 'Engineering';
UPDATE departments SET manager_id = 4 WHERE department_name = 'Human Resources';
UPDATE departments SET manager_id = 5 WHERE department_name = 'Product Management';
commit;
-- Populate Base Seed Data: Salaries
INSERT INTO salaries (employee_id, base_salary, bonus, allowance, effective_date, is_current) VALUES
(1, 180000.00, 20000.00, 5000.00, '2023-01-01', TRUE),
(2, 120000.00, 10000.00, 3000.00, '2023-01-01', TRUE),
(3, 65000.00, 2000.00, 1500.00, '2023-01-01', TRUE),
(4, 140000.00, 15000.00, 4000.00, '2023-01-01', TRUE),
(5, 110000.00, 8000.00, 2500.00, '2023-01-01', TRUE);

-- Populate Base Seed Data: Projects
INSERT INTO projects (project_name, description, start_date, end_date, status, estimated_cost, actual_cost, department_id) VALUES
('NextGen Platform', 'Migration of legacy monolithic systems to microservices architecture.', '2023-02-01', '2024-12-31', 'ACTIVE', 1200000.00, 450000.00, 1),
('Talent Portal Upgrade', 'Self-service portal for internal job postings and performance evaluations.', '2023-08-01', '2024-03-31', 'ACTIVE', 150000.00, 50000.00, 2),
('Mobile App Beta', 'Creation of cross-platform customer engagement app.', '2024-01-15', NULL, 'PLANNING', 350000.00, 0.00, 4);

-- Populate Base Seed Data: Employee Project Allocations
INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_pct) VALUES
(1, 1, 'Sponsor', 20.00),
(2, 1, 'Tech Lead', 80.00),
(3, 1, 'Frontend Developer', 100.00),
(4, 2, 'Project Owner', 40.00),
(5, 3, 'Product Lead', 60.00);

-- Populate Base Seed Data: Timesheet logs
INSERT INTO timesheets (employee_id, project_id, work_date, hours_worked, description, is_approved, approved_by) VALUES
(2, 1, '2023-10-01', 8.00, 'Scanned schema for target migration tasks', TRUE, 1),
(2, 1, '2023-10-02', 7.50, 'Refactored user table structures', TRUE, 1),
(3, 1, '2023-10-01', 8.00, 'Created initial CSS boilerplate files', TRUE, 1),
(3, 1, '2023-10-02', 6.00, 'Polished landing page layouts', FALSE, NULL);

-- Populate Base Seed Data: Performance Reviews
INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, comments, goals_achieved) VALUES
(2, 1, '2023-12-15', 5, 'Exceptional support during platform planning stage', 'Delivered database architecture documents ahead of schedule'),
(3, 2, '2023-12-15', 4, 'Very promising front-end skills. Fast learner.', 'Assisted with complete front-end migration for phase 1');

-- Enforce global context security rules (explicit revocations and secure assignments)
REVOKE ALL ON SCHEMA public FROM public;

-- Grand basic operational usages to functional migration user roles
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_readwrite;
GRANT USAGE ON SCHEMA public TO migration_admin;

-- Configure low privilege read profile
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

-- Configure medium privilege interactive application profiles
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

-- Configure higher administration interface role profiles
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;