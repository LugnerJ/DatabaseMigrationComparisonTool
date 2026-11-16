DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS permission_types CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employee_roles CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE TABLE organizations (
    organization_id BIGSERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL UNIQUE,
    organization_description TEXT,
    organization_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    organization_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    organization_status VARCHAR(50) DEFAULT 'active' CHECK (organization_status IN ('active', 'inactive', 'pending', 'suspended')),
    organization_country_code CHAR(2),
    organization_tax_id VARCHAR(50) UNIQUE
);

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    department_name VARCHAR(255) NOT NULL,
    department_description TEXT,
    department_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_budget NUMERIC(15,2),
    department_manager_id BIGINT,
    UNIQUE(organization_id, department_name)
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    department_id BIGINT NOT NULL REFERENCES departments(department_id),
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    employee_email VARCHAR(255) NOT NULL UNIQUE,
    employee_phone VARCHAR(20),
    employee_date_of_birth DATE,
    employee_hire_date DATE NOT NULL,
    employee_termination_date DATE,
    employee_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    employee_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    employee_status VARCHAR(50) DEFAULT 'active' CHECK (employee_status IN ('active', 'inactive', 'on_leave', 'terminated')),
    employee_address_line_one VARCHAR(255),
    employee_address_line_two VARCHAR(255),
    employee_city VARCHAR(100),
    employee_state_province VARCHAR(100),
    employee_postal_code VARCHAR(20),
    employee_country VARCHAR(100)
);

CREATE TABLE employee_roles (
    role_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    role_name VARCHAR(255) NOT NULL,
    role_description TEXT,
    role_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_level INTEGER DEFAULT 1,
    UNIQUE(organization_id, role_name)
);

CREATE TABLE permission_types (
    permission_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    permission_code VARCHAR(100) NOT NULL,
    permission_description TEXT,
    permission_category VARCHAR(100),
    permission_created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permission_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permission_is_system BOOLEAN DEFAULT FALSE,
    UNIQUE(organization_id, permission_code)
);

CREATE TABLE user_permissions (
    user_permission_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
    role_id BIGINT NOT NULL REFERENCES employee_roles(role_id),
    permission_id BIGINT NOT NULL REFERENCES permission_types(permission_id),
    granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    granted_by VARCHAR(255),
    permission_expires_at TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    UNIQUE(employee_id, role_id, permission_id)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL REFERENCES organizations(organization_id),
    employee_id BIGINT REFERENCES employees(employee_id),
    audit_action VARCHAR(100) NOT NULL,
    audit_table_name VARCHAR(255),
    audit_record_id BIGINT,
    audit_old_values TEXT,
    audit_new_values TEXT,
    audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    audit_ip_address VARCHAR(45),
    audit_user_agent TEXT,
    audit_status VARCHAR(50) DEFAULT 'completed' CHECK (audit_status IN ('pending', 'completed', 'failed'))
);

CREATE INDEX idx_organizations_status ON organizations(organization_status);

CREATE INDEX idx_departments_organization ON departments(organization_id);

CREATE INDEX idx_departments_manager ON departments(department_manager_id);

CREATE INDEX idx_employees_organization ON employees(organization_id);

CREATE INDEX idx_employees_department ON employees(department_id);

CREATE INDEX idx_employees_email ON employees(employee_email);

CREATE INDEX idx_employees_status ON employees(employee_status);

CREATE INDEX idx_employees_hire_date ON employees(employee_hire_date);

CREATE INDEX idx_employee_roles_organization ON employee_roles(organization_id);

CREATE INDEX idx_permission_types_organization ON permission_types(organization_id);

CREATE INDEX idx_permission_types_category ON permission_types(permission_category);

CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);

CREATE INDEX idx_user_permissions_role ON user_permissions(role_id);

CREATE INDEX idx_user_permissions_active ON user_permissions(is_active);

CREATE INDEX idx_audit_logs_organization ON audit_logs(organization_id);

CREATE INDEX idx_audit_logs_employee ON audit_logs(employee_id);

CREATE INDEX idx_audit_logs_timestamp ON audit_logs(audit_timestamp);

CREATE INDEX idx_audit_logs_table ON audit_logs(audit_table_name);

GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT CONNECT ON DATABASE postgres TO app_user;

GRANT USAGE ON SCHEMA public TO app_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT CONNECT ON DATABASE postgres TO app_admin;

GRANT USAGE ON SCHEMA public TO app_admin;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER TABLE organizations OWNER TO app_admin;

ALTER TABLE departments OWNER TO app_admin;

ALTER TABLE employees OWNER TO app_admin;

ALTER TABLE employee_roles OWNER TO app_admin;

ALTER TABLE permission_types OWNER TO app_admin;

ALTER TABLE user_permissions OWNER TO app_admin;

ALTER TABLE audit_logs OWNER TO app_admin;

ALTER DEFAULT PRIVILEGES FOR USER app_admin IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;

ALTER DEFAULT PRIVILEGES FOR USER app_admin IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM public;

REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM public;