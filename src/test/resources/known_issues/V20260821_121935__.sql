-- =========================================================
-- SECTION 1: ROLE / USER MANAGEMENT
-- =========================================================

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_reader;
CREATE ROLE hr_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- =========================================================
-- SECTION 2: DEDICATED DATABASE FOR THIS MIGRATION DOMAIN
-- =========================================================

DROP DATABASE IF EXISTS corporate_hr_db;
CREATE DATABASE corporate_hr_db OWNER hr_admin;

DROP DATABASE IF EXISTS corporate_analytics_db;
CREATE DATABASE corporate_analytics_db OWNER hr_admin;

COMMIT;

-- =========================================================
-- SECTION 3: SCHEMA SETUP (idempotent, no cascade drop used)
-- =========================================================

CREATE SCHEMA IF NOT EXISTS corporate;

COMMIT;

-- =========================================================
-- SECTION 4: DROP EXISTING TABLES (reverse dependency order)
-- =========================================================

DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.audit_log;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;

COMMIT;

-- =========================================================
-- SECTION 5: TABLE CREATION
-- =========================================================

CREATE TABLE corporate.departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(150) NOT NULL UNIQUE,
    department_code    CHAR(5) NOT NULL,
    location            VARCHAR(200),
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE corporate.employees (
    employee_id     BIGSERIAL PRIMARY KEY,
    first_name       VARCHAR(100) NOT NULL,
    last_name        VARCHAR(100) NOT NULL,
    email             VARCHAR(255) NOT NULL UNIQUE,
    hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    salary            NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id     INTEGER REFERENCES corporate.departments(department_id),
    manager_id        BIGINT,
    is_remote         BOOLEAN NOT NULL DEFAULT FALSE,
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_manager FOREIGN KEY (manager_id) REFERENCES corporate.employees(employee_id)
);

CREATE TABLE corporate.projects (
    project_id       SERIAL PRIMARY KEY,
    project_name      VARCHAR(200) NOT NULL,
    start_date        DATE NOT NULL,
    end_date          DATE,
    budget            NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_id      INTEGER REFERENCES corporate.departments(department_id),
    status             VARCHAR(50) NOT NULL DEFAULT 'PLANNED'
);

CREATE TABLE corporate.employee_projects (
    employee_id       BIGINT NOT NULL REFERENCES corporate.employees(employee_id),
    project_id         INTEGER NOT NULL REFERENCES corporate.projects(project_id),
    role_in_project     VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    hours_allocated     NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corporate.audit_log (
    audit_id       BIGSERIAL PRIMARY KEY,
    table_name       VARCHAR(100) NOT NULL,
    operation         VARCHAR(20) NOT NULL,
    changed_by        VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data           TEXT,
    new_data           TEXT
);

COMMIT;

-- =========================================================
-- SECTION 6: INDEXES
-- =========================================================

CREATE INDEX idx_employees_department_id ON corporate.employees(department_id);
CREATE INDEX idx_employees_manager_id ON corporate.employees(manager_id);
CREATE INDEX idx_projects_department_id ON corporate.projects(department_id);
CREATE INDEX idx_employee_projects_project_id ON corporate.employee_projects(project_id);
CREATE INDEX idx_audit_log_table_name ON corporate.audit_log(table_name);
CREATE INDEX idx_employees_email ON corporate.employees(email);

COMMIT;

-- =========================================================
-- SECTION 7: ADDITIONAL COLUMN VIA AUTOCOMMIT ALTER TABLE
-- =========================================================

ALTER TABLE corporate.employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE corporate.employees ADD COLUMN emergency_contact VARCHAR(150);
ALTER TABLE corporate.projects ADD COLUMN priority_level INTEGER NOT NULL DEFAULT 1;

COMMIT;

-- =========================================================
-- SECTION 8: PERMISSIONS AND PRIVILEGES
-- =========================================================

GRANT CONNECT ON DATABASE corporate_hr_db TO hr_admin, hr_writer, hr_reader, hr_auditor;

GRANT USAGE ON SCHEMA corporate TO hr_admin, hr_writer, hr_reader, hr_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON corporate.employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON corporate.projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON corporate.employee_projects TO hr_writer;
GRANT SELECT, INSERT ON corporate.audit_log TO hr_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate TO hr_reader;

GRANT SELECT ON corporate.audit_log TO hr_auditor;
GRANT SELECT ON corporate.employees TO hr_auditor;

REVOKE DELETE ON corporate.audit_log FROM hr_writer;
REVOKE UPDATE ON corporate.audit_log FROM hr_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO hr_writer, hr_admin;

COMMIT;

-- =========================================================
-- SECTION 9: SAMPLE DATA POPULATION
-- =========================================================

INSERT INTO corporate.departments (department_name, department_code, location) VALUES
('Human Resources', 'HR001', 'Building A'),
('Engineering', 'ENG01', 'Building B'),
('Sales', 'SAL01', 'Building C'),
('Finance', 'FIN01', 'Building A');

INSERT INTO corporate.employees (first_name, last_name, email, salary, department_id, is_remote) VALUES
('Alice', 'Johnson', 'alice.johnson@corporate.example', 95000.00, 1, FALSE),
('Bob', 'Smith', 'bob.smith@corporate.example', 105000.00, 2, TRUE),
('Carol', 'Williams', 'carol.williams@corporate.example', 88000.00, 3, FALSE),
('David', 'Brown', 'david.brown@corporate.example', 120000.00, 2, TRUE),
('Eva', 'Davis', 'eva.davis@corporate.example', 99000.00, 4, FALSE);

INSERT INTO corporate.projects (project_name, start_date, end_date, budget, department_id, status) VALUES
('Payroll Overhaul', '2024-01-01', '2024-06-30', 250000.00, 1, 'IN_PROGRESS'),
('Platform Migration', '2024-02-15', NULL, 500000.00, 2, 'IN_PROGRESS'),
('Sales Expansion', '2024-03-01', '2024-12-31', 175000.00, 3, 'PLANNED');

INSERT INTO corporate.employee_projects (employee_id, project_id, role_in_project, hours_allocated) VALUES
(1, 1, 'LEAD', 120.50),
(2, 2, 'ARCHITECT', 200.00),
(3, 3, 'CONTRIBUTOR', 80.00),
(4, 2, 'CONTRIBUTOR', 150.00);

INSERT INTO corporate.audit_log (table_name, operation, old_data, new_data) VALUES
('employees', 'INSERT', NULL, 'Initial seed data load'),
('projects', 'INSERT', NULL, 'Initial seed data load');

COMMIT;