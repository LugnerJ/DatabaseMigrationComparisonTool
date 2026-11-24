DROP VIEW IF EXISTS employee_project_summary;
DROP TABLE IF EXISTS monthly_project_snapshots;
DROP TABLE IF EXISTS time_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS operational_audit;

DROP USER IF EXISTS migration_app;
DROP USER IF EXISTS migration_reporter;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 100000.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    performance_score INT DEFAULT 3,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    bonus_percentage NUMERIC(5, 2) DEFAULT 0.00,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_budget NUMERIC(15, 2) NOT NULL,
    actual_cost NUMERIC(15, 2) DEFAULT 0.00,
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    lead_employee_id INT REFERENCES employees(employee_id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_in_project VARCHAR(100) NOT NULL,
    allocated_hours_per_week NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority_level VARCHAR(20) DEFAULT 'MEDIUM',
    task_status VARCHAR(50) DEFAULT 'BACKLOG',
    assigned_to_employee_id INT REFERENCES employees(employee_id),
    estimated_hours NUMERIC(6, 2) NOT NULL,
    actual_hours NUMERIC(6, 2) DEFAULT 0.00,
    due_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE time_logs (
    log_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    logged_hours NUMERIC(5, 2) NOT NULL,
    work_date DATE NOT NULL,
    activity_description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE operational_audit (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_id INT NOT NULL,
    old_data JSONB,
    new_data JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE monthly_project_snapshots (
    snapshot_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    snapshot_date DATE DEFAULT CURRENT_DATE,
    budget_utilization_ratio NUMERIC(10,6),
    hours_variance NUMERIC(10,2),
    health_index_score NUMERIC(5,2),
    status_summary TEXT
);

INSERT INTO departments (department_name, budget, is_active, metadata)
VALUES 
('Engineering', 500000.00, TRUE, '{"location": "Building A", "headcount_limit": 50}'::jsonb),
('Marketing', 150000.00, TRUE, '{"location": "Building B", "headcount_limit": 15}'::jsonb),
('Human Resources', 80000.00, TRUE, '{"location": "Building A", "headcount_limit": 5}'::jsonb),
('Finance', 120000.00, TRUE, '{"location": "Building C", "headcount_limit": 10}'::jsonb),
('Research and Development', 750000.00, TRUE, '{"location": "Building D", "headcount_limit": 30}'::jsonb);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, performance_score, employment_status, bonus_percentage, notes)
VALUES
('John', 'Doe', 'john.doe@company.com', '2022-01-15', 95000.00, (SELECT department_id FROM departments WHERE department_name = 'Engineering'), 4, 'ACTIVE', 5.00, 'Senior Developer with strong architecture skills'),
('Jane', 'Smith', 'jane.smith@company.com', '2021-06-20', 110000.00, (SELECT department_id FROM departments WHERE department_name = 'Engineering'), 5, 'ACTIVE', 10.00, 'Tech Lead, highly recommended for promotion'),
('Alice', 'Johnson', 'alice.johnson@company.com', '2023-03-10', 65000.00, (SELECT department_id FROM departments WHERE department_name = 'Marketing'), 3, 'ACTIVE', 2.50, 'Marketing specialist handling digital campaigns'),
('Bob', 'Williams', 'bob.williams@company.com', '2020-11-01', 85000.00, (SELECT department_id FROM departments WHERE department_name = 'Finance'), 4, 'ACTIVE', 4.00, 'Lead financial analyst'),
('Charlie', 'Brown', 'charlie.brown@company.com', '2023-08-01', 55000.00, (SELECT department_id FROM departments WHERE department_name = 'Human Resources'), 3, 'ACTIVE', 0.00, 'HR coordinator');

INSERT INTO projects (project_name, description, start_date, end_date, estimated_budget, actual_cost, project_status, lead_employee_id)
VALUES
('Alpha Core Upgrade', 'Upgrading the core system architecture for stability and speed', '2023-01-01', '2023-12-31', 250000.00, 245000.00, 'COMPLETED', (SELECT employee_id FROM employees WHERE email = 'jane.smith@company.com')),
('Beta Customer Portal', 'Rebuilding the frontend and backend of the customer portal', '2023-06-01', NULL, 180000.00, 95000.00, 'IN_PROGRESS', (SELECT employee_id FROM employees WHERE email = 'john.doe@company.com')),
('Gamma Brand Identity', 'Global marketing initiative to revamp company branding', '2024-01-15', NULL, 50000.00, 10000.00, 'IN_PROGRESS', (SELECT employee_id FROM employees WHERE email = 'alice.johnson@company.com'));

INSERT INTO project_assignments (project_id, employee_id, role_in_project, allocated_hours_per_week)
VALUES
((SELECT project_id FROM projects WHERE project_name = 'Alpha Core Upgrade'), (SELECT employee_id FROM employees WHERE email = 'jane.smith@company.com'), 'Project Manager', 20.00),
((SELECT project_id FROM projects WHERE project_name = 'Alpha Core Upgrade'), (SELECT employee_id FROM employees WHERE email = 'john.doe@company.com'), 'Lead Architect', 40.00),
((SELECT project_id FROM projects WHERE project_name = 'Beta Customer Portal'), (SELECT employee_id FROM employees WHERE email = 'john.doe@company.com'), 'Project Manager', 30.00),
((SELECT project_id FROM projects WHERE project_name = 'Beta Customer Portal'), (SELECT employee_id FROM employees WHERE email = 'jane.smith@company.com'), 'Technical Advisor', 10.00),
((SELECT project_id FROM projects WHERE project_name = 'Gamma Brand Identity'), (SELECT employee_id FROM employees WHERE email = 'alice.johnson@company.com'), 'Creative Director', 35.00);

INSERT INTO tasks (project_id, task_title, task_description, priority_level, task_status, assigned_to_employee_id, estimated_hours, actual_hours, due_date)
VALUES
((SELECT project_id FROM projects WHERE project_name = 'Alpha Core Upgrade'), 'Database Migration Strategy', 'Design and test the PostgreSQL migration scripts', 'HIGH', 'COMPLETED', (SELECT employee_id FROM employees WHERE email = 'jane.smith@company.com'), 80.00, 78.50, '2023-03-01'),
((SELECT project_id FROM projects WHERE project_name = 'Alpha Core Upgrade'), 'API Endpoint Optimization', 'Refactor endpoints to reduce response time below 100ms', 'MEDIUM', 'COMPLETED', (SELECT employee_id FROM employees WHERE email = 'john.doe@company.com'), 120.00, 135.00, '2023-06-30'),
((SELECT project_id FROM projects WHERE project_name = 'Beta Customer Portal'), 'OAuth2 Integration', 'Implement secure login via third-party providers', 'HIGH', 'IN_PROGRESS', (SELECT employee_id FROM employees WHERE email = 'john.doe@company.com'), 60.00, 45.00, '2024-04-15'),
((SELECT project_id FROM projects WHERE project_name = 'Beta Customer Portal'), 'UI Wireframe Designs', 'Draft mockups for the dashboard layout', 'LOW', 'COMPLETED', (SELECT employee_id FROM employees WHERE email = 'alice.johnson@company.com'), 40.00, 38.00, '2023-08-01'),
((SELECT project_id FROM projects WHERE project_name = 'Alpha Core Upgrade'), 'System Integration Testing and Performance Benchmarking Under Peak Load Conditions', 'Analyze how the system behaves when concurrent user actions exceed the threshold of ten thousand transactions per second, with specific emphasis on thread pooling, database connection reuse, and response latency limits across the primary and secondary read replica nodes', 'HIGH', 'IN_PROGRESS', (SELECT employee_id FROM employees WHERE email = 'jane.smith@company.com'), 150.00, 12.50, '2024-06-30');

INSERT INTO time_logs (task_id, employee_id, logged_hours, work_date, activity_description)
VALUES
((SELECT task_id FROM tasks WHERE task_title = 'Database Migration Strategy'), (SELECT employee_id FROM employees WHERE email = 'jane.smith@company.com'), 8.00, '2023-02-10', 'Analyzed existing schema and prepared mapping document'),
((SELECT task_id FROM tasks WHERE task_title = 'Database Migration Strategy'), (SELECT employee_id FROM employees WHERE email = 'jane.smith@company.com'), 6.50, '2023-02-11', 'Executed initial dry-run of the migration on staging'),
((SELECT task_id FROM tasks WHERE task_title = 'API Endpoint Optimization'), (SELECT employee_id FROM employees WHERE email = 'john.doe@company.com'), 8.00, '2023-05-15', 'Profiled slow queries and added missing composite indexes'),
((SELECT task_id FROM tasks WHERE task_title = 'OAuth2 Integration'), (SELECT employee_id FROM employees WHERE email = 'john.doe@company.com'), 5.00, '2024-03-12', 'Configured Okta integration and handled callback routing');

INSERT INTO operational_audit (table_name, action_type, record_id, old_data, new_data)
VALUES
('employees', 'INSERT', (SELECT employee_id FROM employees WHERE email = 'john.doe@company.com'), NULL, '{"first_name": "John", "last_name": "Doe", "salary": 95000}'::jsonb),
('employees', 'INSERT', (SELECT employee_id FROM employees WHERE email = 'jane.smith@company.com'), NULL, '{"first_name": "Jane", "last_name": "Smith", "salary": 110000}'::jsonb),
('departments', 'UPDATE', (SELECT department_id FROM departments WHERE department_name = 'Engineering'), '{"budget": 400000}'::jsonb, '{"budget": 500000}'::jsonb);

INSERT INTO monthly_project_snapshots (project_id, budget_utilization_ratio, hours_variance, health_index_score, status_summary)
SELECT 
    p.project_id,
    CASE 
        WHEN p.estimated_budget = 0 THEN 0.00
        ELSE (p.actual_cost / p.estimated_budget) * 100.0
    END AS budget_utilization_ratio,
    (SELECT COALESCE(SUM(t.estimated_hours), 0) - COALESCE(SUM(t.actual_hours), 0) 
     FROM tasks t 
     WHERE t.project_id = p.project_id) AS hours_variance,
    (
        (CASE WHEN p.project_status = 'COMPLETED' THEN 100.00 WHEN p.project_status = 'IN_PROGRESS' THEN 75.00 ELSE 25.00 END) * 0.4 +
        (CASE WHEN (SELECT COUNT(*) FROM tasks t WHERE t.project_id = p.project_id AND t.task_status = 'BLOCKED') = 0 THEN 100.00 ELSE 50.00 END) * 0.3 +
        (CASE WHEN p.actual_cost <= p.estimated_budget THEN 100.00 ELSE 10.00 END) * 0.3
    ) AS health_index_score,
    'Project ' || p.project_name || ' currently has a status of ' || p.project_status || '. Total estimated budget is ' || p.estimated_budget || ' and actual cost logged to date is ' || p.actual_cost || '.' AS status_summary
FROM projects p;

CREATE VIEW employee_project_summary AS
SELECT 
    e.employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    d.department_name,
    COUNT(DISTINCT pa.project_id) AS active_projects_count,
    COALESCE(SUM(tl.logged_hours), 0.00) AS total_logged_hours,
    CASE 
        WHEN COALESCE(SUM(tl.logged_hours), 0.00) > 100 THEN 'Highly Active'
        WHEN COALESCE(SUM(tl.logged_hours), 0.00) BETWEEN 10 AND 100 THEN 'Moderately Active'
        ELSE 'Inactive / New'
    END AS activity_status
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN project_assignments pa ON e.employee_id = pa.employee_id
LEFT JOIN tasks t ON e.employee_id = t.assigned_to_employee_id
LEFT JOIN time_logs tl ON t.task_id = tl.task_id AND e.employee_id = tl.employee_id
GROUP BY e.employee_id, e.first_name, e.last_name, d.department_name;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255) DEFAULT 'Contact HR';
ALTER TABLE projects ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE time_logs TO migration_app;
GRANT SELECT, INSERT, UPDATE ON TABLE operational_audit TO migration_app;
GRANT SELECT, INSERT, UPDATE ON TABLE monthly_project_snapshots TO migration_app;
GRANT SELECT ON TABLE employee_project_summary TO migration_app;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app;

GRANT SELECT ON TABLE departments TO migration_reporter;
GRANT SELECT ON TABLE employees TO migration_reporter;
GRANT SELECT ON TABLE projects TO migration_reporter;
GRANT SELECT ON TABLE project_assignments TO migration_reporter;
GRANT SELECT ON TABLE tasks TO migration_reporter;
GRANT SELECT ON TABLE time_logs TO migration_reporter;
GRANT SELECT ON TABLE operational_audit TO migration_reporter;
GRANT SELECT ON TABLE monthly_project_snapshots TO migration_reporter;
GRANT SELECT ON TABLE employee_project_summary TO migration_reporter;