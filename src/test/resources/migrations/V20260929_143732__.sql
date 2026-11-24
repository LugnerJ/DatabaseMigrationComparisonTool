DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP USER IF EXISTS migration_reader;
DROP USER IF EXISTS migration_writer;

CREATE USER migration_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    cost_center VARCHAR(50) NOT NULL,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    job_title VARCHAR(100) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE CASCADE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    status VARCHAR(30) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    milestone_name VARCHAR(150) NOT NULL,
    target_date DATE NOT NULL,
    achieved_date DATE,
    estimated_cost NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_milestone_project
        FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
        ON DELETE CASCADE
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    allocated_hours_per_week NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_assignment_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_assignment_project
        FOREIGN KEY (project_id)
        REFERENCES projects(project_id)
        ON DELETE CASCADE
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    base_salary NUMERIC(12, 2) NOT NULL,
    bonus NUMERIC(12, 2) DEFAULT 0.00,
    allowance NUMERIC(12, 2) DEFAULT 0.00,
    effective_date DATE NOT NULL,
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_salary_employee
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
        ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    old_state JSONB,
    new_state JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments ADD COLUMN description TEXT DEFAULT 'Corporate internal business department';

INSERT INTO departments (department_name, cost_center, budget, is_active)
VALUES
(UPPER(CONCAT('Engineering_', 'Global')), 'ENG-100', 500000.00 + (15000.50 * 3), TRUE),
(UPPER(CONCAT('Human_', 'Resources')), 'HR-200', 120000.00 - (5000.00 / 2), TRUE),
(UPPER(CONCAT('Sales_', 'Enterprise')), 'SAL-300', 850000.00 + (25000.00 * 2.5), TRUE),
(UPPER(CONCAT('Marketing_', 'Digital')), 'MKT-400', 300000.00, FALSE),
(UPPER(CONCAT('Finance_', 'Corporate')), 'FIN-500', 450000.00 + 12500.00, TRUE);

INSERT INTO employees (department_id, first_name, last_name, email, phone_number, job_title, status, metadata)
SELECT
    d.department_id,
    v.first_name,
    v.last_name,
    LOWER(CONCAT(v.first_name, '.', v.last_name, '@', REPLACE(LOWER(d.department_name), '_', ''), '.com')),
    CONCAT('+1-', (100 + d.department_id * 7), '-555-', (1000 + v.seq)),
    v.job_title,
    v.status,
    CAST(CONCAT('{"skills": ', v.skills_json, ', "languages": ["English", "Spanish"]}') AS JSONB)
FROM departments d
JOIN (
    VALUES
    (1, 'John', 'Doe', 'Senior Engineer', 'ACTIVE', '["PostgreSQL", "Go", "Docker"]'),
    (2, 'Jane', 'Smith', 'Staff Software Engineer', 'ACTIVE', '["Java", "Kubernetes", "AWS"]'),
    (3, 'Alice', 'Johnson', 'HR Manager', 'ACTIVE', '["Recruiting", "Conflict Resolution"]'),
    (4, 'Bob', 'Brown', 'Account Executive', 'ACTIVE', '["Salesforce", "Negotiation"]'),
    (5, 'Charlie', 'Davis', 'Chief Financial Officer', 'ACTIVE', '["Financial Modeling", "Excel"]')
) AS v(seq, first_name, last_name, job_title, status, skills_json)
ON (
    (d.department_name = 'ENGINEERING_GLOBAL' AND v.seq IN (1, 2)) OR
    (d.department_name = 'HUMAN_RESOURCES' AND v.seq = 3) OR
    (d.department_name = 'SALES_ENTERPRISE' AND v.seq = 4) OR
    (d.department_name = 'FINANCE_CORPORATE' AND v.seq = 5)
);

