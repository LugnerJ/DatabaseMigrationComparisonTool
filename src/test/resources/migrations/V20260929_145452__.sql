CREATE OR REPLACE FUNCTION public.safe_drop_user(usr TEXT) RETURNS VOID AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = usr) THEN
        EXECUTE 'REVOKE ALL ON ALL TABLES IN SCHEMA public FROM ' || quote_ident(usr);
        EXECUTE 'REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM ' || quote_ident(usr);
        EXECUTE 'REVOKE ALL ON SCHEMA public FROM ' || quote_ident(usr);
        EXECUTE 'DROP ROLE ' || quote_ident(usr);
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.safe_drop_user('reports_analyst');
SELECT public.safe_drop_user('project_manager');
SELECT public.safe_drop_user('hr_specialist');

DROP FUNCTION IF EXISTS public.safe_drop_user(TEXT);

DROP TABLE IF EXISTS timesheets;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries_history;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

CREATE USER reports_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_specialist WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_department_budget CHECK (budget >= 0)
);

CREATE TABLE employees (
    id BIGSERIAL PRIMARY KEY,
    department_id BIGINT REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    assignee_code VARCHAR(50) UNIQUE,
    text_bio TEXT,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    performance_score INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employee_salary CHECK (salary > 0),
    CONSTRAINT chk_performance_score CHECK (performance_score >= 1 AND performance_score <= 5)
);

CREATE TABLE salaries_history (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    change_date DATE NOT NULL,
    old_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    reason VARCHAR(255),
    approved_by VARCHAR(100),
    CONSTRAINT chk_salaries_diff CHECK (new_salary <> old_salary)
);

CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    code VARCHAR(20) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'planning',
    risk_level VARCHAR(20) DEFAULT 'low',
    description TEXT,
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date),
    CONSTRAINT chk_project_budget CHECK (budget >= 0),
    CONSTRAINT chk_project_status CHECK (status IN ('planning', 'active', 'suspended', 'completed', 'archived'))
);

CREATE TABLE employee_projects (
    employee_id BIGINT NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    role VARCHAR(100) NOT NULL DEFAULT 'contributor',
    hours_allocated NUMERIC(5, 2) NOT NULL DEFAULT 40.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT chk_hours_allocated CHECK (hours_allocated > 0 AND hours_allocated <= 168)
);

CREATE TABLE tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    assigned_to BIGINT REFERENCES employees(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority VARCHAR(20) NOT NULL DEFAULT 'medium',
    due_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'backlog',
    estimated_hours NUMERIC(6, 2) DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_task_priority CHECK (priority IN ('low', 'medium', 'high', 'critical')),
    CONSTRAINT chk_task_status CHECK (status IN ('backlog', 'todo', 'in_progress', 'review', 'done')),
    CONSTRAINT chk_estimated_hours CHECK (estimated_hours >= 0)
);

CREATE TABLE timesheets (
    id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
    task_id BIGINT NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
    hours_worked NUMERIC(4, 2) NOT NULL,
    work_date DATE NOT NULL,
    description TEXT,
    is_approved BOOLEAN NOT NULL DEFAULT FALSE,
    approved_by VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_hours_worked CHECK (hours_worked > 0 AND hours_worked <= 24)
);

INSERT INTO departments (name, code, budget, description)
VALUES 
('Engineering', 'ENG', 1250000.00, 'Responsible for core product development, infrastructure, and architectural design of enterprise systems.'),
('Human Resources', 'HR', 150000.00, 'Manages talent acquisition, onboarding, employee benefits, relations, and professional development programs.'),
('Sales and Marketing', 'SAL', 850000.00, 'Drives revenue growth through targeted marketing campaigns, outbound sales operations, and customer success.'),
('Finance and Legal', 'FIN', 300000.00, 'Handles corporate accounting, financial planning and analysis, risk management, and legal compliance affairs.'),
('Research and Development', 'RND', 500000.00, 'Investigates pioneering technologies, executes feasibility studies, and builds next-generation prototypes.');

