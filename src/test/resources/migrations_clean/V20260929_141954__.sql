DROP VIEW IF EXISTS v_employee_detailed_performance;
DROP VIEW IF EXISTS v_department_financial_summary;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    legal_name VARCHAR(255) UNIQUE NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    registration_date DATE NOT NULL,
    country_code VARCHAR(3) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_country_code CHECK (length(country_code) = 3)
);

CREATE TABLE departments (
    dept_id UUID PRIMARY KEY,
    org_id UUID NOT NULL REFERENCES organizations(org_id),
    name VARCHAR(150) NOT NULL,
    code VARCHAR(20) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT uq_dept_code_org UNIQUE (org_id, code),
    CONSTRAINT chk_positive_budget CHECK (budget >= 0.00)
);

CREATE TABLE employees (
    emp_id UUID PRIMARY KEY,
    dept_id UUID NOT NULL REFERENCES departments(dept_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    termination_date DATE,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' NOT NULL,
    base_salary NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_dates CHECK (termination_date IS NULL OR termination_date >= hire_date),
    CONSTRAINT chk_positive_salary CHECK (base_salary > 0.00),
    CONSTRAINT chk_status CHECK (employment_status IN ('ACTIVE', 'TERMINATED', 'SUSPENDED', 'LEAVE_OF_ABSENCE'))
);

CREATE TABLE projects (
    proj_id UUID PRIMARY KEY,
    dept_id UUID NOT NULL REFERENCES departments(dept_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    actual_end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'PLANNING' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_project_dates CHECK (
        (estimated_end_date IS NULL OR estimated_end_date >= start_date) AND
        (actual_end_date IS NULL OR actual_end_date >= start_date)
    ),
    CONSTRAINT chk_project_budget CHECK (budget >= 0.00),
    CONSTRAINT chk_project_status CHECK (status IN ('PLANNING', 'IN_PROGRESS', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE employee_projects (
    emp_id UUID NOT NULL REFERENCES employees(emp_id),
    proj_id UUID NOT NULL REFERENCES projects(proj_id),
    role_in_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    assigned_at DATE NOT NULL,
    released_at DATE,
    PRIMARY KEY (emp_id, proj_id),
    CONSTRAINT chk_allocation CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00),
    CONSTRAINT chk_assignment_dates CHECK (released_at IS NULL OR released_at >= assigned_at)
);

CREATE TABLE salaries (
    salary_id UUID PRIMARY KEY,
    emp_id UUID NOT NULL REFERENCES employees(emp_id),
    amount NUMERIC(12, 2) NOT NULL,
    effective_date DATE NOT NULL,
    end_date DATE,
    change_reason VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_salary_amount CHECK (amount > 0.00),
    CONSTRAINT chk_salary_dates CHECK (end_date IS NULL OR end_date >= effective_date)
);

CREATE TABLE performance_reviews (
    review_id UUID PRIMARY KEY,
    emp_id UUID NOT NULL REFERENCES employees(emp_id),
    reviewer_id UUID NOT NULL REFERENCES employees(emp_id),
    review_date DATE NOT NULL,
    rating INTEGER NOT NULL,
    feedback_summary TEXT NOT NULL,
    goals_json JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT chk_rating CHECK (rating >= 1 AND rating <= 5),
    CONSTRAINT chk_reviewer CHECK (emp_id <> reviewer_id)
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    row_id UUID NOT NULL,
    changed_by VARCHAR(100) NOT NULL,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    old_values JSON,
    new_values JSON,
    CONSTRAINT chk_action_type CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

CREATE INDEX idx_org_country ON organizations (country_code);
CREATE INDEX idx_dept_org ON departments (org_id);
CREATE INDEX idx_emp_dept ON employees (dept_id);
CREATE INDEX idx_emp_email ON employees (email);
CREATE INDEX idx_proj_dept ON projects (dept_id);
CREATE INDEX idx_emp_proj_emp ON employee_projects (emp_id);
CREATE INDEX idx_salaries_emp ON salaries (emp_id);
CREATE INDEX idx_perf_reviews_emp ON performance_reviews (emp_id);
CREATE INDEX idx_audit_logs_table_row ON audit_logs (table_name, row_id);

CREATE VIEW v_employee_detailed_performance AS
WITH project_counts AS (
    SELECT 
        ep.emp_id,
        COUNT(ep.proj_id) AS total_projects,
        SUM(ep.allocation_percentage) AS total_allocation,
        COALESCE(SUM(CASE WHEN p.status = 'IN_PROGRESS' THEN 1 ELSE 0 END), 0) AS active_projects_count
    FROM employee_projects ep
    JOIN projects p ON ep.proj_id = p.proj_id
    GROUP BY ep.emp_id
),
review_averages AS (
    SELECT 
        emp_id,
        AVG(rating) AS average_rating,
        COUNT(review_id) AS review_count,
        MAX(review_date) AS last_review_date
    FROM performance_reviews
    GROUP BY emp_id
)
SELECT 
    e.emp_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    d.name AS department_name,
    o.name AS organization_name,
    e.base_salary,
    e.currency,
    COALESCE(pc.total_projects, 0) AS total_assigned_projects,
    COALESCE(pc.total_allocation, 0.00) AS total_project_allocation_percentage,
    COALESCE(pc.active_projects_count, 0) AS active_projects_count,
    COALESCE(ra.average_rating, 0.00) AS average_performance_rating,
    ra.review_count,
    ra.last_review_date,
    CASE 
        WHEN ra.average_rating >= 4.5 THEN 'OUTSTANDING'
        WHEN ra.average_rating >= 3.5 THEN 'EXCEEDS_EXPECTATIONS'
        WHEN ra.average_rating >= 2.5 THEN 'MEETS_EXPECTATIONS'
        WHEN ra.average_rating IS NULL THEN 'NO_REVIEWS'
        ELSE 'NEEDS_IMPROVEMENT'
    END AS performance_tier,
    (e.base_salary * (1 + (COALESCE(ra.average_rating, 3.0) / 100.0))) AS recommended_new_salary,
    (e.base_salary * (
        CASE 
            WHEN e.employment_status = 'ACTIVE' THEN 1.00
            WHEN e.employment_status = 'LEAVE_OF_ABSENCE' THEN 0.50
            ELSE 0.00
        END
    ) - (
        CASE 
            WHEN e.base_salary > 100000.00 THEN e.base_salary * 0.30
            WHEN e.base_salary > 50000.00 THEN e.base_salary * 0.20
            ELSE e.base_salary * 0.10
        END
    )) AS estimated_net_payout
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN organizations o ON d.org_id = o.org_id
LEFT JOIN project_counts pc ON e.emp_id = pc.emp_id
LEFT JOIN review_averages ra ON e.emp_id = ra.emp_id;

CREATE VIEW v_department_financial_summary AS
SELECT 
    d.dept_id,
    d.name AS department_name,
    o.name AS organization_name,
    d.budget AS allocated_budget,
    COALESCE(SUM(e.base_salary), 0) AS total_employee_salaries,
    COALESCE(SUM(p.budget), 0) AS total_project_budgets,
    (d.budget - COALESCE(SUM(e.base_salary), 0) - COALESCE(SUM(p.budget), 0)) AS remaining_funds,
    CASE 
        WHEN (d.budget - COALESCE(SUM(e.base_salary), 0) - COALESCE(SUM(p.budget), 0)) < 0 THEN 'OVER_BUDGET'
        WHEN (d.budget - COALESCE(SUM(e.base_salary), 0) - COALESCE(SUM(p.budget), 0)) < (d.budget * 0.1) THEN 'WARNING_LOW_FUNDS'
        ELSE 'HEALTHY'
    END AS financial_health_status
FROM departments d
JOIN organizations o ON d.org_id = o.org_id
LEFT JOIN employees e ON d.dept_id = e.dept_id AND e.employment_status = 'ACTIVE'
LEFT JOIN projects p ON d.dept_id = p.dept_id AND p.status IN ('PLANNING', 'IN_PROGRESS')
GROUP BY d.dept_id, d.name, o.name, d.budget;

GRANT SELECT ON TABLE organizations TO app_reader;
GRANT SELECT ON TABLE departments TO app_reader;
GRANT SELECT ON TABLE employees TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE employee_projects TO app_reader;
GRANT SELECT ON TABLE salaries TO app_reader;
GRANT SELECT ON TABLE performance_reviews TO app_reader;
GRANT SELECT ON TABLE audit_logs TO app_reader;
GRANT SELECT ON TABLE v_employee_detailed_performance TO app_reader;
GRANT SELECT ON TABLE v_department_financial_summary TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE performance_reviews TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_writer;
GRANT SELECT ON TABLE v_employee_detailed_performance TO app_writer;
GRANT SELECT ON TABLE v_department_financial_summary TO app_writer;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE salaries TO app_admin;
GRANT ALL PRIVILEGES ON TABLE performance_reviews TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;
GRANT ALL PRIVILEGES ON TABLE v_employee_detailed_performance TO app_admin;
GRANT ALL PRIVILEGES ON TABLE v_department_financial_summary TO app_admin;