-- =====================================================================
-- COMPLEX MIGRATION SCRIPT: SCHEMA, TABLES, ROLES AND PERMISSIONS
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. SCHEMA CREATION
-- ---------------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS company;

-- ---------------------------------------------------------------------
-- 2. DROP EXISTING TABLES (IN CORRECT DEPENDENCY ORDER, NO CASCADE)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS company.employee_projects;
DROP TABLE IF EXISTS company.salaries;
DROP TABLE IF EXISTS company.audit_log;
DROP TABLE IF EXISTS company.projects;
DROP TABLE IF EXISTS company.employees;
DROP TABLE IF EXISTS company.departments;

-- ---------------------------------------------------------------------
-- 3. DROP EXISTING ROLES / USERS BEFORE RECREATION
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_auditor;

-- ---------------------------------------------------------------------
-- 4. CREATE ROLES / USERS WITH REQUIRED PASSWORD
-- ---------------------------------------------------------------------
CREATE ROLE migration_admin WITH LOGIN CREATEDB CREATEROLE PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- 5. TABLE CREATION: DEPARTMENTS
-- ---------------------------------------------------------------------
CREATE TABLE company.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL UNIQUE,
    department_location VARCHAR(150),
    created_at          TIMESTAMP NOT NULL DEFAULT now(),
    updated_at          TIMESTAMP NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------
-- 6. TABLE CREATION: EMPLOYEES
-- ---------------------------------------------------------------------
CREATE TABLE company.employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    email           VARCHAR(150) NOT NULL UNIQUE,
    phone_number    VARCHAR(30),
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id   INTEGER,
    manager_id      INTEGER,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------
-- 7. TABLE CREATION: PROJECTS
-- ---------------------------------------------------------------------
CREATE TABLE company.projects (
    project_id      SERIAL PRIMARY KEY,
    project_name    VARCHAR(150) NOT NULL,
    description     TEXT,
    start_date      DATE NOT NULL,
    end_date        DATE,
    budget          NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_id   INTEGER,
    created_at      TIMESTAMP NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------
-- 8. TABLE CREATION: EMPLOYEE_PROJECTS (JUNCTION TABLE)
-- ---------------------------------------------------------------------
CREATE TABLE company.employee_projects (
    employee_id     INTEGER NOT NULL,
    project_id      INTEGER NOT NULL,
    role_in_project VARCHAR(100),
    assigned_at     TIMESTAMP NOT NULL DEFAULT now(),
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id)
);

-- ---------------------------------------------------------------------
-- 9. TABLE CREATION: SALARIES
-- ---------------------------------------------------------------------
CREATE TABLE company.salaries (
    salary_id       SERIAL PRIMARY KEY,
    employee_id     INTEGER NOT NULL,
    salary_amount   NUMERIC(12,2) NOT NULL,
    currency        CHAR(3) NOT NULL DEFAULT 'USD',
    effective_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at      TIMESTAMP NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------
-- 10. TABLE CREATION: AUDIT_LOG
-- ---------------------------------------------------------------------
CREATE TABLE company.audit_log (
    log_id      BIGSERIAL PRIMARY KEY,
    table_name  VARCHAR(100) NOT NULL,
    operation   VARCHAR(20) NOT NULL,
    changed_by  VARCHAR(100) NOT NULL DEFAULT current_user,
    changed_at  TIMESTAMP NOT NULL DEFAULT now(),
    old_data    TEXT,
    new_data    TEXT
);

-- ---------------------------------------------------------------------
-- 11. FOREIGN KEY CONSTRAINTS (AUTOCOMMIT, NON-VIEW TABLES)
-- ---------------------------------------------------------------------
ALTER TABLE company.employees DROP CONSTRAINT IF EXISTS fk_employees_department;
ALTER TABLE company.employees ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES company.departments (department_id);

ALTER TABLE company.employees DROP CONSTRAINT IF EXISTS fk_employees_manager;
ALTER TABLE company.employees ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES company.employees (employee_id);

ALTER TABLE company.projects DROP CONSTRAINT IF EXISTS fk_projects_department;
ALTER TABLE company.projects ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES company.departments (department_id);

ALTER TABLE company.employee_projects DROP CONSTRAINT IF EXISTS fk_employee_projects_employee;
ALTER TABLE company.employee_projects ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES company.employees (employee_id);

ALTER TABLE company.employee_projects DROP CONSTRAINT IF EXISTS fk_employee_projects_project;
ALTER TABLE company.employee_projects ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES company.projects (project_id);

ALTER TABLE company.salaries DROP CONSTRAINT IF EXISTS fk_salaries_employee;
ALTER TABLE company.salaries ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id) REFERENCES company.employees (employee_id);

-- ---------------------------------------------------------------------
-- 12. INDEXES FOR PERFORMANCE OPTIMIZATION
-- ---------------------------------------------------------------------
DROP INDEX IF EXISTS company.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON company.employees (department_id);

DROP INDEX IF EXISTS company.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON company.employees (manager_id);

DROP INDEX IF EXISTS company.idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON company.projects (department_id);

DROP INDEX IF EXISTS company.idx_salaries_employee_id;
CREATE INDEX idx_salaries_employee_id ON company.salaries (employee_id);

DROP INDEX IF EXISTS company.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON company.audit_log (table_name);

DROP INDEX IF EXISTS company.idx_employees_email;
CREATE INDEX idx_employees_email ON company.employees (email);

-- ---------------------------------------------------------------------
-- 13. GRANT SCHEMA USAGE TO ALL ROLES
-- ---------------------------------------------------------------------
GRANT USAGE ON SCHEMA company TO migration_admin;
GRANT USAGE ON SCHEMA company TO app_readonly;
GRANT USAGE ON SCHEMA company TO app_readwrite;
GRANT USAGE ON SCHEMA company TO app_auditor;

-- ---------------------------------------------------------------------
-- 14. GRANT FULL PRIVILEGES TO MIGRATION ADMIN
-- ---------------------------------------------------------------------
GRANT ALL PRIVILEGES ON SCHEMA company TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA company TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA company TO migration_admin;

-- ---------------------------------------------------------------------
-- 15. GRANT READ-ONLY PRIVILEGES TO APP_READONLY
-- ---------------------------------------------------------------------
GRANT SELECT ON ALL TABLES IN SCHEMA company TO app_readonly;

-- ---------------------------------------------------------------------
-- 16. GRANT READ-WRITE PRIVILEGES TO APP_READWRITE
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON company.departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON company.employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON company.projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON company.employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON company.salaries TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA company TO app_readwrite;

-- ---------------------------------------------------------------------
-- 17. GRANT AUDITOR ROLE ACCESS TO AUDIT LOG ONLY
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT ON company.audit_log TO app_auditor;
GRANT USAGE, SELECT ON company.audit_log_log_id_seq TO app_auditor;

-- ---------------------------------------------------------------------
-- 18. REVOKE UNNECESSARY PRIVILEGES FOR SECURITY HARDENING
-- ---------------------------------------------------------------------
REVOKE ALL ON company.audit_log FROM app_readwrite;
REVOKE ALL ON company.salaries FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON company.departments FROM app_auditor;

-- ---------------------------------------------------------------------
-- 19. FINAL SANITY GRANTS FOR DEFAULT PUBLIC ROLE RESTRICTION
-- ---------------------------------------------------------------------
REVOKE ALL ON SCHEMA company FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA company FROM PUBLIC;