WITH dept_info AS (
    SELECT id, code FROM departments
)
INSERT INTO employees (department_id, first_name, last_name, email, phone_number, assignee_code, hire_date, job_title, salary, performance_score)
SELECT 
    d.id,
    emp.first_name,
    emp.last_name,
    LOWER(emp.first_name || '.' || emp.last_name || '@enterprise-corp.com'),
    '+1-555-' || LPAD((FLOOR(RANDOM() * 900) + 100)::text, 3, '0') || '-' || LPAD((FLOOR(RANDOM() * 9000) + 1000)::text, 4, '0'),
    'EMP-' || emp.first_name || '-' || LPAD(FLOOR(RANDOM() * 10000)::text, 4, '0'),
    CURRENT_DATE - (emp.days_ago || ' days')::INTERVAL,
    emp.job_title,
    emp.base_salary * (1 + (RANDOM() * 0.15)),
    FLOOR(RANDOM() * 5) + 1
FROM (
    VALUES 
    ('ENG', 'Alice', 'Smith', 11200, 'Senior Software Engineer', 115000.00),
    ('ENG', 'Bob', 'Johnson', 1800, 'DevOps Architect', 125000.00),
    ('ENG', 'Charlie', 'Williams', 1450, 'Frontend Developer', 95000.00),
    ('HR', 'Diana', 'Brown', 11500, 'HR Director', 105000.00),
    ('HR', 'Ethan', 'Davis', 1300, 'Recruiter', 65000.00),
    ('SAL', 'Fiona', 'Miller', 1600, 'Sales Account Executive', 80000.00),
    ('SAL', 'George', 'Wilson', 1950, 'Marketing Specialist', 72000.00),
    ('FIN', 'Hannah', 'Moore', 11100, 'Chief Financial Officer', 160000.00),
    ('FIN', 'Ian', 'Taylor', 1400, 'Legal Counsel', 110000.00),
    ('RND', 'Julia', 'Anderson', 1200, 'Research Scientist', 130000.00)
) AS emp(dept_code, first_name, last_name, days_ago, job_title, base_salary)
JOIN dept_info d ON d.code = emp.dept_code;

INSERT INTO projects (name, code, budget, start_date, end_date, status, risk_level, description)
VALUES
('Project Apollo', 'APO-101', 450000.00, CURRENT_DATE - INTERVAL '60 days', CURRENT_DATE + INTERVAL '120 days', 'active', 'medium', 'Migration of legacy on-premises architecture to cloud native Kubernetes deployment pipelines.'),
('Project Hermes', 'HER-202', 150000.00, CURRENT_DATE - INTERVAL '30 days', CURRENT_DATE + INTERVAL '90 days', 'active', 'low', 'Development of unified telemetry and centralized dashboard mapping critical internal business metrics.'),
('Project Zeus', 'ZEU-303', 800000.00, CURRENT_DATE + INTERVAL '15 days', CURRENT_DATE + INTERVAL '365 days', 'planning', 'high', 'Designing artificial intelligence integration interfaces targeting automated outbound marketing optimization processes.'),
('Project Cronus', 'CRO-404', 95000.00, CURRENT_DATE - INTERVAL '180 days', CURRENT_DATE - INTERVAL '10 days', 'completed', 'low', 'Comprehensive security audit and penetration testing procedures validating multi-factor authentication protocols.');

INSERT INTO employee_projects (employee_id, project_id, role, hours_allocated)
SELECT 
    e.id, 
    p.id,
    CASE 
        WHEN e.job_title LIKE '%Senior%' OR e.job_title LIKE '%Architect%' OR e.job_title LIKE '%Director%' OR e.job_title LIKE '%Chief%' THEN 'Lead Architect'
        WHEN e.job_title LIKE '%Scientist%' THEN 'Principal Investigator'
        ELSE 'Contributor'
    END,
    CASE 
        WHEN p.code = 'APO-101' THEN 30.00
        WHEN p.code = 'HER-202' THEN 15.00
        ELSE 20.00
    END
FROM employees e
CROSS JOIN projects p
WHERE 
    (e.job_title LIKE '%Software%' AND p.code IN ('APO-101', 'HER-202'))
    OR (e.job_title LIKE '%DevOps%' AND p.code IN ('APO-101'))
    OR (e.job_title LIKE '%Frontend%' AND p.code IN ('HER-202'))
    OR (e.job_title LIKE '%Scientist%' AND p.code = 'ZEU-303')
    OR (e.job_title LIKE '%CFO%' AND p.code = 'ZEU-303');

