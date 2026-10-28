-- =====================================================================
-- COMPLEX MIGRATION: Corporate HR & Project Management Schema
-- Creates roles, tables, relationships, and grants permissions
-- =====================================================================

-- ---------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ---------------------------------------------------------------------

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ---------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (CHILD -> PARENT ORDER, NO CASCADE)
-- ---------------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

-- ---------------------------------------------------------------------
-- SECTION 3: TABLE CREATION
-- ---------------------------------------------------------------------

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code CHAR(5) NOT NULL UNIQUE,
    location VARCHAR(255) NOT NULL DEFAULT 'Headquarters',
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    annual_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL DEFAULT 'Unassigned',
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    manager_id INTEGER,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
    project_status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'Contributor',
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0.00 CHECK (hours_allocated >= 0),
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    base_salary NUMERIC(14,2) NOT NULL CHECK (base_salary >= 0),
    bonus NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (bonus >= 0),
    currency CHAR(3) NOT NULL DEFAULT 'USD',
    effective_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action_type VARCHAR(20) NOT NULL CHECK (action_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_description TEXT,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- SECTION 4: FOREIGN KEY CONSTRAINTS (AUTO COMMIT, NOT ON VIEWS)
-- ---------------------------------------------------------------------

ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employee_projects ADD CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE employee_projects ADD CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE;

ALTER TABLE salaries ADD CONSTRAINT fk_salaries_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

-- ---------------------------------------------------------------------
-- SECTION 5: OWNERSHIP ASSIGNMENT
-- ---------------------------------------------------------------------

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE employee_projects OWNER TO app_admin;
ALTER TABLE salaries OWNER TO app_admin;
ALTER TABLE audit_log OWNER TO app_admin;

-- ---------------------------------------------------------------------
-- SECTION 6: PERMISSIONS AND GRANTS
-- ---------------------------------------------------------------------

REVOKE ALL ON departments FROM app_readonly, app_writer, app_auditor;
REVOKE ALL ON employees FROM app_readonly, app_writer, app_auditor;
REVOKE ALL ON projects FROM app_readonly, app_writer, app_auditor;
REVOKE ALL ON employee_projects FROM app_readonly, app_writer, app_auditor;
REVOKE ALL ON salaries FROM app_readonly, app_writer, app_auditor;
REVOKE ALL ON audit_log FROM app_readonly, app_writer, app_auditor;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON salaries TO app_writer;

GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON salaries TO app_auditor;
GRANT SELECT ON employees TO app_auditor;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE employee_projects_employee_project_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE salaries_salary_id_seq TO app_writer;

GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON salaries TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

-- ---------------------------------------------------------------------
-- SECTION 7: SUPPLEMENTAL COLUMNS AND ADJUSTMENTS
-- ---------------------------------------------------------------------

ALTER TABLE employees ADD COLUMN remote_work_eligible BOOLEAN NOT NULL DEFAULT FALSE;

ALTER TABLE projects ADD COLUMN priority_level SMALLINT NOT NULL DEFAULT 3;

ALTER TABLE salaries ADD COLUMN pay_frequency VARCHAR(20) NOT NULL DEFAULT 'MONTHLY';

ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);

ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

-- ---------------------------------------------------------------------
-- SECTION 8: SEED DATA
-- ---------------------------------------------------------------------

INSERT INTO departments (department_name, department_code, location, annual_budget, cost_center_code)
VALUES
    ('Engineering', 'ENG01', 'Building A', 5000000.00, 'CC-ENG-001'),
    ('Human Resources', 'HR001', 'Building B', 1200000.00, 'CC-HR-001'),
    ('Finance', 'FIN01', 'Building C', 2500000.00, 'CC-FIN-001'),
    ('Sales', 'SAL01', 'Building D', 3200000.00, 'CC-SAL-001');

INSERT INTO employees (department_id, first_name, last_name, email, job_title, employment_status)
VALUES
    (1, 'Alice', 'Johnson', 'alice.johnson@example.com', 'Senior Software Engineer', 'ACTIVE'),
    (1, 'Bob', 'Smith', 'bob.smith@example.com', 'Software Engineer', 'ACTIVE'),
    (2, 'Carla', 'Martinez', 'carla.martinez@example.com', 'HR Manager', 'ACTIVE'),
    (3, 'David', 'Lee', 'david.lee@example.com', 'Financial Analyst', 'ACTIVE'),
    (4, 'Emma', 'Brown', 'emma.brown@example.com', 'Sales Executive', 'ON_LEAVE');

INSERT INTO projects (department_id, project_name, project_description, budget, project_status)
VALUES
    (1, 'Cloud Migration Initiative', 'Migrating on-premise infrastructure to the cloud', 750000.00, 'IN_PROGRESS'),
    (1, 'Internal Tooling Revamp', 'Rebuilding internal developer tools', 300000.00, 'PLANNED'),
    (3, 'Financial Reporting Automation', 'Automating quarterly financial reports', 150000.00, 'IN_PROGRESS');

INSERT INTO employee_projects (employee_id, project_id, role_on_project, hours_allocated)
VALUES
    (1, 1, 'Lead Engineer', 120.00),
    (2, 1, 'Contributor', 100.00),
    (2, 2, 'Contributor', 80.00),
    (4, 3, 'Analyst', 60.00);

INSERT INTO salaries (employee_id, base_salary, bonus, currency, pay_frequency)
VALUES
    (1, 125000.00, 10000.00, 'USD', 'MONTHLY'),
    (2, 95000.00, 5000.00, 'USD', 'MONTHLY'),
    (3, 88000.00, 3000.00, 'USD', 'MONTHLY'),
    (4, 90000.00, 4000.00, 'USD', 'MONTHLY'),
    (5, 70000.00, 2000.00, 'USD', 'MONTHLY');

-- ---------------------------------------------------------------------
-- SECTION 9: FINAL VERIFICATION GRANTS
-- ---------------------------------------------------------------------

GRANT CONNECT ON DATABASE postgres TO app_admin, app_writer, app_readonly, app_auditor;
GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly, app_auditor;