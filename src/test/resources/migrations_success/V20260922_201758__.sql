-- ============================================================
-- COMPLEX MIGRATION: HR MANAGEMENT SYSTEM
-- Creates roles, schema, tables, indexes and permissions
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: DROP AND RECREATE ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_reader;
CREATE ROLE hr_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_auditor;
CREATE ROLE hr_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 2: DROP AND RECREATE SCHEMA
-- ------------------------------------------------------------
DROP SCHEMA IF EXISTS hr CASCADE;
CREATE SCHEMA hr;

-- ------------------------------------------------------------
-- STEP 3: DROP AND RECREATE TABLE: DEPARTMENTS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.departments CASCADE;
CREATE TABLE hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location VARCHAR(200),
    budget_allocated NUMERIC(14,2) DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 4: DROP AND RECREATE TABLE: EMPLOYEES
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.employees CASCADE;
CREATE TABLE hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150),
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id INTEGER REFERENCES hr.departments (department_id),
    manager_id INTEGER REFERENCES hr.employees (employee_id),
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 5: DROP AND RECREATE TABLE: PROJECTS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.projects CASCADE;
CREATE TABLE hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0,
    department_id INTEGER REFERENCES hr.departments (department_id),
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 6: DROP AND RECREATE TABLE: EMPLOYEE_PROJECTS (JUNCTION)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.employee_projects CASCADE;
CREATE TABLE hr.employee_projects (
    employee_id INTEGER NOT NULL REFERENCES hr.employees (employee_id),
    project_id INTEGER NOT NULL REFERENCES hr.projects (project_id),
    project_role VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- STEP 7: DROP AND RECREATE TABLE: SALARY_HISTORY
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.salary_history CASCADE;
CREATE TABLE hr.salary_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES hr.employees (employee_id),
    old_salary NUMERIC(12,2),
    new_salary NUMERIC(12,2),
    change_reason VARCHAR(255),
    changed_by VARCHAR(150),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- STEP 8: DROP AND RECREATE TABLE: AUDIT_LOG
-- ------------------------------------------------------------
DROP TABLE IF EXISTS hr.audit_log CASCADE;
CREATE TABLE hr.audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ------------------------------------------------------------
-- STEP 9: CREATE INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------
DROP INDEX IF EXISTS hr.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON hr.employees (department_id);

DROP INDEX IF EXISTS hr.idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON hr.employees (manager_id);

DROP INDEX IF EXISTS hr.idx_employees_email;
CREATE INDEX idx_employees_email ON hr.employees (email);

DROP INDEX IF EXISTS hr.idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON hr.projects (department_id);

DROP INDEX IF EXISTS hr.idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON hr.employee_projects (project_id);

DROP INDEX IF EXISTS hr.idx_salary_history_employee_id;
CREATE INDEX idx_salary_history_employee_id ON hr.salary_history (employee_id);

DROP INDEX IF EXISTS hr.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON hr.audit_log (table_name);

-- ------------------------------------------------------------
-- STEP 10: SET TABLE OWNERSHIP
-- ------------------------------------------------------------
ALTER TABLE hr.departments OWNER TO hr_admin;
ALTER TABLE hr.employees OWNER TO hr_admin;
ALTER TABLE hr.projects OWNER TO hr_admin;
ALTER TABLE hr.employee_projects OWNER TO hr_admin;
ALTER TABLE hr.salary_history OWNER TO hr_admin;
ALTER TABLE hr.audit_log OWNER TO hr_admin;

-- ------------------------------------------------------------
-- STEP 11: SCHEMA LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA hr TO hr_admin, hr_writer, hr_reader, hr_auditor;

-- ------------------------------------------------------------
-- STEP 12: TABLE LEVEL PERMISSIONS - ADMIN
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr TO hr_admin;

-- ------------------------------------------------------------
-- STEP 13: TABLE LEVEL PERMISSIONS - WRITER
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON hr.employee_projects TO hr_writer;
GRANT SELECT, INSERT ON hr.salary_history TO hr_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_writer;
REVOKE ALL ON hr.audit_log FROM hr_writer;

-- ------------------------------------------------------------
-- STEP 14: TABLE LEVEL PERMISSIONS - READER
-- ------------------------------------------------------------
GRANT SELECT ON hr.departments TO hr_reader;
GRANT SELECT ON hr.employees TO hr_reader;
GRANT SELECT ON hr.projects TO hr_reader;
GRANT SELECT ON hr.employee_projects TO hr_reader;
GRANT SELECT ON hr.salary_history TO hr_reader;
REVOKE ALL ON hr.audit_log FROM hr_reader;

-- ------------------------------------------------------------
-- STEP 15: TABLE LEVEL PERMISSIONS - AUDITOR
-- ------------------------------------------------------------
GRANT SELECT ON hr.audit_log TO hr_auditor;
GRANT SELECT ON hr.salary_history TO hr_auditor;
GRANT SELECT ON hr.employees TO hr_auditor;
REVOKE INSERT, UPDATE, DELETE ON hr.audit_log FROM hr_auditor;
REVOKE INSERT, UPDATE, DELETE ON hr.salary_history FROM hr_auditor;
REVOKE INSERT, UPDATE, DELETE ON hr.employees FROM hr_auditor;

-- ------------------------------------------------------------
-- STEP 16: REVOKE PUBLIC ACCESS FOR SECURITY HARDENING
-- ------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA hr FROM PUBLIC;
REVOKE ALL ON SCHEMA hr FROM PUBLIC;