INSERT INTO projects (project_name, description, start_date, end_date, budget, status)
VALUES
('Project Apollo', 'Migration of core monolithic applications into distributed, scalable microservices running on orchestrators.', CURRENT_DATE - INTERVAL '30 days', CURRENT_DATE + INTERVAL '180 days', 250000.00, 'IN_PROGRESS'),
('Project Hermes', 'Implementation of modern CRM and global sales automation platform for field and enterprise agents.', CURRENT_DATE - INTERVAL '15 days', CURRENT_DATE + INTERVAL '120 days', 180000.00, 'IN_PROGRESS'),
('Project Athena', 'Establishment of zero-trust corporate security frameworks and identity management access control systems.', CURRENT_DATE + INTERVAL '10 days', CURRENT_DATE + INTERVAL '300 days', 350000.00, 'PLANNING');

INSERT INTO project_milestones (project_id, milestone_name, target_date, achieved_date, estimated_cost)
SELECT 
    p.project_id,
    m.milestone_name,
    p.start_date + (m.days_after_start || ' days')::INTERVAL,
    CASE WHEN m.is_done THEN p.start_date + (m.days_after_start - 2 || ' days')::INTERVAL ELSE NULL END,
    p.budget * m.cost_ratio
FROM projects p
JOIN (
    VALUES
    ('Architecture Sign-off', 15, TRUE, 0.10),
    ('Database Schema Finalization', 45, FALSE, 0.15),
    ('Alpha Release', 90, FALSE, 0.40)
) AS m(milestone_name, days_after_start, is_done, cost_ratio) ON TRUE;

INSERT INTO employee_projects (employee_id, project_id, role_in_project, allocated_hours_per_week)
SELECT
    e.employee_id,
    p.project_id,
    CASE
        WHEN e.job_title LIKE '%Senior%' THEN 'Technical Lead'
        WHEN e.job_title LIKE '%Staff%' THEN 'Principal Architect'
        ELSE 'Individual Contributor'
    END,
    CASE
        WHEN p.project_name = 'Project Apollo' THEN 35.50
        ELSE 20.00
    END
FROM employees e
CROSS JOIN projects p
WHERE
    (e.job_title LIKE '%Engineer%' AND p.project_name = 'Project Apollo')
    OR (e.job_title = 'Account Executive' AND p.project_name = 'Project Hermes');

INSERT INTO salaries (employee_id, base_salary, bonus, allowance, effective_date, is_current)
SELECT
    e.employee_id,
    CASE
        WHEN e.job_title = 'Chief Financial Officer' THEN 180000.00
        WHEN e.job_title = 'Staff Software Engineer' THEN 150000.00
        WHEN e.job_title = 'Senior Engineer' THEN 120000.00
        WHEN e.job_title = 'HR Manager' THEN 95000.00
        ELSE 80000.00
    END,
    CASE
        WHEN e.status = 'ACTIVE' THEN 15000.00
        ELSE 0.00
    END,
    2400.00,
    CURRENT_DATE - INTERVAL '365 days',
    TRUE
FROM employees e;

INSERT INTO audit_logs (table_name, action_performed, old_state, new_state, performed_by)
SELECT
    'employees',
    'INSERT',
    NULL,
    CAST(CONCAT('{"employee_id": ', e.employee_id, ', "email": "', e.email, '", "job_title": "', e.job_title, '"}') AS JSONB),
    'migration_system'
FROM employees e;

REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_milestones FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE salaries FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_logs FROM PUBLIC;

GRANT SELECT ON TABLE departments TO migration_reader;
GRANT SELECT ON TABLE employees TO migration_reader;
GRANT SELECT ON TABLE projects TO migration_reader;
GRANT SELECT ON TABLE project_milestones TO migration_reader;
GRANT SELECT ON TABLE employee_projects TO migration_reader;
GRANT SELECT ON TABLE salaries TO migration_reader;
GRANT SELECT ON TABLE audit_logs TO migration_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE salaries TO migration_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_writer;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE project_milestones_milestone_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE salaries_salary_id_seq TO migration_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO migration_writer;