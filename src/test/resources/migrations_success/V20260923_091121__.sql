DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS app_developer;

DROP TABLE IF EXISTS employee_skills;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS skills;

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center_code VARCHAR(50) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0.00),
    CONSTRAINT chk_cost_center_format CHECK (cost_center_code ~ '^[A-Z]{2,4}-[0-9]{3,6}$')
);

CREATE TABLE skills (
    skill_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    skill_name VARCHAR(100) NOT NULL UNIQUE,
    skill_category VARCHAR(100) NOT NULL,
    description TEXT,
    is_technical BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2) NOT NULL,
    actual_spend NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_budget CHECK (estimated_budget >= 0.00),
    CONSTRAINT chk_project_spend CHECK (actual_spend >= 0.00),
    CONSTRAINT chk_project_status CHECK (status IN ('PLANNING', 'ACTIVE', 'SUSPENDED', 'COMPLETED', 'ABANDONED'))
);

CREATE TABLE employees (
    employee_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    termination_date DATE,
    job_title VARCHAR(100) NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'FULL_TIME',
    department_id UUID REFERENCES departments(department_id),
    manager_id UUID REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_email CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
    CONSTRAINT chk_employee_dates CHECK (termination_date IS NULL OR termination_date >= hire_date),
    CONSTRAINT chk_employment_status CHECK (employment_status IN ('FULL_TIME', 'PART_TIME', 'CONTRACTOR', 'INTERN', 'TEMPORARY'))
);

CREATE TABLE employee_skills (
    employee_id UUID NOT NULL REFERENCES employees(employee_id),
    skill_id UUID NOT NULL REFERENCES skills(skill_id),
    proficiency_level VARCHAR(50) NOT NULL,
    years_of_experience NUMERIC(4, 1) DEFAULT 0.0,
    last_used_date DATE,
    PRIMARY KEY (employee_id, skill_id),
    CONSTRAINT chk_proficiency CHECK (proficiency_level IN ('BEGINNER', 'INTERMEDIATE', 'ADVANCED', 'EXPERT')),
    CONSTRAINT chk_years_exp CHECK (years_of_experience >= 0.0)
);

CREATE TABLE employee_projects (
    employee_id UUID NOT NULL REFERENCES employees(employee_id),
    project_id UUID NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(100) NOT NULL,
    allocated_hours_per_week NUMERIC(5, 2) NOT NULL DEFAULT 40.00,
    assigned_date DATE NOT NULL,
    released_date DATE,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocated_hours CHECK (allocated_hours_per_week > 0.00 AND allocated_hours_per_week <= 168.00),
    CONSTRAINT chk_assignment_dates CHECK (released_date IS NULL OR released_date >= assigned_date)
);

CREATE TABLE salaries (
    salary_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    employee_id UUID NOT NULL REFERENCES employees(employee_id),
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    allowance NUMERIC(12, 2) DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_base_salary CHECK (base_salary > 0.00),
    CONSTRAINT chk_bonus CHECK (bonus >= 0.00),
    CONSTRAINT chk_allowance CHECK (allowance >= 0.00)
);

CREATE TABLE performance_reviews (
    review_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    employee_id UUID NOT NULL REFERENCES employees(employee_id),
    reviewer_id UUID NOT NULL REFERENCES employees(employee_id),
    review_date DATE NOT NULL,
    rating INTEGER NOT NULL,
    feedback TEXT,
    goals_met_percentage NUMERIC(5, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_review_rating CHECK (rating >= 1 AND rating <= 5),
    CONSTRAINT chk_goals_met CHECK (goals_met_percentage >= 0.00 AND goals_met_percentage <= 100.00),
    CONSTRAINT chk_reviewer_self CHECK (employee_id <> reviewer_id)
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by_user VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values_summary TEXT,
    new_values_summary TEXT,
    CONSTRAINT chk_operation_type CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';

INSERT INTO departments (department_name, cost_center_code, budget) VALUES
('Engineering', 'ENG-101', 1500000.00),
('Human Resources', 'HR-202', 300000.00),
('Sales and Marketing', 'MKT-303', 850000.00);

INSERT INTO skills (skill_name, skill_category, description, is_technical) VALUES
('PostgreSQL Database Design', 'Database', 'Relational database schema design and tuning', TRUE),
('Python Application Development', 'Programming', 'Backend system engineering with Python', TRUE),
('Strategic Negotiation', 'Business', 'B2B high-stakes sales and negotiation skills', FALSE);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, employment_status, department_id)
SELECT 'John', 'Doe', 'john.doe@enterprise.com', '+1-555-0199', '2020-01-15', 'Director of Engineering', 'FULL_TIME', department_id
FROM departments WHERE cost_center_code = 'ENG-101';

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, employment_status, department_id, manager_id)
SELECT 'Jane', 'Smith', 'jane.smith@enterprise.com', '+1-555-0234', '2021-03-22', 'Principal Engineer', 'FULL_TIME', d.department_id, e.employee_id
FROM departments d
CROSS JOIN employees e
WHERE d.cost_center_code = 'ENG-101' AND e.email = 'john.doe@enterprise.com';

INSERT INTO projects (project_name, project_code, description, start_date, estimated_budget, status) VALUES
('Cloud Migration 2024', 'PROJ-MIG-99', 'Migrating critical workloads to primary private cloud clusters', '2024-01-01', 450000.00, 'ACTIVE');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week, assigned_date)
SELECT e.employee_id, p.project_id, 'Lead Database Architect', 20.00, '2024-01-01'
FROM employees e, projects p
WHERE e.email = 'jane.smith@enterprise.com' AND p.project_code = 'PROJ-MIG-99';

INSERT INTO employee_skills (employee_id, skill_id, proficiency_level, years_of_experience, last_used_date)
SELECT e.employee_id, s.skill_id, 'EXPERT', 8.5, '2024-04-15'
FROM employees e, skills s
WHERE e.email = 'jane.smith@enterprise.com' AND s.skill_name = 'PostgreSQL Database Design';

INSERT INTO salaries (employee_id, base_salary, bonus, allowance, currency, effective_date, is_current)
SELECT employee_id, 145000.00, 15000.00, 5000.00, 'USD', '2023-01-01', TRUE
FROM employees
WHERE email = 'jane.smith@enterprise.com';

INSERT INTO performance_reviews (employee_id, reviewer_id, review_date, rating, feedback, goals_met_percentage)
SELECT e.employee_id, m.employee_id, '2023-12-15', 5, 'Outstanding architecture deliverables and exceptional system reliability achievements.', 98.50
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
WHERE e.email = 'jane.smith@enterprise.com';

INSERT INTO audit_logs (table_name, operation_type, old_values_summary, new_values_summary)
VALUES ('employees', 'INSERT', NULL, 'Created employee record for jane.smith@enterprise.com with manager references linked.');

REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE skills FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE employee_skills FROM PUBLIC;
REVOKE ALL ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL ON TABLE salaries FROM PUBLIC;
REVOKE ALL ON TABLE performance_reviews FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE skills TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE employee_skills TO reporting_user;
GRANT SELECT ON TABLE employee_projects TO reporting_user;
GRANT SELECT ON TABLE salaries TO reporting_user;
GRANT SELECT ON TABLE performance_reviews TO reporting_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE skills TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_skills TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE performance_reviews TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_developer;