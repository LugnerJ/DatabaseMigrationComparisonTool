-- ============================================================
-- MIGRATION SCRIPT: Corporate HR & Project Management Schema
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (CHILD -> PARENT ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id     BIGSERIAL PRIMARY KEY,
    department_name   VARCHAR(150) NOT NULL UNIQUE,
    department_code   CHAR(10) NOT NULL,
    location          VARCHAR(255),
    established_date  DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active          BOOLEAN NOT NULL DEFAULT TRUE,
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id        BIGSERIAL PRIMARY KEY,
    project_name      VARCHAR(200) NOT NULL,
    project_budget     NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    start_date         DATE NOT NULL,
    end_date           DATE,
    department_id      BIGINT NOT NULL,
    status              VARCHAR(30) NOT NULL DEFAULT 'planned'
                         CHECK (status IN ('planned','active','completed','cancelled')),
    created_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id        BIGSERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id       BIGINT,
    manager_id           BIGINT,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_project_id  BIGSERIAL PRIMARY KEY,
    employee_id           BIGINT NOT NULL,
    project_id             BIGINT NOT NULL,
    role_on_project         VARCHAR(100) NOT NULL DEFAULT 'contributor',
    allocation_percentage    SMALLINT NOT NULL DEFAULT 100
                             CHECK (allocation_percentage BETWEEN 1 AND 100),
    assigned_at               TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id       BIGSERIAL PRIMARY KEY,
    table_name      VARCHAR(100) NOT NULL,
    operation_type   VARCHAR(20) NOT NULL
                      CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by         VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data              TEXT,
    new_data              TEXT
);

-- ------------------------------------------------------------
-- SECTION 4: FOREIGN KEY CONSTRAINTS (ALTER TABLE, AUTOCOMMIT)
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

-- ------------------------------------------------------------
-- SECTION 5: INDEXES
-- ------------------------------------------------------------

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

DROP INDEX IF EXISTS idx_audit_log_changed_at;
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

-- ------------------------------------------------------------
-- SECTION 6: SCHEMA USAGE GRANTS
-- ------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

-- ------------------------------------------------------------
-- SECTION 7: TABLE-LEVEL PRIVILEGES
-- ------------------------------------------------------------

GRANT ALL PRIVILEGES ON departments, projects, employees, employee_projects, audit_log TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- ------------------------------------------------------------
-- SECTION 8: SEQUENCE PRIVILEGES
-- ------------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

-- ------------------------------------------------------------
-- SECTION 9: REVOKE UNNECESSARY PRIVILEGES FOR SAFETY
-- ------------------------------------------------------------

REVOKE DELETE ON audit_log FROM app_writer;
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- ============================================================
-- END OF MIGRATION SCRIPT
-- ============================================================