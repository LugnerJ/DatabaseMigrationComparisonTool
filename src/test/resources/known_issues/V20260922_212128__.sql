-- ============================================================================
-- Migration: HR Management System - Schema, Tables, Roles and Permissions
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Step 1: Ensure schema exists (idempotent, does not use CASCADE)
-- ----------------------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS hr_management;

-- ----------------------------------------------------------------------------
-- Step 2: Drop dependent tables first (children before parents) if they exist
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS hr_management.employee_documents;
DROP TABLE IF EXISTS hr_management.performance_reviews;
DROP TABLE IF EXISTS hr_management.payroll_records;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.departments;

-- ----------------------------------------------------------------------------
-- Step 3: Drop existing roles/users if they exist, then recreate them
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_manager_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS hr_payroll_role;

CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_payroll_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- Step 4: Create the departments table
-- ----------------------------------------------------------------------------
CREATE TABLE hr_management.departments (
    department_id        SERIAL PRIMARY KEY,
    department_name       VARCHAR(150) NOT NULL UNIQUE,
    department_code       CHAR(6) NOT NULL UNIQUE,
    cost_center_number    VARCHAR(20),
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    established_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget         NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- Step 5: Create the employees table, with self-referencing manager column
-- ----------------------------------------------------------------------------
CREATE TABLE hr_management.employees (
    employee_id           BIGSERIAL PRIMARY KEY,
    department_id         INTEGER NOT NULL REFERENCES hr_management.departments (department_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    employee_number       VARCHAR(20) NOT NULL UNIQUE,
    first_name            VARCHAR(100) NOT NULL,
    middle_name           VARCHAR(100),
    last_name             VARCHAR(100) NOT NULL,
    email_address         VARCHAR(255) NOT NULL UNIQUE,
    phone_number          VARCHAR(30),
    date_of_birth         DATE NOT NULL CHECK (date_of_birth <= CURRENT_DATE - INTERVAL '18 years'),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date      DATE,
    employment_status     VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','SUSPENDED','TERMINATED','RETIRED')),
    job_title             VARCHAR(150) NOT NULL,
    annual_salary         NUMERIC(12,2) NOT NULL CHECK (annual_salary >= 0),
    manager_id            BIGINT REFERENCES hr_management.employees (employee_id) ON DELETE RESTRICT,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- Step 6: Create the payroll_records table
-- ----------------------------------------------------------------------------
CREATE TABLE hr_management.payroll_records (
    payroll_id            BIGSERIAL PRIMARY KEY,
    employee_id           BIGINT NOT NULL REFERENCES hr_management.employees (employee_id) ON DELETE CASCADE,
    pay_period_start      DATE NOT NULL,
    pay_period_end        DATE NOT NULL CHECK (pay_period_end > pay_period_start),
    gross_pay             NUMERIC(12,2) NOT NULL CHECK (gross_pay >= 0),
    tax_withholding       NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (tax_withholding >= 0),
    net_pay               NUMERIC(12,2) NOT NULL CHECK (net_pay >= 0),
    payment_method        VARCHAR(20) NOT NULL DEFAULT 'DIRECT_DEPOSIT' CHECK (payment_method IN ('DIRECT_DEPOSIT','CHECK','WIRE_TRANSFER')),
    payment_date          DATE,
    created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- Step 7: Create the performance_reviews table
-- ----------------------------------------------------------------------------
CREATE TABLE hr_management.performance_reviews (
    review_id                  BIGSERIAL PRIMARY KEY,
    employee_id                BIGINT NOT NULL REFERENCES hr_management.employees (employee_id) ON DELETE CASCADE,
    reviewer_id                BIGINT REFERENCES hr_management.employees (employee_id) ON DELETE RESTRICT,
    review_period_year         INTEGER NOT NULL CHECK (review_period_year BETWEEN 2000 AND 2100),
    overall_rating             NUMERIC(3,2) NOT NULL CHECK (overall_rating BETWEEN 1.00 AND 5.00),
    strengths_summary          TEXT,
    improvement_areas_summary  TEXT,
    review_completed           BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                 TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- Step 8: Create the employee_documents table
-- ----------------------------------------------------------------------------
CREATE TABLE hr_management.employee_documents (
    document_id           BIGSERIAL PRIMARY KEY,
    employee_id           BIGINT NOT NULL REFERENCES hr_management.employees (employee_id) ON DELETE CASCADE,
    document_type         VARCHAR(50) NOT NULL CHECK (document_type IN ('CONTRACT','ID_PROOF','RESUME','CERTIFICATION','TAX_FORM','OTHER')),
    document_title         VARCHAR(255) NOT NULL,
    file_path             VARCHAR(500) NOT NULL,
    uploaded_by           BIGINT REFERENCES hr_management.employees (employee_id),
    uploaded_at           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_confidential       BOOLEAN NOT NULL DEFAULT TRUE
);

-- ----------------------------------------------------------------------------
-- Step 9: Create supporting indexes for performance
-- ----------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON hr_management.employees (department_id);
CREATE INDEX idx_employees_manager_id ON hr_management.employees (manager_id);
CREATE INDEX idx_employees_employment_status ON hr_management.employees (employment_status);
CREATE INDEX idx_payroll_records_employee_id ON hr_management.payroll_records (employee_id);
CREATE INDEX idx_payroll_records_pay_period ON hr_management.payroll_records (pay_period_start, pay_period_end);
CREATE INDEX idx_performance_reviews_employee_id ON hr_management.performance_reviews (employee_id);
CREATE INDEX idx_performance_reviews_reviewer_id ON hr_management.performance_reviews (reviewer_id);
CREATE INDEX idx_employee_documents_employee_id ON hr_management.employee_documents (employee_id);

-- ----------------------------------------------------------------------------
-- Step 10: Documentation comments for maintainability
-- ----------------------------------------------------------------------------
COMMENT ON TABLE hr_management.departments IS 'Stores all organizational departments and their budget information';
COMMENT ON TABLE hr_management.employees IS 'Stores all employee master records including salary and reporting structure';
COMMENT ON TABLE hr_management.payroll_records IS 'Stores historical payroll transactions per employee';
COMMENT ON TABLE hr_management.performance_reviews IS 'Stores yearly performance review results per employee';
COMMENT ON TABLE hr_management.employee_documents IS 'Stores metadata for confidential employee document uploads';
COMMENT ON COLUMN hr_management.employees.manager_id IS 'Self-referencing foreign key pointing to the reporting manager';

-- ----------------------------------------------------------------------------
-- Step 11: Revoke default public privileges to enforce least privilege
-- ----------------------------------------------------------------------------
REVOKE ALL ON ALL TABLES IN SCHEMA hr_management FROM PUBLIC;
REVOKE ALL ON SCHEMA hr_management FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- Step 12: Grant schema usage to functional roles
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA hr_management TO hr_admin_role;
GRANT USAGE ON SCHEMA hr_management TO hr_manager_role;
GRANT USAGE ON SCHEMA hr_management TO hr_readonly_role;
GRANT USAGE ON SCHEMA hr_management TO hr_payroll_role;

-- ----------------------------------------------------------------------------
-- Step 13: Grant full privileges to the administrator role
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO hr_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin_role;

-- ----------------------------------------------------------------------------
-- Step 14: Grant scoped privileges to the manager role
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON hr_management.employees TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON hr_management.departments TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON hr_management.performance_reviews TO hr_manager_role;
GRANT SELECT ON hr_management.payroll_records TO hr_manager_role;
GRANT SELECT ON hr_management.employee_documents TO hr_manager_role;

-- ----------------------------------------------------------------------------
-- Step 15: Grant read-only privileges to the readonly role
-- ----------------------------------------------------------------------------
GRANT SELECT ON hr_management.employees TO hr_readonly_role;
GRANT SELECT ON hr_management.departments TO hr_readonly_role;
GRANT SELECT ON hr_management.performance_reviews TO hr_readonly_role;

-- ----------------------------------------------------------------------------
-- Step 16: Grant scoped privileges to the payroll role
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON hr_management.payroll_records TO hr_payroll_role;
GRANT SELECT ON hr_management.employees TO hr_payroll_role;
GRANT SELECT ON hr_management.departments TO hr_payroll_role;

-- ----------------------------------------------------------------------------
-- Step 17: Grant sequence usage to non-admin functional roles
-- ----------------------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_readonly_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_payroll_role;