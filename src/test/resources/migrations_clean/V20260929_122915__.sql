DROP VIEW IF EXISTS employee_financial_summary;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salary_history;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS vendors;

DROP SEQUENCE IF EXISTS milestones_seq;
DROP SEQUENCE IF EXISTS employee_projects_seq;
DROP SEQUENCE IF EXISTS salary_history_seq;
DROP SEQUENCE IF EXISTS audit_logs_seq;
DROP SEQUENCE IF EXISTS employees_seq;
DROP SEQUENCE IF EXISTS projects_seq;
DROP SEQUENCE IF EXISTS departments_seq;
DROP SEQUENCE IF EXISTS vendors_seq;

DROP USER IF EXISTS app_dev_user;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_audit_user;

CREATE USER app_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE departments_seq START WITH 100 INCREMENT BY 10;
CREATE SEQUENCE employees_seq START WITH 1000 INCREMENT BY 1;
CREATE SEQUENCE projects_seq START WITH 500 INCREMENT BY 5;
CREATE SEQUENCE salary_history_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE audit_logs_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE vendors_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE milestones_seq START WITH 1 INCREMENT BY 1;

CREATE TABLE departments (
    department_id INTEGER DEFAULT nextval('departments_seq') PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER DEFAULT nextval('employees_seq') PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    commission_pct NUMERIC(4, 2) DEFAULT 0.00,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    manager_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    employee_metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER DEFAULT nextval('projects_seq') PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(20) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    project_metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    role VARCHAR(100) DEFAULT 'Contributor',
    hours_allocated NUMERIC(5, 2) DEFAULT 40.00,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salary_history (
    history_id INTEGER DEFAULT nextval('salary_history_seq') PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE CASCADE,
    previous_salary NUMERIC(12, 2) NOT NULL,
    new_salary NUMERIC(12, 2) NOT NULL,
    change_reason VARCHAR(255),
    approved_by VARCHAR(100),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id INTEGER DEFAULT nextval('audit_logs_seq') PRIMARY KEY,
    target_table VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE vendors (
    vendor_id INT DEFAULT nextval('vendors_seq') PRIMARY KEY,
    vendor_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255)
);

CREATE TABLE project_milestones (
    milestone_id INT DEFAULT nextval('milestones_seq') PRIMARY KEY,
    project_id INT REFERENCES projects(project_id) ON DELETE CASCADE,
    milestone_name VARCHAR(150) NOT NULL,
    target_date DATE NOT NULL,
    achieved_date DATE,
    deliverables TEXT,
    status VARCHAR(50) DEFAULT 'PENDING'
);

ALTER TABLE departments ADD COLUMN description TEXT DEFAULT 'No description available';
ALTER TABLE projects ADD COLUMN primary_vendor_id INTEGER;
ALTER TABLE projects ADD CONSTRAINT fk_projects_vendors FOREIGN KEY (primary_vendor_id) REFERENCES vendors(vendor_id) ON DELETE CASCADE;

INSERT INTO departments (department_name, department_code, budget, location) VALUES
('Executive Office', 'EXEC', 1500000.00 + (10000 * 5), 'Building A, Suite 500'),
('Human Resources', 'HR', 450000.00 - 15000.25, 'Building A, Suite 102'),
('Research and Development', 'RND', 4500000.00 + (250000 * 3.5), 'Building B, Lab 1'),
('Information Technology', 'IT', 2500000.00, 'Building B, Server Room'),
('Sales and Marketing', 'SALES', 3000000.00 * 1.15, 'Building C, Suite 200'),
('Customer Support', 'SUPPORT', 800000.00 / 1.1, 'Building C, Suite 100');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, commission_pct, department_id, employee_metadata) VALUES
('John', 'Doe', 'john.doe@company.corp', '555-0100', '2015-03-12', 'Chief Executive Officer', 285000.00, 0.15, 100, '{"tags": ["executive", "founder"], "languages": ["English", "German"]}'),
('Jane', 'Smith', 'jane.smith@company.corp', '555-0101', '2016-06-01', 'VP of Human Resources', 145000.00, 0.00, 110, '{"tags": ["hr", "management"]}'),
('Alice', 'Johnson', 'alice.johnson@company.corp', '555-0102', '2018-01-15', 'Principal Software Architect', 195000.00, 0.05, 120, '{"tech_stack": ["PostgreSQL", "Go", "Rust"], "years_xp": 12}'),
('Bob', 'Miller', 'bob.miller@company.corp', '555-0103', '2019-04-20', 'Senior DevOps Engineer', 160000.00, 0.00, 130, '{"tech_stack": ["AWS", "Kubernetes", "Terraform"]}'),
('Charlie', 'Brown', 'charlie.brown@company.corp', '555-0104', '2020-11-01', 'Senior Sales Director', 120000.00, 0.25, 140, '{"region": "North America"}'),
('Diana', 'Prince', 'diana.prince@company.corp', '555-0105', '2021-02-15', 'Support Manager', 95000.00, 0.00, 150, '{"shifts": ["morning", "afternoon"]}');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, job_title, salary, commission_pct, department_id, manager_id, employee_metadata) VALUES
('Evan', 'Wright', 'evan.wright@company.corp', '555-0106', '2021-08-01', 'Software Engineer II', 115000.00, 0.00, 120, 1002, '{"tech_stack": ["React", "TypeScript", "Node.js"]}'),
('Fiona', 'Gallagher', 'fiona.gallagher@company.corp', '555-0107', '2022-03-10', 'Junior Developer', 85000.00, 0.00, 120, 1002, '{"tech_stack": ["Python", "Django"]}'),
('George', 'Clooney', 'george.clooney@company.corp', '555-0108', '2020-05-15', 'Sales Representative', 70000.00, 0.35, 140, 1004, '{"region": "East Coast"}'),
('Hannah', 'Abbott', 'hannah.abbott@company.corp', '555-0109', '2022-09-01', 'Support Specialist', 55000.00, 0.00, 150, 1005, '{"shifts": ["night"]}');

