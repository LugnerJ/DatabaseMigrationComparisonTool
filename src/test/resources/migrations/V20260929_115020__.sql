DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center_code VARCHAR(50) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0.00),
    CONSTRAINT chk_cost_center_code CHECK (length(cost_center_code) >= 4 AND cost_center_code ~ '^[A-Z0-9\-]+$')
);

CREATE TABLE employees (
    employee_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    department_id UUID NOT NULL REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_score INTEGER DEFAULT 3,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_salary CHECK (salary > 0.00),
    CONSTRAINT chk_employee_email CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_performance_score CHECK (performance_score >= 1 AND performance_score <= 5)
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_name VARCHAR(200) NOT NULL UNIQUE,
    code_name VARCHAR(50) NOT NULL UNIQUE,
    estimated_budget NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_budget CHECK (estimated_budget >= 0.00),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_status CHECK (status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED'))
);

CREATE TABLE employee_projects (
    employee_id UUID NOT NULL REFERENCES employees(employee_id),
    project_id UUID NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(100) DEFAULT 'Contributor',
    allocated_hours_per_week NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_allocated_hours CHECK (allocated_hours_per_week > 0.00 AND allocated_hours_per_week <= 168.00)
);

CREATE TABLE salary_history (
    history_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    employee_id UUID NOT NULL REFERENCES employees(employee_id),
    previous_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    approved_by VARCHAR(200),
    reason TEXT,
    CONSTRAINT chk_salary_change CHECK (previous_salary > 0.00 AND new_salary > 0.00)
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id UUID,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    old_values TEXT,
    new_values TEXT,
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_audit_operation CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE'))
);

INSERT INTO departments (department_name, cost_center_code, budget, description) VALUES
('Executive Leadership Team', 'EXEC-HQ-01', 5000000.00, 'Strategic oversight, corporate development, policy formulation, and high-level enterprise operations management.'),
('Engineering & Product Development', 'ENG-RND-02', 12500000.00, 'Core systems research, scalable architectural design, software development, cloud infrastructure execution, and QA.'),
('Global Marketing & Growth', 'MKT-GBL-03', 4200000.00, 'Brand amplification, search engine optimization, global content management, physical campaigns, and user acquisition pipeline optimization.'),
('Customer Success & Support', 'CSS-OPS-04', 3100000.00, 'Post-purchase onboarding enablement, multi-tiered live technical support, continuous satisfaction surveys, and client retention.'),
('Human Capital Management', 'HR-HCM-05', 1800000.00, 'Global talent acquisition, performance reviews management, compensations, employee relations, and professional learning curricula.');

INSERT INTO projects (project_name, code_name, estimated_budget, actual_cost, start_date, end_date, status) VALUES
('Enterprise Cloud Migration Phase 2', 'PROJ-AETHER', 1500000.00, 320000.00, '2024-01-15', '2024-12-31', 'ACTIVE'),
('Automated CI/CD Pipeline Overhaul', 'PROJ-VELOCITY', 450000.00, 120000.00, '2024-03-01', '2024-09-30', 'ACTIVE'),
('Next-Gen AI Semantic Search Engine', 'PROJ-APOLLO', 2800000.00, 0.00, '2024-06-01', NULL, 'PLANNING'),
('Customer Portal Mobile Application', 'PROJ-NEPTUNE', 850000.00, 840000.00, '2023-05-01', '2024-02-28', 'COMPLETED'),
('Zero-Trust Infrastructure Enforcement', 'PROJ-SHIELD', 1100000.00, 95000.00, '2024-02-10', '2024-11-15', 'ACTIVE');

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, performance_score, is_active)
SELECT department_id, 'Alexander', 'Hamilton', 'alexander.hamilton@enterprise-corp.com', '+1-555-019-2834', '2021-04-12', 'Chief Executive Officer', 320000.00, 5, TRUE
FROM departments WHERE cost_center_code = 'EXEC-HQ-01';

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, performance_score, is_active)
SELECT department_id, 'Sarah', 'Connor', 'sarah.connor@enterprise-corp.com', '+1-555-014-9988', '2022-01-15', 'VP of Engineering', 245000.00, 5, TRUE
FROM departments WHERE cost_center_code = 'ENG-RND-02';

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, performance_score, is_active)
SELECT department_id, 'Thomas', 'Anderson', 'thomas.anderson@enterprise-corp.com', '+1-555-012-3456', '2023-06-01', 'Senior Principal Engineer', 195000.00, 4, TRUE
FROM departments WHERE cost_center_code = 'ENG-RND-02';

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, performance_score, is_active)
SELECT department_id, 'Ellen', 'Ripley', 'ellen.ripley@enterprise-corp.com', '+1-555-015-7766', '2020-09-10', 'Director of Customer Success', 165000.00, 5, TRUE
FROM departments WHERE cost_center_code = 'CSS-OPS-04';

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, hire_date, job_title, salary, performance_score, is_active)
SELECT department_id, 'Bruce', 'Wayne', 'bruce.wayne@enterprise-corp.com', '+1-555-011-0007', '2023-11-01', 'Senior Security Engineer', 180000.00, 4, TRUE
FROM departments WHERE cost_center_code = 'ENG-RND-02';

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT e.employee_id, p.project_id, 'Lead Architect', 25.00
FROM employees e, projects p
WHERE e.email = 'thomas.anderson@enterprise-corp.com' AND p.code_name = 'PROJ-AETHER';

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT e.employee_id, p.project_id, 'Automation Advisor', 15.00
FROM employees e, projects p
WHERE e.email = 'thomas.anderson@enterprise-corp.com' AND p.code_name = 'PROJ-VELOCITY';

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT e.employee_id, p.project_id, 'Executive Sponsor', 5.00
FROM employees e, projects p
WHERE e.email = 'alexander.hamilton@enterprise-corp.com' AND p.code_name = 'PROJ-AETHER';

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT e.employee_id, p.project_id, 'Security Advisor', 30.00
FROM employees e, projects p
WHERE e.email = 'bruce.wayne@enterprise-corp.com' AND p.code_name = 'PROJ-SHIELD';

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT e.employee_id, p.project_id, 'Technical Lead', 20.00
FROM employees e, projects p
WHERE e.email = 'sarah.connor@enterprise-corp.com' AND p.code_name = 'PROJ-VELOCITY';

