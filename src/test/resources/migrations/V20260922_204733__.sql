-- =====================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a company management schema with departments, employees,
-- clients, projects, tasks, invoices and an audit log table.
-- Also creates application roles/users and configures permissions.
-- =====================================================================

-- ---------------------------------------------------------------------
-- STEP 1: Drop existing tables (idempotent re-run support)
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS public.audit_log;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.tasks;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.employees;
DROP TABLE IF EXISTS public.clients;
DROP TABLE IF EXISTS public.departments;

-- ---------------------------------------------------------------------
-- STEP 2: Create core organizational tables
-- ---------------------------------------------------------------------
CREATE TABLE public.departments (
    department_id    SERIAL PRIMARY KEY,
    department_name  VARCHAR(150) NOT NULL,
    department_code  VARCHAR(20)  NOT NULL UNIQUE,
    created_at       TIMESTAMP NOT NULL DEFAULT now(),
    updated_at       TIMESTAMP NOT NULL DEFAULT now(),
    is_active        BOOLEAN NOT NULL DEFAULT true
);

CREATE TABLE public.employees (
    employee_id        SERIAL PRIMARY KEY,
    first_name         VARCHAR(100) NOT NULL,
    last_name          VARCHAR(100) NOT NULL,
    email              VARCHAR(255) NOT NULL UNIQUE,
    hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    salary             NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id      INTEGER,
    manager_id         INTEGER,
    employment_status  VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at         TIMESTAMP NOT NULL DEFAULT now(),
    updated_at         TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE public.clients (
    client_id        SERIAL PRIMARY KEY,
    company_name     VARCHAR(200) NOT NULL,
    contact_person   VARCHAR(150),
    contact_email    VARCHAR(255) NOT NULL,
    phone_number     VARCHAR(30),
    billing_address  TEXT,
    created_at       TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE public.projects (
    project_id      SERIAL PRIMARY KEY,
    project_name    VARCHAR(200) NOT NULL,
    client_id       INTEGER,
    department_id   INTEGER,
    start_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date        DATE,
    budget          NUMERIC(14,2) NOT NULL DEFAULT 0,
    project_status  VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at      TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE public.tasks (
    task_id               SERIAL PRIMARY KEY,
    project_id            INTEGER,
    assigned_employee_id  INTEGER,
    task_title            VARCHAR(255) NOT NULL,
    task_description      TEXT,
    priority_level        VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    due_date              DATE,
    completed             BOOLEAN NOT NULL DEFAULT false,
    created_at            TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE public.invoices (
    invoice_id      SERIAL PRIMARY KEY,
    project_id      INTEGER,
    client_id       INTEGER,
    invoice_number  VARCHAR(50) NOT NULL UNIQUE,
    issue_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date        DATE,
    total_amount    NUMERIC(14,2) NOT NULL DEFAULT 0,
    paid            BOOLEAN NOT NULL DEFAULT false,
    created_at      TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE public.audit_log (
    audit_id          BIGSERIAL PRIMARY KEY,
    table_name        VARCHAR(100) NOT NULL,
    operation_type    VARCHAR(20) NOT NULL,
    changed_by        VARCHAR(100),
    change_timestamp  TIMESTAMP NOT NULL DEFAULT now(),
    old_data          TEXT,
    new_data          TEXT
);

-- ---------------------------------------------------------------------
-- STEP 3: Establish foreign key relationships (autocommit, no views)
-- ---------------------------------------------------------------------
ALTER TABLE public.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES public.departments (department_id);

ALTER TABLE public.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES public.employees (employee_id);

ALTER TABLE public.projects
    ADD CONSTRAINT fk_projects_client
    FOREIGN KEY (client_id) REFERENCES public.clients (client_id);

ALTER TABLE public.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES public.departments (department_id);

ALTER TABLE public.tasks
    ADD CONSTRAINT fk_tasks_project
    FOREIGN KEY (project_id) REFERENCES public.projects (project_id);

ALTER TABLE public.tasks
    ADD CONSTRAINT fk_tasks_employee
    FOREIGN KEY (assigned_employee_id) REFERENCES public.employees (employee_id);

ALTER TABLE public.invoices
    ADD CONSTRAINT fk_invoices_project
    FOREIGN KEY (project_id) REFERENCES public.projects (project_id);

ALTER TABLE public.invoices
    ADD CONSTRAINT fk_invoices_client
    FOREIGN KEY (client_id) REFERENCES public.clients (client_id);

-- ---------------------------------------------------------------------
-- STEP 4: Drop and recreate application roles/users
-- ---------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS finance_manager;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE hr_admin
    WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE finance_manager
    WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_writer
    WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly
    WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ---------------------------------------------------------------------
-- STEP 5: Grant schema level usage to all functional roles
-- ---------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin, finance_manager, app_writer, app_readonly;

-- ---------------------------------------------------------------------
-- STEP 6: Read-only role gets SELECT on every table
-- ---------------------------------------------------------------------
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

-- ---------------------------------------------------------------------
-- STEP 7: Writer role gets full DML on every table plus sequence usage
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

-- ---------------------------------------------------------------------
-- STEP 8: HR admin manages employee and department data only
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.employees, public.departments
    TO hr_admin;

GRANT USAGE, SELECT
    ON public.employees_employee_id_seq, public.departments_department_id_seq
    TO hr_admin;

-- ---------------------------------------------------------------------
-- STEP 9: Finance manager handles clients, projects and invoices
-- ---------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE
    ON public.clients, public.projects, public.invoices
    TO finance_manager;

GRANT USAGE, SELECT
    ON public.clients_client_id_seq, public.projects_project_id_seq, public.invoices_invoice_id_seq
    TO finance_manager;

-- ---------------------------------------------------------------------
-- STEP 10: Restrict and re-grant audit log access explicitly
-- ---------------------------------------------------------------------
REVOKE ALL ON public.audit_log FROM app_writer;
REVOKE ALL ON public.audit_log FROM app_readonly;

GRANT SELECT, INSERT ON public.audit_log TO hr_admin, finance_manager;
GRANT SELECT ON public.audit_log TO app_readonly;

-- ---------------------------------------------------------------------
-- STEP 11: Tighten task table so only writers and hr_admin can modify
-- ---------------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON public.tasks FROM app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.tasks TO hr_admin;

-- =====================================================================
-- END OF MIGRATION
-- =====================================================================