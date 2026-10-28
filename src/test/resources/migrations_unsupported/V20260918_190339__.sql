DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_divisions (
    division_id SERIAL PRIMARY KEY,
    division_name VARCHAR(255) NOT NULL UNIQUE,
    division_code VARCHAR(50) NOT NULL UNIQUE,
    headquarters_location VARCHAR(255) NOT NULL,
    established_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    description TEXT,
    budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    division_id INTEGER NOT NULL REFERENCES company_divisions(division_id) ON UPDATE CASCADE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    salary_amount NUMERIC(12, 2) NOT NULL CHECK (salary_amount > 0),
    manager_id INTEGER REFERENCES employee_records(employee_id) ON UPDATE CASCADE,
    department_assignment VARCHAR(100) NOT NULL,
    is_remote BOOLEAN DEFAULT FALSE NOT NULL,
    years_of_experience INTEGER CHECK (years_of_experience >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE department_budgets (
    budget_id SERIAL PRIMARY KEY,
    division_id INTEGER NOT NULL REFERENCES company_divisions(division_id) ON UPDATE CASCADE,
    fiscal_year INTEGER NOT NULL CHECK (fiscal_year >= 2000 AND fiscal_year <= 2099),
    total_budget NUMERIC(15, 2) NOT NULL CHECK (total_budget >= 0),
    allocated_amount NUMERIC(15, 2) NOT NULL CHECK (allocated_amount >= 0),
    spent_amount NUMERIC(15, 2) NOT NULL CHECK (spent_amount >= 0),
    remaining_budget NUMERIC(15, 2) GENERATED ALWAYS AS (total_budget - spent_amount) STORED,
    budget_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
    approval_date DATE,
    budget_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    UNIQUE(division_id, fiscal_year)
);

CREATE TABLE role_assignments (
    role_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id) ON UPDATE CASCADE,
    role_name VARCHAR(100) NOT NULL,
    role_level VARCHAR(50) NOT NULL,
    permission_tier VARCHAR(50) DEFAULT 'READ' NOT NULL,
    assignment_date DATE NOT NULL,
    end_date DATE,
    is_current BOOLEAN DEFAULT TRUE NOT NULL,
    department_scope VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id) ON UPDATE CASCADE,
    permission_type VARCHAR(100) NOT NULL,
    resource_name VARCHAR(255) NOT NULL,
    access_level VARCHAR(50) DEFAULT 'RESTRICTED' NOT NULL,
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    expiration_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    granted_by_employee_id INTEGER REFERENCES employee_records(employee_id) ON UPDATE CASCADE,
    business_justification TEXT NOT NULL,
    audit_trail TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employee_records(employee_id) ON UPDATE CASCADE,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT')),
    record_id INTEGER NOT NULL,
    old_values TEXT,
    new_values TEXT,
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ip_address VARCHAR(45),
    session_id VARCHAR(255),
    change_description TEXT,
    is_sensitive BOOLEAN DEFAULT FALSE NOT NULL,
    compliance_flag BOOLEAN DEFAULT FALSE NOT NULL
);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_employee_hire_date ON employee_records(hire_date);
CREATE INDEX idx_budget_division ON department_budgets(division_id);
CREATE INDEX idx_budget_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_role_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_current ON role_assignments(is_current);
CREATE INDEX idx_permission_employee ON user_permissions(employee_id);
CREATE INDEX idx_permission_active ON user_permissions(is_active);
CREATE INDEX idx_permission_expiration ON user_permissions(expiration_date);
CREATE INDEX idx_audit_employee ON audit_logs(employee_id);
CREATE INDEX idx_audit_operation ON audit_logs(operation_type);
CREATE INDEX idx_audit_timestamp ON audit_logs(operation_timestamp);
CREATE INDEX idx_audit_table ON audit_logs(table_name);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analytics_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO analytics_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

REVOKE DELETE ON company_divisions FROM app_user;
REVOKE DELETE ON employee_records FROM app_user;
REVOKE DELETE ON department_budgets FROM app_user;
REVOKE DELETE ON role_assignments FROM app_user;
REVOKE DELETE ON user_permissions FROM app_user;
REVOKE DELETE ON audit_logs FROM app_user;
REVOKE UPDATE ON audit_logs FROM app_user;
REVOKE INSERT ON audit_logs FROM app_user;
REVOKE INSERT ON company_divisions FROM analytics_user;
REVOKE UPDATE ON company_divisions FROM analytics_user;
REVOKE DELETE ON company_divisions FROM analytics_user;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_user;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO analytics_user;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO analytics_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO admin_user;