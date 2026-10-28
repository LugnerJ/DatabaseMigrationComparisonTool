DROP TABLE IF EXISTS invoice_items RESTRICT;
DROP TABLE IF EXISTS invoices RESTRICT;
DROP TABLE IF EXISTS employee_projects RESTRICT;
DROP TABLE IF EXISTS audit_logs RESTRICT;
DROP TABLE IF EXISTS employees RESTRICT;
DROP TABLE IF EXISTS user_profiles RESTRICT;
DROP TABLE IF EXISTS projects RESTRICT;
DROP TABLE IF EXISTS departments RESTRICT;
DROP TABLE IF EXISTS app_users RESTRICT;
DROP TABLE IF EXISTS system_settings RESTRICT;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_app;

CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_settings (
    config_id SERIAL PRIMARY KEY,
    config_namespace VARCHAR(100) DEFAULT 'global' NOT NULL,
    config_key VARCHAR(100) UNIQUE NOT NULL,
    config_val TEXT,
    is_secret BOOLEAN DEFAULT FALSE NOT NULL,
    CONSTRAINT check_config_key_length CHECK (char_length(config_key) >= 3)
);

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(150) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    failed_login_attempts INT DEFAULT 0 CHECK (failed_login_attempts >= 0),
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT email_format_check CHECK (email SIMILAR TO '%_@__%.__%'),
    CONSTRAINT username_length_check CHECK (char_length(username) >= 4)
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    birth_date DATE,
    telephone VARCHAR(50),
    postal_address TEXT,
    profile_notes TEXT,
    attributes TEXT DEFAULT '{}',
    CONSTRAINT fk_profile_user FOREIGN KEY (user_id) REFERENCES app_users(user_id) ON DELETE RESTRICT,
    CONSTRAINT check_birth_date CHECK (birth_date > '1900-01-01')
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    cost_center_code VARCHAR(50) UNIQUE NOT NULL,
    operating_budget NUMERIC(15, 2) DEFAULT 100000.00 CHECK (operating_budget >= 0.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    department_id INT NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    yearly_salary NUMERIC(15, 2) NOT NULL CHECK (yearly_salary > 0.00),
    date_hired DATE DEFAULT CURRENT_DATE NOT NULL,
    date_terminated DATE,
    CONSTRAINT fk_employee_user FOREIGN KEY (user_id) REFERENCES app_users(user_id) ON DELETE RESTRICT,
    CONSTRAINT fk_employee_department FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE RESTRICT,
    CONSTRAINT check_termination_date CHECK (date_terminated IS NULL OR date_terminated >= date_hired)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    project_description TEXT,
    planned_start_date DATE NOT NULL,
    planned_end_date DATE,
    project_status VARCHAR(50) DEFAULT 'DRAFT' NOT NULL,
    project_priority INT DEFAULT 3 NOT NULL,
    CONSTRAINT check_project_status CHECK (project_status IN ('DRAFT', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
    CONSTRAINT check_project_priority CHECK (project_priority BETWEEN 1 AND 5),
    CONSTRAINT check_project_dates CHECK (planned_end_date IS NULL OR planned_end_date >= planned_start_date)
);

CREATE TABLE employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    allocated_percentage NUMERIC(5, 2) DEFAULT 100.00 NOT NULL,
    project_role VARCHAR(100) DEFAULT 'MEMBER' NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_emp_proj_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE RESTRICT,
    CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE RESTRICT,
    CONSTRAINT check_allocated_percentage CHECK (allocated_percentage > 0.00 AND allocated_percentage <= 100.00)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    operator_user_id INT,
    event_severity VARCHAR(20) DEFAULT 'INFO' NOT NULL,
    event_category VARCHAR(100) NOT NULL,
    event_message TEXT NOT NULL,
    client_ip VARCHAR(50),
    payload_before TEXT,
    payload_after TEXT,
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_user FOREIGN KEY (operator_user_id) REFERENCES app_users(user_id) ON DELETE RESTRICT,
    CONSTRAINT check_audit_severity CHECK (event_severity IN ('DEBUG', 'INFO', 'WARNING', 'ERROR', 'CRITICAL'))
);

CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    invoice_reference VARCHAR(100) UNIQUE NOT NULL,
    date_issued DATE DEFAULT CURRENT_DATE NOT NULL,
    date_due DATE NOT NULL,
    vat_percentage NUMERIC(5, 2) DEFAULT 20.00 NOT NULL CHECK (vat_percentage >= 0.00),
    subtotal_amount NUMERIC(15, 2) DEFAULT 0.00 NOT NULL CHECK (subtotal_amount >= 0.00),
    total_tax_amount NUMERIC(15, 2) DEFAULT 0.00 NOT NULL CHECK (total_tax_amount >= 0.00),
    grand_total_amount NUMERIC(15, 2) DEFAULT 0.00 NOT NULL CHECK (grand_total_amount >= 0.00),
    payment_status VARCHAR(50) DEFAULT 'UNPAID' NOT NULL,
    CONSTRAINT fk_invoice_project FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE RESTRICT,
    CONSTRAINT check_payment_status CHECK (payment_status IN ('UNPAID', 'PARTIALLY_PAID', 'PAID', 'CREDITED', 'VOID')),
    CONSTRAINT check_invoice_dates CHECK (date_due >= date_issued)
);

