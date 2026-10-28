DROP USER IF EXISTS master_migration_admin;
DROP USER IF EXISTS report_analyst;
DROP USER IF EXISTS application_runtime;

CREATE USER master_migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_runtime WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP VIEW IF EXISTS complex_project_resource_analysis;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS web_users;

CREATE TABLE web_users (
    id UUID PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    failed_login_attempts INTEGER DEFAULT 0 NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE user_sessions (
    session_token UUID PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES web_users(id) ON DELETE CASCADE,
    ip_address VARCHAR(45) NOT NULL,
    user_agent TEXT,
    is_revoked BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    cost_center_code VARCHAR(30) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_manager BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_employee_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'PLANNING' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    emp_id INTEGER REFERENCES employees(emp_id) ON DELETE CASCADE,
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    joined_date DATE NOT NULL,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    task_title VARCHAR(150) NOT NULL,
    description TEXT,
    priority VARCHAR(10) DEFAULT 'MEDIUM' NOT NULL,
    estimated_hours NUMERIC(6, 2),
    due_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(task_id) ON DELETE CASCADE,
    emp_id INTEGER REFERENCES employees(emp_id) ON DELETE CASCADE,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY (task_id, emp_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    milestone_name VARCHAR(100) NOT NULL,
    target_date DATE NOT NULL,
    is_achieved BOOLEAN DEFAULT FALSE NOT NULL,
    achieved_at TIMESTAMP WITH TIME ZONE
);

ALTER TABLE web_users ADD COLUMN profile_picture_url VARCHAR(512);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN internal_reviewer_comments TEXT;

CREATE VIEW complex_project_resource_analysis AS
WITH project_aggregation AS (
    SELECT
        p.project_id,
        COUNT(pm.emp_id) AS member_count,
        COALESCE(SUM(pm.allocation_percentage), 0.0) AS total_allocation
    FROM projects p
    LEFT JOIN project_members pm ON p.project_id = pm.project_id
    GROUP BY p.project_id
),
task_aggregation AS (
    SELECT
        t.project_id,
        COUNT(t.task_id) AS total_tasks,
        COALESCE(SUM(t.estimated_hours), 0.0) AS aggregate_hours,
        COUNT(CASE WHEN t.priority = 'HIGH' THEN 1 END) AS high_priority_tasks
    FROM tasks t
    GROUP BY t.project_id
)
SELECT
    p.project_id,
    p.project_name,
    p.budget AS project_budget,
    p.start_date AS project_start_date,
    p.end_date AS project_end_date,
    d.dept_name AS owner_department,
    (e.first_name || ' ' || COALESCE(e.middle_name, '') || ' ' || e.last_name) AS project_lead,
    pa.member_count AS team_size,
    pa.total_allocation AS combined_effort_percentage,
    ta.total_tasks,
    ta.aggregate_hours AS total_hours_allocated,
    ta.high_priority_tasks,
    ROUND((p.budget * (pa.total_allocation / 100.0)), 2) AS allocated_budget_value,
    CASE
        WHEN p.status = 'PLANNING' THEN 1
        WHEN p.status = 'ACTIVE' THEN 2
        WHEN p.status = 'ON_HOLD' THEN 3
        WHEN p.status = 'COMPLETED' THEN 4
        ELSE 5
    END AS execution_priority,
    (p.budget - (ta.aggregate_hours * 125.50)) AS virtual_profitability_margin
FROM projects p
LEFT JOIN employees e ON p.lead_employee_id = e.emp_id
LEFT JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN project_aggregation pa ON p.project_id = pa.project_id
LEFT JOIN task_aggregation ta ON p.project_id = ta.project_id;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO master_migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE web_users, user_sessions, tasks, task_assignments TO application_runtime;

REVOKE ALL ON TABLE employees FROM report_analyst;
REVOKE ALL ON TABLE departments FROM report_analyst;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO master_migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_runtime;

INSERT INTO web_users (id, username, email, password_hash, is_active, failed_login_attempts)
VALUES 
('d3b07384-d113-49c3-a5f6-8096238fe0c2', 'system_admin', 'admin@enterprise.com', 'argon2id$v=19$m=65536,t=3,p=4$hashedpasswordstring', true, 0),
('a4325a81-cf56-4293-b8bc-2aa1738cc01d', 'dev_lead', 'lead@enterprise.com', 'argon2id$v=19$m=65536,t=3,p=4$hashedpasswordstring2', true, 0);

INSERT INTO departments (dept_name, budget, cost_center_code)
VALUES 
('Engineering', 2500000.00, 'ENG-COMP-001'),
('Marketing', 850000.00, 'MKT-GROWTH-002'),
('Operations', 1200000.00, 'OPS-EXEC-003');

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, is_manager)
VALUES 
('Alice', 'Smith', 'alice.smith@enterprise.com', '2022-01-15', 125000.00, 1, true),
('Bob', 'Johnson', 'bob.johnson@enterprise.com', '2023-03-01', 95000.00, 1, false),
('Charlie', 'Brown', 'charlie.brown@enterprise.com', '2021-06-20', 140000.00, 3, true);

INSERT INTO projects (project_name, budget, start_date, end_date, lead_employee_id, status)
VALUES 
('Cloud Migration Framework', 750000.00, '2023-05-01', '2024-08-30', 1, 'ACTIVE'),
('NextGen Brand Identity', 150000.00, '2024-01-10', '2024-06-15', 3, 'PLANNING');

INSERT INTO project_members (project_id, emp_id, allocation_percentage, joined_date)
VALUES 
(1, 1, 80.00, '2023-05-01'),
(1, 2, 100.00, '2023-05-01'),
(2, 3, 50.00, '2024-01-10');

INSERT INTO tasks (project_id, task_title, description, priority, estimated_hours, due_date)
VALUES 
(1, 'Infrastructure Provisioning', 'Setup VPC, subnets, database clusters, and DNS rules', 'HIGH', 120.00, '2023-06-30'),
(1, 'Database Migration Runbook', 'Write steps to load data from on-prem to RDS', 'MEDIUM', 45.50, '2023-08-15'),
(2, 'Define Brand Guidelines', 'Draft color palette, typography and assets structure', 'HIGH', 80.00, '2024-02-28');

INSERT INTO task_assignments (task_id, emp_id)
VALUES 
(1, 1),
(1, 2),
(2, 2);