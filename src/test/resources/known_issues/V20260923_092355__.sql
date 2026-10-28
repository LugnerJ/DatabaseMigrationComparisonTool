CREATE OR REPLACE FUNCTION public.clean_migration_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_admin') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_admin';
        EXECUTE 'DROP USER migration_admin';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_analyst') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_analyst';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_analyst';
        EXECUTE 'DROP USER migration_analyst';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_app_user') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app_user';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_app_user';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_app_user';
        EXECUTE 'DROP USER migration_app_user';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_migration_roles();
DROP FUNCTION public.clean_migration_roles();

DROP TABLE IF EXISTS task_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS migration_audit_trail;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_analyst;
GRANT USAGE ON SCHEMA public TO migration_app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INT REFERENCES employees(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_departments (
    employee_id INT REFERENCES employees(id) ON DELETE CASCADE,
    department_id INT REFERENCES departments(id) ON DELETE CASCADE,
    is_primary BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (employee_id, department_id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    lead_employee_id INT REFERENCES employees(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id) ON DELETE CASCADE,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_employee_id INT REFERENCES employees(id) ON DELETE CASCADE,
    status VARCHAR(50) DEFAULT 'backlog',
    priority INT DEFAULT 3,
    due_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_logs (
    id BIGSERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id) ON DELETE CASCADE,
    logged_by_employee_id INT REFERENCES employees(id) ON DELETE CASCADE,
    log_text TEXT NOT NULL,
    hours_spent NUMERIC(5, 2) NOT NULL,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_audit_trail (
    audit_id SERIAL PRIMARY KEY,
    action_name VARCHAR(100) NOT NULL,
    target_table VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    detail_hash VARCHAR(64) NOT NULL
);

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_employee_id);
CREATE INDEX idx_task_logs_task ON task_logs(task_id);

INSERT INTO departments (name, budget) VALUES
('Engineering', CAST(1500000.00 + (10000.00 * 5) - (500.25 * 3) AS NUMERIC(15,2))),
('Sales', CAST(800000.00 + (5000.00 * 2) AS NUMERIC(15,2))),
('Marketing', CAST((600000.00 / 2) + 150000.00 AS NUMERIC(15,2))),
('Human Resources', CAST(300000.00 * 1.15 AS NUMERIC(15,2)));

INSERT INTO employees (first_name, last_name, email, hire_date, salary, is_active, manager_id) VALUES
('John', 'Doe', LOWER('JOHN.DOE' || '@' || 'company.com'), CURRENT_DATE - INTERVAL '5 years', CAST(120000.00 AS NUMERIC(12,2)), TRUE, NULL);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, is_active, manager_id)
SELECT 'Alice', 'Smith', LOWER('ALICE.SMITH' || '@' || 'company.com'), CURRENT_DATE - INTERVAL '4 years', CAST(95000.00 AS NUMERIC(12,2)), TRUE, id
FROM employees WHERE email = 'john.doe@company.com';

INSERT INTO employees (first_name, last_name, email, hire_date, salary, is_active, manager_id)
SELECT 'Bob', 'Johnson', LOWER('BOB.JOHNSON' || '@' || 'company.com'), CURRENT_DATE - INTERVAL '3 years', CAST(85000.00 AS NUMERIC(12,2)), TRUE, id
FROM employees WHERE email = 'alice.smith@company.com';

INSERT INTO employees (first_name, last_name, email, hire_date, salary, is_active, manager_id)
SELECT 'Charlie', 'Brown', LOWER('CHARLIE.BROWN' || '@' || 'company.com'), CURRENT_DATE - INTERVAL '2 years', CAST(78000.00 AS NUMERIC(12,2)), TRUE, id
FROM employees WHERE email = 'john.doe@company.com';

INSERT INTO employee_departments (employee_id, department_id, is_primary)
SELECT e.id, d.id, TRUE FROM employees e, departments d WHERE e.email = 'john.doe@company.com' AND d.name = 'Engineering';

INSERT INTO employee_departments (employee_id, department_id, is_primary)
SELECT e.id, d.id, TRUE FROM employees e, departments d WHERE e.email = 'alice.smith@company.com' AND d.name = 'Engineering';

INSERT INTO employee_departments (employee_id, department_id, is_primary)
SELECT e.id, d.id, TRUE FROM employees e, departments d WHERE e.email = 'bob.johnson@company.com' AND d.name = 'Sales';

INSERT INTO employee_departments (employee_id, department_id, is_primary)
SELECT e.id, d.id, TRUE FROM employees e, departments d WHERE e.email = 'charlie.brown@company.com' AND d.name = 'Marketing';

INSERT INTO projects (name, description, start_date, end_date, budget, lead_employee_id)
SELECT 'Cloud Migration', 'Migrating on-premise infrastructure to AWS with modern containerized platforms', CURRENT_DATE - INTERVAL '1 month', CURRENT_DATE + INTERVAL '6 months', CAST(250000.00 AS NUMERIC(15,2)), id
FROM employees WHERE email = 'john.doe@company.com';

INSERT INTO projects (name, description, start_date, end_date, budget, lead_employee_id)
SELECT 'Data Warehouse', 'Building a unified SQL analytics store for historical business metrics reporting', CURRENT_DATE - INTERVAL '2 months', CURRENT_DATE + INTERVAL '4 months', CAST(180000.00 AS NUMERIC(15,2)), id
FROM employees WHERE email = 'alice.smith@company.com';

INSERT INTO project_tasks (project_id, title, description, assigned_employee_id, status, priority, due_date)
SELECT p.id, 'Setup VPC and Subnets', 'Configure secure public and private subnets, NAT gateways, and routing tables', e.id, 'completed', 1, CURRENT_DATE - INTERVAL '15 days'
FROM projects p, employees e WHERE p.name = 'Cloud Migration' AND e.email = 'alice.smith@company.com';

INSERT INTO project_tasks (project_id, title, description, assigned_employee_id, status, priority, due_date)
SELECT p.id, 'Configure EKS Cluster', 'Provision resilient managed Kubernetes control plane with multi-AZ node groups', e.id, 'in-progress', 2, CURRENT_DATE + INTERVAL '10 days'
FROM projects p, employees e WHERE p.name = 'Cloud Migration' AND e.email = 'bob.johnson@company.com';

INSERT INTO project_tasks (project_id, title, description, assigned_employee_id, status, priority, due_date)
SELECT p.id, 'Design Star Schema', 'Draft optimal dimensional facts and dimension tables for enterprise core domain sales metrics', e.id, 'completed', 1, CURRENT_DATE - INTERVAL '25 days'
FROM projects p, employees e WHERE p.name = 'Data Warehouse' AND e.email = 'charlie.brown@company.com';

INSERT INTO task_logs (task_id, logged_by_employee_id, log_text, hours_spent)
SELECT t.id, e.id, 'Successfully completed the initial network baseline setup including private subnets, NAT configurations, and verified high availability across region zones.', ROUND(CAST(8.5 * 1.25 AS NUMERIC), 2)
FROM project_tasks t, employees e WHERE t.title = 'Setup VPC and Subnets' AND e.email = 'alice.smith@company.com';

INSERT INTO task_logs (task_id, logged_by_employee_id, log_text, hours_spent)
SELECT t.id, e.id, 'Encountered unexpected routing issue with NAT instance routing tables. Debugging route propagation took extra cycles but resolved successfully.', ROUND(CAST((12.75 - 3.25) / 1.5 AS NUMERIC), 2)
FROM project_tasks t, employees e WHERE t.title = 'Setup VPC and Subnets' AND e.email = 'alice.smith@company.com';

INSERT INTO task_logs (task_id, logged_by_employee_id, log_text, hours_spent)
SELECT t.id, e.id, 'Initiated cluster creation via Terraform scripts. Verified IAM roles, policy bindings, and node group configuration options.', ROUND(CAST(4.00 + (0.75 * 3) AS NUMERIC), 2)
FROM project_tasks t, employees e WHERE t.title = 'Configure EKS Cluster' AND e.email = 'bob.johnson@company.com';

ALTER TABLE employees ADD COLUMN last_login_at TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE employees ADD COLUMN failed_login_attempts INT DEFAULT 0;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20) DEFAULT 'Standard';

