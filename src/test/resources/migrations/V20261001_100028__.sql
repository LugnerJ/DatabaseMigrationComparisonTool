DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS security_admin;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER security_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    annual_budget NUMERIC(15, 2) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    performance_score INT DEFAULT 3,
    metadata JSONB,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours NUMERIC(6, 2) NOT NULL,
    actual_hours NUMERIC(6, 2) DEFAULT 0.0,
    due_date DATE,
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100) DEFAULT 'CONTRIBUTOR',
    allocated_hours_per_week INT DEFAULT 40,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_value JSONB,
    new_value JSONB,
    impact_score NUMERIC(10, 4)
);

INSERT INTO departments (department_name, department_code, annual_budget, is_active)
VALUES
('Human Resources', 'HR', 50000.00 * (1.2 + 0.05), TRUE),
('Research and Development', 'RND', 250000.00 * (1.5 - 0.10), TRUE),
('Information Technology', 'IT', 180000.00 * (1.1 + 0.30), TRUE),
('Sales and Marketing', 'SALES', 120000.00 * (1.0 + 0.25), TRUE),
('Finance and Accounting', 'FIN', 95000.00 * (1.0 + 0.05), TRUE);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, performance_score, metadata)
VALUES
('John', 'Doe', 'john.doe@company.internal', '2020-01-15'::DATE, 85000.00 + (1500.00 * 3), 1, 4, '{"skills": ["recruitment", "mediation"], "office": "A-101"}'::JSONB),
('Jane', 'Smith', 'jane.smith@company.internal', '2019-03-22'::DATE, 110000.00 + (2500.00 * 4), 2, 5, '{"skills": ["python", "machine learning"], "office": "B-202"}'::JSONB),
('Robert', 'Johnson', 'robert.johnson@company.internal', '2021-06-10'::DATE, 95000.00 + (1000.00 * 2), 3, 3, '{"skills": ["postgresql", "aws"], "office": "C-303"}'::JSONB),
('Emily', 'Davis', 'emily.davis@company.internal', '2022-09-01'::DATE, 75000.00 + (800.00 * 5), 4, 4, '{"skills": ["seo", "copywriting"], "office": "D-404"}'::JSONB),
('Michael', 'Wilson', 'michael.wilson@company.internal', '2018-11-12'::DATE, 130000.00 + (3000.00 * 1), 5, 5, '{"skills": ["auditing", "tax planning"], "office": "E-505"}'::JSONB);

INSERT INTO projects (project_name, description, start_date, end_date, budget, manager_id, status)
VALUES
('Cloud Migration Phase 2', 'Migrating remaining on-premises databases and legacy microservices to high-availability PostgreSQL on AWS', '2023-01-10'::DATE, '2023-12-31'::DATE, (SELECT annual_budget * 0.45 FROM departments WHERE department_code = 'IT'), 3, 'IN_PROGRESS'),
('AI Customer Assistant', 'Developing an intelligent chatbot using modern natural language processing pipelines for first-line customer support', '2023-03-01'::DATE, '2024-02-28'::DATE, (SELECT annual_budget * 0.60 FROM departments WHERE department_code = 'RND'), 2, 'IN_PROGRESS'),
('Global Recruitment Campaign', 'Attracting top tier engineering talent across Europe and North America to scale up development capabilities', '2023-05-15'::DATE, '2023-11-30'::DATE, (SELECT annual_budget * 0.25 FROM departments WHERE department_code = 'HR'), 1, 'COMPLETED');