WITH assignment_pool AS (
    SELECT ep.employee_id, ep.project_id, e.job_title
    FROM employee_projects ep
    JOIN employees e ON ep.employee_id = e.id
)
INSERT INTO tasks (project_id, assigned_to, title, description, priority, due_date, status, estimated_hours)
SELECT 
    ap.project_id,
    ap.employee_id,
    'Implement features for ' || p.name || ' - Phase ' || step.step_num,
    'Detailed execution of architecture blueprints matching requirements specified in technical charter documentation of ' || p.name || '.',
    CASE 
        WHEN step.step_num = 1 THEN 'high'
        WHEN step.step_num = 2 THEN 'medium'
        ELSE 'low'
    END,
    CURRENT_DATE + (step.step_num * 15) * INTERVAL '1 day',
    CASE 
        WHEN p.status = 'completed' THEN 'done'
        WHEN p.status = 'planning' THEN 'backlog'
        ELSE 'in_progress'
    END,
    (step.step_num * 12.5) + (RANDOM() * 10)
FROM assignment_pool ap
JOIN projects p ON ap.project_id = p.id
CROSS JOIN (VALUES (1), (2), (3)) AS step(step_num);

INSERT INTO timesheets (employee_id, task_id, hours_worked, work_date, description, is_approved, approved_by)
SELECT 
    t.assigned_to,
    t.id,
    (t.estimated_hours / 3.0) + (RANDOM() * 2.0),
    CURRENT_DATE - (day.num * INTERVAL '1 day'),
    'Completed standard engineering and collaborative sprint tasks matching backlog card identifier: ' || t.title,
    CASE WHEN t.status = 'done' THEN TRUE ELSE RANDOM() > 0.3 END,
    CASE WHEN t.status = 'done' THEN 'System Autologger' ELSE 'Project Manager Admin' END
FROM tasks t
CROSS JOIN (VALUES (1), (2), (3), (4), (5)) AS day(num)
WHERE t.assigned_to IS NOT NULL AND t.status IN ('done', 'in_progress');

INSERT INTO salaries_history (employee_id, change_date, old_salary, new_salary, reason, approved_by)
SELECT 
    id,
    hire_date + INTERVAL '180 days',
    salary * 0.90,
    salary,
    'Standard annual adjustment based on performance milestones evaluations.',
    'HR Compensation Committee Board'
FROM employees
WHERE hire_date < CURRENT_DATE - INTERVAL '200 days';

ALTER TABLE employees ADD COLUMN last_modified_by VARCHAR(100) DEFAULT 'system_migration';
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100) DEFAULT 'Enterprise';
ALTER TABLE tasks ADD COLUMN flag_overdue BOOLEAN DEFAULT FALSE;

UPDATE tasks
SET flag_overdue = TRUE
WHERE due_date < CURRENT_DATE AND status NOT IN ('done') AND id IN (
    SELECT id FROM tasks WHERE priority IN ('high', 'critical')
);

WITH department_salaries AS (
    SELECT department_id, COALESCE(SUM(salary), 0) AS total_salaries
    FROM employees
    GROUP BY department_id
)
UPDATE departments d
SET budget = d.budget + (ds.total_salaries * 0.25)
FROM department_salaries ds
WHERE d.id = ds.department_id;

WITH project_allocations AS (
    SELECT ep.project_id, SUM(e.salary * (ep.hours_allocated / 40.0)) AS labor_cost
    FROM employee_projects ep
    JOIN employees e ON ep.employee_id = e.id
    GROUP BY ep.project_id
)
UPDATE projects p
SET budget = p.budget + (pa.labor_cost * 1.5)
FROM project_allocations pa
WHERE p.id = pa.project_id AND p.status = 'active';

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO reports_analyst;
GRANT SELECT ON timesheets TO reports_analyst;
GRANT SELECT ON tasks TO reports_analyst;
GRANT SELECT ON projects TO reports_analyst;
GRANT SELECT ON departments TO reports_analyst;
GRANT SELECT (id, department_id, hire_date, job_title, performance_score, is_active, created_at, last_modified_by) ON employees TO reports_analyst;

GRANT USAGE ON SCHEMA public TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON timesheets TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT, UPDATE (performance_score) ON employees TO project_manager;

GRANT USAGE ON SCHEMA public TO hr_specialist;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_specialist;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_specialist;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries_history TO hr_specialist;
GRANT SELECT ON timesheets TO hr_specialist;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_specialist;