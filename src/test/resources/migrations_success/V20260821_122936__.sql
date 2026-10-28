-- ============================================================
-- 1. DATABASE CREATION (occasional new database as required)
-- ============================================================
DROP DATABASE IF EXISTS corporate_platform;
CREATE DATABASE corporate_platform;
COMMIT;

-- ============================================================
-- 2. ROLE / USER MANAGEMENT
-- ============================================================
DROP ROLE IF EXISTS platform_admin;
CREATE ROLE platform_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS platform_writer;
CREATE ROLE platform_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS platform_reader;
CREATE ROLE platform_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS platform_auditor;
CREATE ROLE platform_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ============================================================
-- 3. TABLE CLEANUP (drop children before parents, no CASCADE keyword)
-- ============================================================
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ============================================================
-- 4. TABLE CREATION
-- ============================================================
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(150) NOT NULL UNIQUE,
    department_code    CHAR(5) NOT NULL,
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id        BIGSERIAL PRIMARY KEY,
    first_name         VARCHAR(100) NOT NULL,
    last_name          VARCHAR(100) NOT NULL,
    email              VARCHAR(255) NOT NULL UNIQUE,
    hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    salary             NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id      INTEGER,
    manager_id         BIGINT,
    employment_status  VARCHAR(20) NOT NULL DEFAULT 'active'
);

CREATE TABLE projects (
    project_id         SERIAL PRIMARY KEY,
    project_name       VARCHAR(200) NOT NULL,
    project_budget     NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    start_date         DATE NOT NULL,
    end_date           DATE,
    department_id      INTEGER,
    project_status     VARCHAR(30) NOT NULL DEFAULT 'planned'
);

CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id          BIGINT NOT NULL,
    project_id           INTEGER NOT NULL,
    role_on_project      VARCHAR(100) NOT NULL DEFAULT 'contributor',
    allocated_hours      NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    assigned_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id            BIGSERIAL PRIMARY KEY,
    table_name          VARCHAR(100) NOT NULL,
    operation_type      VARCHAR(20) NOT NULL,
    changed_by          VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data            TEXT,
    new_data            TEXT
);

COMMIT;

-- ============================================================
-- 5. FOREIGN KEY / CONSTRAINT MANAGEMENT (auto commit, tables only)
-- ============================================================
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id) ON DELETE RESTRICT;

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT uq_employee_project
    UNIQUE (employee_id, project_id);

COMMIT;

-- ============================================================
-- 6. SAMPLE DATA POPULATION
-- ============================================================
INSERT INTO departments (department_name, department_code, is_active)
VALUES
    ('Engineering', 'ENG01', TRUE),
    ('Human Resources', 'HR001', TRUE),
    ('Finance', 'FIN01', TRUE),
    ('Marketing', 'MKT01', TRUE);

INSERT INTO employees (first_name, last_name, email, salary, department_id, manager_id, employment_status)
VALUES
    ('Alice', 'Johnson', 'alice.johnson@corporate.example', 95000.00, 1, NULL, 'active'),
    ('Bob', 'Smith', 'bob.smith@corporate.example', 78000.00, 1, 1, 'active'),
    ('Carla', 'Diaz', 'carla.diaz@corporate.example', 68000.00, 2, NULL, 'active'),
    ('David', 'Chen', 'david.chen@corporate.example', 72000.00, 3, NULL, 'active');

INSERT INTO projects (project_name, project_budget, start_date, end_date, department_id, project_status)
VALUES
    ('Platform Modernization', 500000.00, '2024-01-15', NULL, 1, 'in_progress'),
    ('Employee Wellness Initiative', 120000.00, '2024-03-01', '2024-12-31', 2, 'in_progress'),
    ('Q3 Financial Audit', 80000.00, '2024-07-01', '2024-09-30', 3, 'planned');

INSERT INTO employee_projects (employee_id, project_id, role_on_project, allocated_hours)
VALUES
    (1, 1, 'lead_architect', 160.00),
    (2, 1, 'developer', 140.00),
    (3, 2, 'coordinator', 100.00),
    (4, 3, 'financial_analyst', 120.00);

COMMIT;

-- ============================================================
-- 7. PERMISSION MANAGEMENT
-- ============================================================
GRANT USAGE ON SCHEMA public TO platform_admin, platform_writer, platform_reader, platform_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO platform_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO platform_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON employees TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO platform_writer;
GRANT INSERT ON audit_log TO platform_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO platform_writer;

GRANT SELECT ON departments TO platform_reader;
GRANT SELECT ON employees TO platform_reader;
GRANT SELECT ON projects TO platform_reader;
GRANT SELECT ON employee_projects TO platform_reader;
GRANT SELECT ON audit_log TO platform_reader;

GRANT SELECT ON audit_log TO platform_auditor;
GRANT INSERT ON audit_log TO platform_auditor;

REVOKE INSERT, UPDATE, DELETE ON departments FROM platform_reader;
REVOKE INSERT, UPDATE, DELETE ON employees FROM platform_reader;
REVOKE INSERT, UPDATE, DELETE ON projects FROM platform_reader;
REVOKE INSERT, UPDATE, DELETE ON employee_projects FROM platform_reader;

COMMIT;