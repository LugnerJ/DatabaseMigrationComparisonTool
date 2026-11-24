DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS financial_transactions;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS report_analyst;
CREATE USER report_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS application_manager;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0.00)
);

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_staff BOOLEAN NOT NULL DEFAULT FALSE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_username_length CHECK (LENGTH(username) >= 4)
);

CREATE TABLE employees (
    employee_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE,
    department_id UUID NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    performance_score INTEGER,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES app_users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE,
    CONSTRAINT chk_salary CHECK (salary > 0.00),
    CONSTRAINT chk_performance CHECK (performance_score >= 1 AND performance_score <= 5),
    CONSTRAINT chk_dates CHECK (termination_date IS NULL OR termination_date >= hire_date)
);

CREATE TABLE projects (
    project_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_name VARCHAR(200) NOT NULL UNIQUE,
    description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    estimated_budget NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_project_budget CHECK (estimated_budget >= 0.00),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE project_assignments (
    assignment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    employee_id UUID NOT NULL,
    project_id UUID NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    released_at TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    CONSTRAINT chk_allocation CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00),
    CONSTRAINT chk_assignment_dates CHECK (released_at IS NULL OR released_at >= assigned_at),
    UNIQUE (employee_id, project_id)
);

CREATE TABLE financial_transactions (
    transaction_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    project_id UUID NOT NULL,
    amount NUMERIC(15, 2) NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    description TEXT,
    transaction_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by UUID NOT NULL,
    metadata JSONB,
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    FOREIGN KEY (recorded_by) REFERENCES employees(employee_id) ON DELETE CASCADE,
    CONSTRAINT chk_amount CHECK (amount <> 0.00)
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_row_data JSONB,
    new_row_data JSONB,
    performed_by VARCHAR(100) NOT NULL,
    timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (department_name, department_code, budget) VALUES
('Research and Development', 'RND', 750000.00),
('Human Resources', 'HR', 150000.00),
('Finance and Accounting', 'FIN', 300000.00),
('Marketing and Sales', 'MKT', 450000.00),
('Customer Success', 'CS', 200000.00);

INSERT INTO app_users (username, email, password_hash, is_staff) VALUES
('alice_smith', 'alice.smith@company.com', '$2b$12$eImiTXuWVxfM37uY4bAvXunpE9Q9x8.vF6Ush/oD7C5Xb3aR.02C.', true),
('bob_jones', 'bob.jones@company.com', '$2b$12$eImiTXuWVxfM37uY4bAvXunpE9Q9x8.vF6Ush/oD7C5Xb3aR.02C.', false),
('charlie_brown', 'charlie.brown@company.com', '$2b$12$eImiTXuWVxfM37uY4bAvXunpE9Q9x8.vF6Ush/oD7C5Xb3aR.02C.', false),
('diana_prince', 'diana.prince@company.com', '$2b$12$eImiTXuWVxfM37uY4bAvXunpE9Q9x8.vF6Ush/oD7C5Xb3aR.02C.', true),
('evan_wright', 'evan.wright@company.com', '$2b$12$eImiTXuWVxfM37uY4bAvXunpE9Q9x8.vF6Ush/oD7C5Xb3aR.02C.', false);

INSERT INTO employees (user_id, department_id, first_name, last_name, job_title, salary, performance_score)
SELECT 
    u.user_id, 
    d.department_id, 
    INITCAP(SPLIT_PART(u.username, '_', 1)) AS first_name, 
    INITCAP(SPLIT_PART(u.username, '_', 2)) AS last_name,
    CASE 
        WHEN u.username = 'alice_smith' THEN 'Director of R&D'
        WHEN u.username = 'bob_jones' THEN 'HR Specialist'
        WHEN u.username = 'charlie_brown' THEN 'Senior Accountant'
        WHEN u.username = 'diana_prince' THEN 'VP of Marketing'
        WHEN u.username = 'evan_wright' THEN 'Customer Support Agent'
    END AS job_title,
    CASE 
        WHEN u.username = 'alice_smith' THEN 135000.00
        WHEN u.username = 'bob_jones' THEN 68000.00
        WHEN u.username = 'charlie_brown' THEN 89000.00
        WHEN u.username = 'diana_prince' THEN 145000.00
        WHEN u.username = 'evan_wright' THEN 58000.00
    END AS salary,
    CASE 
        WHEN u.username = 'alice_smith' THEN 5
        WHEN u.username = 'bob_jones' THEN 4
        WHEN u.username = 'charlie_brown' THEN 4
        WHEN u.username = 'diana_prince' THEN 5
        WHEN u.username = 'evan_wright' THEN 3
    END AS performance_score
FROM app_users u
JOIN departments d ON 
    (u.username = 'alice_smith' AND d.department_code = 'RND') OR
    (u.username = 'bob_jones' AND d.department_code = 'HR') OR
    (u.username = 'charlie_brown' AND d.department_code = 'FIN') OR
    (u.username = 'diana_prince' AND d.department_code = 'MKT') OR
    (u.username = 'evan_wright' AND d.department_code = 'CS');

INSERT INTO projects (project_name, description, estimated_budget, status) VALUES
('Project Alpha', 'Development of the core next-gen product architecture and framework.', 350000.00, 'IN_PROGRESS'),
('Project Beta', 'Employee engagement and mental health initiative program.', 25000.00, 'PLANNING'),
('Project Gamma', 'Comprehensive financial auditing and restructuring.', 75000.00, 'IN_PROGRESS'),
('Project Delta', 'Global marketing campaign targeting European and Asian markets.', 180000.00, 'PLANNING');

INSERT INTO project_assignments (employee_id, project_id, role_in_project, allocation_percentage)
SELECT 
    e.employee_id, 
    p.project_id,
    CASE 
        WHEN e.job_title LIKE '%Director%' THEN 'Project Sponsor'
        WHEN e.job_title LIKE '%VP%' THEN 'Executive Advisor'
        WHEN e.job_title LIKE '%Senior%' THEN 'Technical Lead'
        ELSE 'Core Contributor'
    END AS role_in_project,
    CASE 
        WHEN e.job_title LIKE '%Director%' THEN 30.00
        WHEN e.job_title LIKE '%VP%' THEN 20.00
        ELSE 80.00
    END AS allocation_percentage
FROM employees e
CROSS JOIN projects p
WHERE 
    (LOWER(e.first_name) = 'alice' AND p.project_name = 'Project Alpha') OR
    (LOWER(e.first_name) = 'bob' AND p.project_name = 'Project Beta') OR
    (LOWER(e.first_name) = 'charlie' AND p.project_name = 'Project Gamma') OR
    (LOWER(e.first_name) = 'diana' AND p.project_name = 'Project Delta');

INSERT INTO financial_transactions (project_id, amount, transaction_type, description, recorded_by, metadata)
SELECT 
    p.project_id,
    -(p.estimated_budget * 0.12) AS amount,
    'EXPENSE' AS transaction_type,
    'System software-defined resource procurement, software licensing, and environment provisioning' AS description,
    e.employee_id,
    ('{"category": "infrastructure", "vendor": "AWS", "tax_rate": 0.19, "project_code": "' || p.project_name || '"}')::jsonb AS metadata
FROM projects p
JOIN project_assignments pa ON p.project_id = pa.project_id
JOIN employees e ON pa.employee_id = e.employee_id
WHERE p.status = 'IN_PROGRESS';

UPDATE projects p
SET actual_cost = COALESCE((
    SELECT ABS(SUM(ft.amount))
    FROM financial_transactions ft
    WHERE ft.project_id = p.project_id AND ft.transaction_type = 'EXPENSE'
), 0.00) + COALESCE((
    SELECT SUM((e.salary / 1920.0) * pa.allocation_percentage * 1.35 * 40.0)
    FROM project_assignments pa
    JOIN employees e ON pa.employee_id = e.employee_id
    WHERE pa.project_id = p.project_id
), 0.00)
WHERE p.status = 'IN_PROGRESS';

INSERT INTO audit_logs (table_name, action_type, old_row_data, new_row_data, performed_by)
SELECT 
    'projects' AS table_name,
    'UPDATE' AS action_type,
    ('{"project_id": "' || p.project_id::text || '", "status": "PLANNING"}')::jsonb AS old_row_data,
    ('{"project_id": "' || p.project_id::text || '", "estimated_budget": ' || p.estimated_budget::text || ', "actual_cost": ' || p.actual_cost::text || '}')::jsonb AS new_row_data,
    'migration_agent_system' AS performed_by
FROM projects p;

GRANT USAGE ON SCHEMA public TO report_analyst;
GRANT SELECT ON public.departments TO report_analyst;
GRANT SELECT ON public.employees TO report_analyst;
GRANT SELECT ON public.projects TO report_analyst;
GRANT SELECT ON public.project_assignments TO report_analyst;
GRANT SELECT ON public.financial_transactions TO report_analyst;

GRANT USAGE ON SCHEMA public TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.project_assignments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.financial_transactions TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.audit_logs TO application_manager;