DROP VIEW IF EXISTS employee_performance_summary;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id) ON DELETE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    salary NUMERIC(12, 2) NOT NULL,
    override_salary NUMERIC(12, 2),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    performance_score INT DEFAULT 3,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id) ON DELETE CASCADE,
    task_name VARCHAR(255) NOT NULL,
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    due_date DATE,
    completed_at TIMESTAMP WITH TIME ZONE,
    complexity_score INT DEFAULT 5
);

CREATE TABLE project_assignments (
    employee_id INT REFERENCES employees(id) ON DELETE CASCADE,
    project_id INT REFERENCES projects(id) ON DELETE CASCADE,
    role VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(6, 2),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    action VARCHAR(100) NOT NULL,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload JSONB
);

ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INT DEFAULT 0;

INSERT INTO departments (name, budget)
VALUES
    ('Engineering', 1500000.00),
    ('Research and Development', 950000.00),
    ('Marketing and Sales', 600000.00),
    ('Human Resources', 250000.00),
    ('Finance and Compliance', 800000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date, performance_score)
SELECT
    d.id,
    first_names.val,
    last_names.val,
    LOWER(first_names.val || '.' || last_names.val || d.id || '@enterprise-db.com'),
    (45000.00 + (ROW_NUMBER() OVER (ORDER BY first_names.val, last_names.val) * 1250.50) + (d.budget * 0.015))::NUMERIC(12,2),
    (CURRENT_DATE - (ROW_NUMBER() OVER (ORDER BY last_names.val, first_names.val) * 15 || ' days')::INTERVAL)::DATE,
    ((ROW_NUMBER() OVER (ORDER BY first_names.val) % 5) + 1)::INT
FROM departments d
CROSS JOIN (
    VALUES ('Robert'), ('Patricia'), ('Michael'), ('Elizabeth'), ('William'), ('Barbara'), ('David'), ('Jessica')
) AS first_names(val)
CROSS JOIN (
    VALUES ('Smith'), ('Johnson'), ('Williams'), ('Brown'), ('Jones'), ('Garcia'), ('Miller'), ('Davis')
) AS last_names(val)
WHERE d.name IN ('Engineering', 'Research and Development', 'Marketing and Sales')
LIMIT 45;

INSERT INTO projects (department_id, title, description, start_date, end_date, status, estimated_hours)
SELECT
    d.id,
    'Enterprise Initiative: ' || UPPER(d.name) || ' Phase ' || series.val,
    'Deep integration and scalability optimizations for the ' || d.name || ' business unit. Focus areas include modernization of core processing APIs and multi-region database infrastructure.',
    CURRENT_DATE - (series.val * 25 || ' days')::INTERVAL,
    CURRENT_DATE + (series.val * 90 || ' days')::INTERVAL,
    CASE
        WHEN series.val % 3 = 0 THEN 'COMPLETED'
        WHEN series.val % 3 = 1 THEN 'ACTIVE'
        ELSE 'PLANNING'
    END,
    (300.00 + (series.val * 145.75))::NUMERIC(10,2)
FROM departments d
CROSS JOIN (VALUES (1), (2), (3)) AS series(val);

INSERT INTO project_tasks (project_id, task_name, priority, due_date, complexity_score)
SELECT
    p.id,
    'Milestone Task ' || chr(65 + series.val) || ': Optimization of ' || SUBSTRING(p.title FROM 23),
    CASE
        WHEN series.val = 1 THEN 'CRITICAL'
        WHEN series.val = 2 THEN 'HIGH'
        WHEN series.val = 3 THEN 'MEDIUM'
        ELSE 'LOW'
    END,
    p.start_date + (series.val * 15 || ' days')::INTERVAL,
    (series.val * 2 + 1)
FROM projects p
CROSS JOIN (VALUES (1), (2), (3), (4)) AS series(val);

INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated)
SELECT
    e.id,
    p.id,
    CASE
        WHEN e.performance_score >= 4 AND p.status = 'ACTIVE' THEN 'Lead Architect'
        WHEN e.performance_score = 3 THEN 'Senior Engineer'
        ELSE 'Associate Developer'
    END,
    (50.00 + (e.performance_score * 12.5))::NUMERIC(6,2)