ALTER TABLE departments ALTER COLUMN name TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(250);

ALTER TABLE employee_departments ADD COLUMN date_assigned DATE DEFAULT CURRENT_DATE;

ALTER TABLE employees ADD COLUMN temporary_notes_data TEXT;
ALTER TABLE employees DROP COLUMN temporary_notes_data;

UPDATE employees
SET salary = CAST(salary * (
    CASE
        WHEN (SELECT COUNT(*) FROM project_tasks WHERE assigned_employee_id = employees.id AND status = 'completed') >= 2 THEN 1.15
        WHEN (SELECT COUNT(*) FROM project_tasks WHERE assigned_employee_id = employees.id AND status = 'completed') = 1 THEN 1.05
        ELSE 1.00
    END
) + (
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, hire_date)) * 125.50
) - (
    COALESCE(failed_login_attempts, 0) * 15.00
) AS NUMERIC(12,2))
WHERE is_active = TRUE;

UPDATE task_logs
SET log_text = log_text || ' [Audit Log Sign: ' || UPPER(MD5(CAST(id AS TEXT) || '-' || CAST(hours_spent AS TEXT))) || ']';

INSERT INTO migration_audit_trail (action_name, target_table, detail_hash)
VALUES (
    'SCHEMA_MIGRATION_V1_SUCCESS',
    'ALL_TABLES',
    UPPER(MD5('MIGRATION_RUN_AT_' || CAST(CURRENT_TIMESTAMP AS TEXT)))
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks, task_logs TO migration_app_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;