CREATE TABLE invoice_items (
    item_id SERIAL PRIMARY KEY,
    invoice_id INT NOT NULL,
    item_description VARCHAR(255) NOT NULL,
    unit_quantity NUMERIC(12, 4) DEFAULT 1.0000 NOT NULL CHECK (unit_quantity > 0.0000),
    unit_price_amount NUMERIC(15, 2) NOT NULL CHECK (unit_price_amount >= 0.00),
    calculated_total NUMERIC(15, 2) NOT NULL CHECK (calculated_total >= 0.00),
    CONSTRAINT fk_item_invoice FOREIGN KEY (invoice_id) REFERENCES invoices(invoice_id) ON DELETE RESTRICT
);

CREATE UNIQUE INDEX idx_sys_setting_ns_key ON system_settings (config_namespace, config_key);
CREATE INDEX idx_app_users_active ON app_users (is_active);
CREATE INDEX idx_user_profiles_names ON user_profiles (last_name, first_name);
CREATE INDEX idx_employees_dept ON employees (department_id);
CREATE INDEX idx_projects_dates ON projects (planned_start_date, planned_end_date);
CREATE INDEX idx_audit_logs_occurred ON audit_logs (occurred_at DESC);
CREATE INDEX idx_invoices_ref ON invoices (invoice_reference);
CREATE INDEX idx_invoice_items_inv ON invoice_items (invoice_id);

INSERT INTO system_settings (config_namespace, config_key, config_val, is_secret) VALUES
('security', 'password.min_entropy', '120', FALSE),
('security', 'mfa.required_globally', 'true', FALSE),
('billing', 'tax.default_rate', '20.00', FALSE),
('integration', 'erp.api_endpoint', 'https://erp-connector.internal/v2', FALSE),
('integration', 'erp.secret_key', 'def87a12bc90e543', TRUE);

INSERT INTO app_users (username, email, password_hash, is_active) VALUES
('sysadmin', 'admin@corporation.internal', '$2b$12$qR7FvH2m2V4o7Wp9sY7U6e.gZtP6G9vCuxXG7rI6T2.pWq1DqZpE.', TRUE),
('mmanager', 'dept.manager@corporation.internal', '$2b$12$zX3YsDqW8pM1vH6p0tY5u.oXzT7F9vKuqXG3rI8T1.pWq2DxZpE.', TRUE),
('devstaff', 'developer@corporation.internal', '$2b$12$mN5YsGqW9pL2vH7p1tY6u.nXzU8F0vLuqXG4rI9T2.pWq3DyZpF.', TRUE);

INSERT INTO user_profiles (user_id, first_name, last_name, birth_date, telephone, postal_address) VALUES
(1, 'System', 'Administrator', '1985-04-12', '+1-555-0100', 'HQ Server Room Suite A, tech park'),
(2, 'Department', 'Manager', '1978-11-23', '+1-555-0101', 'Floor 4 Office 12, HQ Building'),
(3, 'Junior', 'Developer', '1995-07-09', '+1-555-0102', 'Floor 2 Desk 44, HQ Building');

INSERT INTO departments (department_name, cost_center_code, operating_budget) VALUES
('Information Technology', 'IT-001', 500000.00),
('Research and Development', 'RD-002', 750000.00);

INSERT INTO employees (user_id, department_id, job_title, yearly_salary, date_hired) VALUES
(2, 1, 'Chief Technical Coordinator', 120000.00, '2015-03-01'),
(3, 2, 'Software Engineer II', 85000.00, '2020-09-15');

INSERT INTO projects (project_title, project_description, planned_start_date, planned_end_date, project_status, project_priority) VALUES
('Cloud Infrastructure Overhaul', 'Migration of central workloads to hybrid infrastructure', '2024-01-10', '2024-12-31', 'ACTIVE', 5),
('AI Platform Integration', 'Experimental machine learning tools implementation', '2024-06-01', NULL, 'DRAFT', 3);

INSERT INTO employee_projects (employee_id, project_id, allocated_percentage, project_role) VALUES
(1, 1, 40.00, 'Infrastructure Lead'),
(2, 1, 100.00, 'Primary Developer');

INSERT INTO audit_logs (operator_user_id, event_severity, event_category, event_message, client_ip) VALUES
(1, 'INFO', 'SYSTEM_INITIALIZATION', 'Migration execution completed successfully.', '127.0.0.1');

REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_app;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE app_users TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoices TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoice_items TO migration_app;
GRANT SELECT, UPDATE ON TABLE system_settings TO migration_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app;