INSERT INTO tasks (project_id, task_title, description, estimated_hours, actual_hours, due_date, priority, assigned_to)
VALUES
(1, 'Database Schema Conversion', 'Map Oracle data types to PostgreSQL equivalent and generate migration DDL scripts with comprehensive schemas', 120.00, 115.50, '2023-04-15'::DATE, 'HIGH', 3),
(1, 'IAM Role Provisioning', 'Configure fine-grained identity access roles using Terraform and enforce corporate security baselines', 40.00, 42.00, '2023-02-28'::DATE, 'MEDIUM', 3),
(2, 'Dataset Preprocessing', 'Clean and tokenize 500k historical customer conversation transcripts for model fine-tuning phases', 180.00, 195.00, '2023-06-30'::DATE, 'HIGH', 2),
(2, 'API Integration Layer', 'Construct fast, reliable REST and gRPC gateway interfaces utilizing asynchronous python patterns', 80.00, 45.00, '2023-09-15'::DATE, 'MEDIUM', 2),
(3, 'Sourcing Pipeline Setup', 'Integrate ATS systems with candidate source scrapers and set up programmatic outreach strategies', 60.00, 58.00, '2023-07-01'::DATE, 'LOW', 1);

INSERT INTO project_members (project_id, employee_id, role, allocated_hours_per_week)
VALUES
(1, 3, 'LEAD_ARCHITECT', 35),
(1, 2, 'CONSULTING_ENGINEER', 10),
(2, 2, 'ML_RESEARCHER', 30),
(2, 3, 'INFRASTRUCTURE_SUPPORT', 10),
(3, 1, 'CAMPAIGN_COORDINATOR', 40);

INSERT INTO audit_logs (table_name, operation_type, old_value, new_value, impact_score)
VALUES
('departments', 'INSERT', '{}'::JSONB, '{"department_code": "RND", "annual_budget": 350000.00}'::JSONB, (SELECT ROUND(350000.00 / 100000.00, 4))),
('employees', 'UPDATE', '{"salary": 110000.00}'::JSONB, '{"salary": 120000.00}'::JSONB, (SELECT CASE WHEN 120000.00 > 110000.00 THEN 1.5000 ELSE 0.5000 END)),
('projects', 'INSERT', '{}'::JSONB, '{"project_name": "AI Customer Assistant", "budget": 210000.00}'::JSONB, (SELECT ROUND(210000.00 / 50000.00, 4)));

ALTER TABLE employees ADD COLUMN notes TEXT;
ALTER TABLE departments ADD COLUMN internal_rating INT DEFAULT 5;
ALTER TABLE tasks ADD COLUMN flag_overtime BOOLEAN DEFAULT FALSE;

UPDATE employees
SET salary = salary * (
    CASE
        WHEN performance_score = 5 THEN 1.12
        WHEN performance_score = 4 THEN 1.08
        WHEN performance_score = 3 THEN 1.04
        ELSE 1.00
    END
) + COALESCE(
    (SELECT SUM(CASE WHEN actual_hours > estimated_hours THEN (actual_hours - estimated_hours) * 50.00 ELSE 0 END)
     FROM tasks
     WHERE tasks.assigned_to = employees.employee_id),
    0.00
);

UPDATE tasks
SET flag_overtime = CASE
    WHEN actual_hours > (estimated_hours * 1.15) THEN TRUE
    ELSE FALSE
END
WHERE actual_hours IS NOT NULL AND estimated_hours > 0;

UPDATE projects
SET budget = budget * 0.95
WHERE status = 'COMPLETED'
  AND project_id IN (
      SELECT t.project_id
      FROM tasks t
      GROUP BY t.project_id
      HAVING SUM(t.actual_hours) < SUM(t.estimated_hours)
  );

INSERT INTO audit_logs (table_name, operation_type, old_value, new_value, impact_score)
SELECT
    'projects'::VARCHAR(100),
    'BULK_UPDATE'::VARCHAR(10),
    '{"action": "deprioritize"}'::JSONB,
    '{"action": "reallocate_budget"}'::JSONB,
    ROUND(AVG(budget) / 100000.0, 4)
FROM projects;

REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE tasks FROM PUBLIC;
REVOKE ALL ON TABLE project_members FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO app_developer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_developer;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE employees TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE tasks TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO security_admin;
GRANT SELECT, UPDATE ON TABLE employees TO security_admin;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO security_admin;