FROM employees e
JOIN projects p ON e.department_id = p.department_id
WHERE (e.id + p.id) % 3 = 0;

INSERT INTO audit_logs (action, performed_by, payload, ip_address, execution_time_ms)
VALUES
    ('MIGRATION_INITIALIZATION', 'SYSTEM_ADMIN', '{"schema_version": "2.1.0", "engine": "PostgreSQL 16", "status": "initiated"}'::jsonb, '127.0.0.1', 45),
    ('MIGRATION_POPULATION', 'SYSTEM_ADMIN', '{"records_inserted": {"departments": 5, "employees": 45, "projects": 15}}'::jsonb, '127.0.0.1', 120);

CREATE VIEW employee_performance_summary AS
WITH project_aggregates AS (
    SELECT
        pa.employee_id,
        COUNT(DISTINCT pa.project_id) AS total_projects,
        SUM(pa.hours_allocated) AS total_allocated_hours,
        STRING_AGG(p.title, ' | ' ORDER BY p.title) AS assigned_project_names
    FROM project_assignments pa
    JOIN projects p ON pa.project_id = p.id
    GROUP BY pa.employee_id
),
task_aggregates AS (
    SELECT
        pa.employee_id,
        COUNT(pt.id) AS total_assigned_tasks,
        SUM(CASE WHEN pt.completed_at IS NOT NULL THEN 1 ELSE 0 END) AS completed_tasks,
        AVG(pt.complexity_score)::NUMERIC(4,2) AS average_task_complexity
    FROM project_assignments pa
    JOIN project_tasks pt ON pa.project_id = pt.project_id
    GROUP BY pa.employee_id
),
department_stats AS (
    SELECT
        d.id AS department_id,
        d.name AS department_name,
        AVG(e.salary)::NUMERIC(12,2) AS avg_dept_salary,
        MAX(e.salary)::NUMERIC(12,2) AS max_dept_salary
    FROM departments d
    JOIN employees e ON d.id = e.department_id
    GROUP BY d.id, d.name
)
SELECT
    e.id AS employee_id,
    UPPER(e.last_name || ', ' || e.first_name) AS full_name,
    e.email,
    ds.department_name,
    e.salary,
    (e.salary - ds.avg_dept_salary)::NUMERIC(12,2) AS salary_variance_from_dept_avg,
    e.performance_score,
    CASE
        WHEN e.performance_score = 5 THEN 'Exceptional'
        WHEN e.performance_score = 4 THEN 'Exceeds Expectations'
        WHEN e.performance_score = 3 THEN 'Meets Expectations'
        ELSE 'Needs Improvement'
    END AS performance_rating,
    COALESCE(pa.total_projects, 0) AS active_projects_count,
    COALESCE(pa.total_allocated_hours, 0.00) AS total_allocated_hours,
    COALESCE(ta.total_assigned_tasks, 0) AS assigned_tasks_count,
    COALESCE(ta.average_task_complexity, 0.00) AS avg_complexity_rating,
    COALESCE(pa.assigned_project_names, 'N/A') AS project_portfolio,
    (
        SELECT COUNT(*) 
        FROM employees sub_e 
        WHERE sub_e.department_id = e.department_id AND sub_e.salary > e.salary
    ) + 1 AS salary_rank_in_dept
FROM employees e
JOIN department_stats ds ON e.department_id = ds.department_id
LEFT JOIN project_aggregates pa ON e.id = pa.employee_id
LEFT JOIN task_aggregates ta ON e.id = ta.employee_id;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO developer_user;
GRANT SELECT ON TABLE employees TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT ON employee_performance_summary TO developer_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO manager_user;
GRANT SELECT ON employee_performance_summary TO manager_user;

GRANT SELECT ON TABLE audit_logs TO auditor_user;
GRANT SELECT ON TABLE departments TO auditor_user;
GRANT SELECT ON TABLE employees TO auditor_user;
GRANT SELECT ON TABLE projects TO auditor_user;
GRANT SELECT ON TABLE project_tasks TO auditor_user;
GRANT SELECT ON TABLE project_assignments TO auditor_user;
GRANT SELECT ON employee_performance_summary TO auditor_user;