INSERT INTO vendors (vendor_name, contact_email) VALUES
('Global Cloud Solutions Inc.', 'contact@globalcloud.com'),
('Data Systems Corp.', 'info@datasystems.net');

INSERT INTO projects (project_name, project_code, budget, start_date, end_date, status, project_metadata, primary_vendor_id) VALUES
('Enterprise Cloud Migration', 'PRJ-CLOUD-01', 750000.00, '2023-01-01', '2024-06-30', 'IN_PROGRESS', '{"priority": "HIGH", "owner": "IT"}', 1),
('NextGen Core Database', 'PRJ-DB-02', 1200000.00, '2023-03-15', '2024-12-31', 'IN_PROGRESS', '{"priority": "CRITICAL", "owner": "RND"}', 2),
('Global Sales Expansion', 'PRJ-SALES-03', 450000.00, '2023-06-01', '2024-03-31', 'IN_PROGRESS', '{"priority": "MEDIUM", "owner": "Sales"}', NULL),
('Customer Portal Redesign', 'PRJ-PORTAL-04', 250000.00, '2023-09-01', '2024-05-15', 'PLANNING', '{"priority": "LOW", "owner": "Support"}', NULL);

INSERT INTO employee_projects (employee_id, project_id, role, hours_allocated) VALUES
(1002, 500, 'Lead Architect', 20.00),
(1002, 505, 'Database Administrator', 20.00),
(1003, 500, 'DevOps Lead', 40.00),
(1004, 510, 'Sponsor', 10.00),
(1006, 500, 'Frontend Developer', 35.00),
(1006, 515, 'UI Consultant', 5.00),
(1007, 505, 'Backend Developer', 40.00),
(1008, 510, 'Campaign Lead', 40.00);

INSERT INTO salary_history (employee_id, previous_salary, new_salary, change_reason, approved_by) VALUES
(1002, 180000.00, 195000.00, 'Annual Performance Review', 'John Doe'),
(1003, 150000.00, 160000.00, 'Market Adjustment', 'Jane Smith'),
(1006, 110000.00, 115000.00, 'Promotion to SE II', 'Alice Johnson');

INSERT INTO audit_logs (target_table, operation, record_id, old_values, new_values, performed_by) VALUES
('employees', 'UPDATE', 1002, '{"salary": 180000.00}', '{"salary": 195000.00}', 'app_dev_user'),
('employees', 'UPDATE', 1003, '{"salary": 150000.00}', '{"salary": 160000.00}', 'app_dev_user'),
('employees', 'UPDATE', 1006, '{"salary": 110000.00}', '{"salary": 115000.00}', 'app_dev_user');

