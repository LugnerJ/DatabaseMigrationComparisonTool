-- ============================================================
-- COMPLEX MIGRATION SCRIPT: HR / ANALYTICS PLATFORM
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0: Create a fresh dedicated database for this platform
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS analytics_platform;
CREATE DATABASE analytics_platform;

COMMIT;

-- ------------------------------------------------------------
-- STEP 1: Recreate application roles/users with fixed password
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_app;
CREATE ROLE hr_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- STEP 2: Drop existing tables (children first) to allow re-run
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

COMMIT;

-- ------------------------------------------------------------
-- STEP 3: Create base reference table - departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL,
    department_code      VARCHAR(20) NOT NULL,
    location_city         VARCHAR(100),
    location_country      VARCHAR(100),
    annual_budget         NUMERIC(16,2) DEFAULT 0,
    is_active             BOOLEAN DEFAULT TRUE,
    created_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 4: Create projects table
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name          VARCHAR(150) NOT NULL,
    project_description   TEXT,
    department_id         INTEGER,
    start_date            DATE NOT NULL,
    end_date              DATE,
    project_status        VARCHAR(50) DEFAULT 'PLANNED',
    budget_allocated       NUMERIC(16,2) DEFAULT 0,
    created_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: Create employees table
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name             VARCHAR(80) NOT NULL,
    last_name              VARCHAR(80) NOT NULL,
    email_address          VARCHAR(200) NOT NULL,
    phone_number           VARCHAR(30),
    hire_date              DATE NOT NULL,
    job_title               VARCHAR(120),
    department_id          INTEGER,
    manager_id             INTEGER,
    employment_status      VARCHAR(30) DEFAULT 'ACTIVE',
    date_of_birth           DATE,
    created_at             TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at             TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: Create junction table employee_projects (many-to-many)
-- ------------------------------------------------------------
CREATE TABLE employee_projects (
    assignment_id          SERIAL PRIMARY KEY,
    employee_id             INTEGER NOT NULL,
    project_id              INTEGER NOT NULL,
    role_on_project          VARCHAR(100),
    allocation_percentage    NUMERIC(5,2) DEFAULT 100.00,
    assigned_date            DATE DEFAULT CURRENT_DATE,
    unassigned_date          DATE
);

-- ------------------------------------------------------------
-- STEP 7: Create salaries table (sensitive data)
-- ------------------------------------------------------------
CREATE TABLE salaries (
    salary_id               SERIAL PRIMARY KEY,
    employee_id              INTEGER NOT NULL,
    base_salary               NUMERIC(14,2) NOT NULL,
    bonus_amount               NUMERIC(14,2) DEFAULT 0,
    currency_code               VARCHAR(10) DEFAULT 'USD',
    effective_from                DATE NOT NULL,
    effective_to                  DATE,
    created_at                    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 8: Create audit_log table
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id                 SERIAL PRIMARY KEY,
    table_name                VARCHAR(100) NOT NULL,
    operation_type              VARCHAR(20) NOT NULL,
    record_id                    INTEGER,
    changed_by                    VARCHAR(100),
    change_timestamp              TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_data                      TEXT,
    new_data                      TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- STEP 9: Add foreign key relationships (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------
ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

COMMIT;

-- ------------------------------------------------------------
-- STEP 10: Insert sample seed data
-- ------------------------------------------------------------
INSERT INTO departments (department_name, department_code, location_city, location_country, annual_budget)
VALUES
    ('Engineering', 'ENG', 'Berlin', 'Germany', 5000000.00),
    ('Human Resources', 'HR', 'Vienna', 'Austria', 1200000.00),
    ('Finance', 'FIN', 'Zurich', 'Switzerland', 2200000.00),
    ('Sales', 'SLS', 'Munich', 'Germany', 3000000.00);

INSERT INTO projects (project_name, project_description, department_id, start_date, project_status, budget_allocated)
VALUES
    ('Platform Migration', 'Migrate legacy systems to cloud', 1, '2024-01-15', 'IN_PROGRESS', 750000.00),
    ('Employee Portal Revamp', 'Redesign internal HR portal', 2, '2024-03-01', 'PLANNED', 150000.00),
    ('Q3 Financial Audit', 'Internal financial audit process', 3, '2024-07-01', 'PLANNED', 90000.00);

INSERT INTO employees (first_name, last_name, email_address, hire_date, job_title, department_id)
VALUES
    ('Anna', 'Keller', 'anna.keller@example.com', '2019-04-12', 'Senior Engineer', 1),
    ('Marco', 'Fischer', 'marco.fischer@example.com', '2020-06-01', 'HR Specialist', 2),
    ('Lena', 'Weber', 'lena.weber@example.com', '2018-11-23', 'Finance Analyst', 3),
    ('Tomas', 'Novak', 'tomas.novak@example.com', '2021-02-17', 'Sales Executive', 4);

INSERT INTO employee_projects (employee_id, project_id, role_on_project, allocation_percentage)
VALUES
    (1, 1, 'Lead Developer', 80.00),
    (2, 2, 'Coordinator', 50.00),
    (3, 3, 'Auditor', 100.00);

INSERT INTO salaries (employee_id, base_salary, bonus_amount, effective_from)
VALUES
    (1, 85000.00, 5000.00, '2023-01-01'),
    (2, 62000.00, 2000.00, '2023-01-01'),
    (3, 71000.00, 3000.00, '2023-01-01'),
    (4, 58000.00, 1500.00, '2023-01-01');

COMMIT;

-- ------------------------------------------------------------
-- STEP 11: Grant / revoke privileges to roles
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE analytics_platform TO hr_admin, hr_readonly, hr_app, hr_auditor;

GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects, salaries, audit_log TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT SELECT ON departments, employees, projects, employee_projects TO hr_readonly;
REVOKE ALL ON salaries FROM hr_readonly;

GRANT SELECT, INSERT, UPDATE ON employees, departments, projects, employee_projects TO hr_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_app;
REVOKE DELETE ON employees, departments, projects, employee_projects FROM hr_app;
REVOKE ALL ON salaries FROM hr_app;

GRANT SELECT ON audit_log TO hr_auditor;
GRANT INSERT ON audit_log TO hr_app;
GRANT INSERT ON audit_log TO hr_admin;

COMMIT;

-- ------------------------------------------------------------
-- STEP 12: Final audit log entries recording migration actions
-- ------------------------------------------------------------
INSERT INTO audit_log (table_name, operation_type, record_id, changed_by, old_data, new_data)
VALUES
    ('departments', 'BULK_INSERT', NULL, 'migration_script', NULL, 'Initial seed of departments table'),
    ('employees', 'BULK_INSERT', NULL, 'migration_script', NULL, 'Initial seed of employees table'),
    ('projects', 'BULK_INSERT', NULL, 'migration_script', NULL, 'Initial seed of projects table'),
    ('salaries', 'BULK_INSERT', NULL, 'migration_script', NULL, 'Initial seed of salaries table');

COMMIT;