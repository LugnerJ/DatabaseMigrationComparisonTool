DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS audit_log;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
    department_id BIGINT NOT NULL REFERENCES departments (department_id),
    manager_id BIGINT REFERENCES employees (employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE clients (
    client_id BIGSERIAL PRIMARY KEY,
    client_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(255) NOT NULL UNIQUE,
    contact_phone VARCHAR(30),
    billing_address TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(30) NOT NULL UNIQUE,
    client_id BIGINT NOT NULL REFERENCES clients (client_id),
    department_id BIGINT NOT NULL REFERENCES departments (department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (budget >= 0),
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects (project_id),
    task_name VARCHAR(250) NOT NULL,
    task_description TEXT,
    assigned_to BIGINT REFERENCES employees (employee_id),
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    status VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    due_date DATE,
    completed_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees (employee_id),
    project_id BIGINT NOT NULL REFERENCES projects (project_id),
    role_on_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00 CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100),
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_employee_project UNIQUE (employee_id, project_id)
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES projects (project_id),
    client_id BIGINT NOT NULL REFERENCES clients (client_id),
    invoice_number VARCHAR(50) NOT NULL UNIQUE,
    amount_due NUMERIC(14, 2) NOT NULL CHECK (amount_due >= 0),
    amount_paid NUMERIC(14, 2) NOT NULL DEFAULT 0 CHECK (amount_paid >= 0),
    issued_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    paid_at TIMESTAMP WITHOUT TIME ZONE,
    status VARCHAR(30) NOT NULL DEFAULT 'UNPAID',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data TEXT,
    new_data TEXT
);

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_client_id ON projects (client_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_tasks_project_id ON tasks (project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks (assigned_to);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_invoices_project_id ON invoices (project_id);
CREATE INDEX idx_invoices_client_id ON invoices (client_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

GRANT CONNECT ON DATABASE postgres TO app_admin, app_writer, app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE clients TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE invoices TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE clients TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE invoices TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_log TO app_writer;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE clients TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE tasks TO app_readonly;
GRANT SELECT ON TABLE employee_projects TO app_readonly;
GRANT SELECT ON TABLE invoices TO app_readonly;
GRANT SELECT ON TABLE audit_log TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_writer;

REVOKE ALL PRIVILEGES ON TABLE audit_log FROM app_writer;
GRANT SELECT, INSERT ON TABLE audit_log TO app_writer;