INSERT INTO salary_history (employee_id, previous_salary, new_salary, change_date, approved_by, reason)
SELECT employee_id, 180000.00, 195000.00, CURRENT_TIMESTAMP - INTERVAL '60 days', 'Alexander Hamilton', 'Annual performance adjustment following outstanding results in architectural delivery and platform scaling initiatives.'
FROM employees WHERE email = 'thomas.anderson@enterprise-corp.com';

INSERT INTO salary_history (employee_id, previous_salary, new_salary, change_date, approved_by, reason)
SELECT employee_id, 150000.00, 165000.00, CURRENT_TIMESTAMP - INTERVAL '90 days', 'Sarah Connor', 'Promotion from Senior Manager to Director of Customer Success based on stellar client retention numbers.'
FROM employees WHERE email = 'ellen.ripley@enterprise-corp.com';

INSERT INTO audit_logs (table_name, operation, record_id, performed_by, old_values, new_values)
SELECT 'employees', 'INSERT', employee_id, 'migration_admin', NULL, 'Created employee record for Alexander Hamilton with CEO role and maximum authority level.'
FROM employees WHERE email = 'alexander.hamilton@enterprise-corp.com';

INSERT INTO audit_logs (table_name, operation, record_id, performed_by, old_values, new_values)
SELECT 'employees', 'INSERT', employee_id, 'migration_admin', NULL, 'Created employee record for Sarah Connor with VP Engineering role, responsible for core engineering outputs.'
FROM employees WHERE email = 'sarah.connor@enterprise-corp.com';

ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;

UPDATE employees
SET notes = 'Senior Executive Leader. Highly operational background. Primary decision maker across departments.'
WHERE email = 'alexander.hamilton@enterprise-corp.com';

UPDATE employees
SET notes = 'Primary engineering system architect. Highly experienced in cluster computing systems and database sharding topologies.'
WHERE email = 'thomas.anderson@enterprise-corp.com';

UPDATE departments
SET internal_notes = 'This budget group holds exclusive funding for core enterprise services including critical technical infrastructure.'
WHERE cost_center_code = 'ENG-RND-02';

UPDATE projects
SET actual_cost = actual_cost + 15000.00,
    estimated_budget = estimated_budget * 1.05
WHERE code_name = 'PROJ-AETHER';

GRANT SELECT ON departments TO app_reader;
GRANT SELECT ON employees TO app_reader;
GRANT SELECT ON projects TO app_reader;
GRANT SELECT ON employee_projects TO app_reader;
GRANT SELECT ON salary_history TO app_reader;
GRANT SELECT ON audit_logs TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON salary_history TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_writer;