INSERT INTO project_milestones (project_id, milestone_name, target_date, deliverables, status) VALUES
(500, 'Phase 1: Environment Setup', '2023-04-01', 'Cloud landing zone, IAM policies, and VPC configuration.', 'COMPLETED'),
(500, 'Phase 2: Migration Execution', '2023-12-15', 'Migrate primary workloads and legacy application backends.', 'COMPLETED'),
(500, 'Phase 3: Validation and Handover', '2024-06-30', 'Performance testing, security sign-off, and knowledge transfer.', 'PENDING'),
(505, 'Database Design Phase', '2023-06-30', 'Schema definitions, normalization mapping, and index strategies.', 'COMPLETED'),
(505, 'Migration Simulation', '2024-02-15', 'Test dry-run on staging database with production data copy.', 'COMPLETED'),
(505, 'Production Go-Live', '2024-12-31', 'Final switchover, fallback procedures validation.', 'PENDING');

CREATE VIEW employee_financial_summary AS
WITH RECURSIVE employee_hierarchy AS (
    SELECT
        employee_id,
        first_name,
        last_name,
        manager_id,
        1 AS organization_level,
        ARRAY[employee_id] AS path_info
    FROM
        employees
    WHERE
        manager_id IS NULL
    UNION ALL
    SELECT
        e.employee_id,
        e.first_name,
        e.last_name,
        e.manager_id,
        eh.organization_level + 1,
        eh.path_info || e.employee_id
    FROM
        employees e
    INNER JOIN
        employee_hierarchy eh ON e.manager_id = eh.employee_id
),
project_aggregates AS (
    SELECT
        ep.employee_id,
        COUNT(ep.project_id) AS total_projects,
        SUM(ep.hours_allocated) AS total_allocated_hours,
        COALESCE(SUM(p.budget * (ep.hours_allocated / 40.0)), 0.0) AS dynamic_project_budget_share
    FROM
        employee_projects ep
    JOIN
        projects p ON ep.project_id = p.project_id
    GROUP BY
        ep.employee_id
)
SELECT
    eh.employee_id,
    eh.first_name,
    eh.last_name,
    eh.organization_level,
    array_to_string(eh.path_info, ' -> ') AS reporting_line,
    d.department_name,
    e.salary AS base_salary,
    e.commission_pct,
    (e.salary * (1 + COALESCE(e.commission_pct, 0.00))) AS total_estimated_compensation,
    COALESCE(pa.total_projects, 0) AS project_count,
    COALESCE(pa.total_allocated_hours, 0.00) AS weekly_allocated_hours,
    COALESCE(pa.dynamic_project_budget_share, 0.00) AS allocated_budget_impact
FROM
    employee_hierarchy eh
JOIN
    employees e ON eh.employee_id = e.employee_id
LEFT JOIN
    departments d ON e.department_id = d.department_id
LEFT JOIN
    project_aggregates pa ON e.employee_id = pa.employee_id;

UPDATE departments
SET budget = budget * 1.05
WHERE department_id IN (
    SELECT department_id
    FROM employees
    GROUP BY department_id
    HAVING COUNT(employee_id) >= 2
);

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_dev_user;
GRANT USAGE ON SCHEMA public TO app_read_user;
GRANT USAGE ON SCHEMA public TO app_audit_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE vendors TO app_dev_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_milestones TO app_dev_user;
GRANT SELECT, INSERT, UPDATE ON TABLE salary_history TO app_dev_user;
GRANT SELECT ON TABLE audit_logs TO app_dev_user;
GRANT SELECT ON TABLE employee_financial_summary TO app_dev_user;

GRANT SELECT ON TABLE departments TO app_read_user;
GRANT SELECT ON TABLE employees TO app_read_user;
GRANT SELECT ON TABLE projects TO app_read_user;
GRANT SELECT ON TABLE employee_projects TO app_read_user;
GRANT SELECT ON TABLE vendors TO app_read_user;
GRANT SELECT ON TABLE project_milestones TO app_read_user;
GRANT SELECT ON TABLE employee_financial_summary TO app_read_user;

GRANT SELECT, INSERT ON TABLE audit_logs TO app_audit_user;
GRANT SELECT ON TABLE salary_history TO app_audit_user;

GRANT USAGE, SELECT ON SEQUENCE departments_seq TO app_dev_user;
GRANT USAGE, SELECT ON SEQUENCE employees_seq TO app_dev_user;
GRANT USAGE, SELECT ON SEQUENCE projects_seq TO app_dev_user;
GRANT USAGE, SELECT ON SEQUENCE salary_history_seq TO app_dev_user;
GRANT USAGE, SELECT ON SEQUENCE vendors_seq TO app_dev_user;
GRANT USAGE, SELECT ON SEQUENCE milestones_seq TO app_dev_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_seq TO app_audit_user;