-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a full schema for an Enterprise Resource Management system
-- Includes tables, relationships, roles/users and permission grants
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: CLEANUP EXISTING OBJECTS (IDEMPOTENT DROP)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS project_budgets CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employee_audit_log CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS company_locations CASCADE;
DROP TABLE IF EXISTS vendors CASCADE;
DROP TABLE IF EXISTS vendor_contracts CASCADE;

-- ----------------------------------------------------------------------------
-- SECTION 2: TABLE CREATION
-- ----------------------------------------------------------------------------

CREATE TABLE company_locations (
    location_id BIGINT PRIMARY KEY,
    location_name VARCHAR(150) NOT NULL,
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    is_headquarters BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id BIGINT PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location_id BIGINT,
    annual_budget NUMERIC(18,2) NOT NULL DEFAULT 0,
    established_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGINT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    termination_date DATE,
    job_title VARCHAR(150),
    salary NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_id BIGINT,
    manager_id BIGINT,
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_audit_log (
    audit_id BIGINT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    changed_field VARCHAR(100) NOT NULL,
    old_value VARCHAR(500),
    new_value VARCHAR(500),
    changed_by VARCHAR(150) NOT NULL,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id BIGINT PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id BIGINT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    priority_level INTEGER NOT NULL DEFAULT 3,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_budgets (
    budget_id BIGINT PRIMARY KEY,
    project_id BIGINT NOT NULL,
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    spent_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    remaining_amount NUMERIC(18,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id BIGINT PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    role_on_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE vendors (
    vendor_id BIGINT PRIMARY KEY,
    vendor_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255),
    contact_phone VARCHAR(30),
    vendor_rating NUMERIC(3,2) DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE vendor_contracts (
    contract_id BIGINT PRIMARY KEY,
    vendor_id BIGINT NOT NULL,
    project_id BIGINT,
    contract_value NUMERIC(18,2) NOT NULL DEFAULT 0,
    contract_start_date DATE NOT NULL,
    contract_end_date DATE,
    contract_terms TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- SECTION 3: FOREIGN KEY RELATIONSHIPS (ALTER TABLE - AUTOCOMMIT, NOT VIEWS)
-- ----------------------------------------------------------------------------

ALTER TABLE departments
    ADD CONSTRAINT fk_departments_location
    FOREIGN KEY (location_id) REFERENCES company_locations (location_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE employee_audit_log
    ADD CONSTRAINT fk_audit_log_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE project_budgets
    ADD CONSTRAINT fk_project_budgets_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE vendor_contracts
    ADD CONSTRAINT fk_vendor_contracts_vendor
    FOREIGN KEY (vendor_id) REFERENCES vendors (vendor_id);

ALTER TABLE vendor_contracts
    ADD CONSTRAINT fk_vendor_contracts_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

-- ----------------------------------------------------------------------------
-- SECTION 4: ROLE / USER MANAGEMENT (IDEMPOTENT DROP AND CREATE)
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS erp_admin_user;
DROP ROLE IF EXISTS erp_readwrite_user;
DROP ROLE IF EXISTS erp_readonly_user;
DROP ROLE IF EXISTS erp_auditor_user;

CREATE ROLE erp_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE erp_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE erp_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE erp_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 5: PERMISSION GRANTS
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON TABLE company_locations TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE departments TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE employees TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_audit_log TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE projects TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE project_budgets TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE vendors TO erp_admin_user;
GRANT ALL PRIVILEGES ON TABLE vendor_contracts TO erp_admin_user;

GRANT SELECT, INSERT, UPDATE ON TABLE company_locations TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_budgets TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE vendors TO erp_readwrite_user;
GRANT SELECT, INSERT, UPDATE ON TABLE vendor_contracts TO erp_readwrite_user;
GRANT SELECT, INSERT ON TABLE employee_audit_log TO erp_readwrite_user;

GRANT SELECT ON TABLE company_locations TO erp_readonly_user;
GRANT SELECT ON TABLE departments TO erp_readonly_user;
GRANT SELECT ON TABLE employees TO erp_readonly_user;
GRANT SELECT ON TABLE projects TO erp_readonly_user;
GRANT SELECT ON TABLE project_budgets TO erp_readonly_user;
GRANT SELECT ON TABLE employee_projects TO erp_readonly_user;
GRANT SELECT ON TABLE vendors TO erp_readonly_user;
GRANT SELECT ON TABLE vendor_contracts TO erp_readonly_user;

GRANT SELECT ON TABLE employee_audit_log TO erp_auditor_user;
GRANT SELECT ON TABLE employees TO erp_auditor_user;
GRANT SELECT ON TABLE departments TO erp_auditor_user;
GRANT SELECT ON TABLE projects TO erp_auditor_user;
GRANT SELECT ON TABLE vendor_contracts TO erp_auditor_user;

-- ----------------------------------------------------------------------------
-- SECTION 6: REVOKE UNSAFE DEFAULT PRIVILEGES FROM PUBLIC ROLE
-- ----------------------------------------------------------------------------

REVOKE ALL PRIVILEGES ON TABLE company_locations FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_audit_log FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_budgets FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE vendors FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE vendor_contracts FROM PUBLIC;