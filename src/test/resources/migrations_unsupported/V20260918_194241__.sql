DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS app_service_user;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS admin_service_user;

CREATE TABLE company_divisions (
    division_id SERIAL PRIMARY KEY,
    division_name VARCHAR(255) NOT NULL UNIQUE,
    division_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    region_code VARCHAR(10),
    parent_division_id INTEGER REFERENCES company_divisions(division_id)
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    date_of_birth DATE,
    address_line_one VARCHAR(255),
    address_line_two VARCHAR(255),
    city_name VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country_code VARCHAR(10),
    last_review_date TIMESTAMP,
    next_review_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_definitions (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    permission_level INTEGER DEFAULT 0,
    is_system_role BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_manage_users BOOLEAN DEFAULT FALSE,
    can_manage_roles BOOLEAN DEFAULT FALSE,
    can_view_sensitive_data BOOLEAN DEFAULT FALSE,
    can_export_data BOOLEAN DEFAULT FALSE,
    can_delete_records BOOLEAN DEFAULT FALSE
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
    role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_date TIMESTAMP,
    is_primary_role BOOLEAN DEFAULT FALSE,
    department_name VARCHAR(100) NOT NULL,
    reporting_manager_id INTEGER REFERENCES employee_records(employee_id),
    assignment_reason VARCHAR(255),
    approval_status VARCHAR(50) DEFAULT 'PENDING',
    approved_by_id INTEGER REFERENCES employee_records(employee_id),
    approval_timestamp TIMESTAMP,
    notes TEXT
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
    resource_name VARCHAR(255) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    allowed BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_conditional BOOLEAN DEFAULT FALSE,
    condition_expression TEXT,
    priority_level INTEGER DEFAULT 0,
    effective_from TIMESTAMP,
    effective_until TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    changed_by_employee_id INTEGER REFERENCES employee_records(employee_id),
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255),
    affected_row_count INTEGER DEFAULT 1,
    execution_duration_ms INTEGER,
    status_code VARCHAR(10),
    error_message TEXT
);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_department_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_role ON department_assignments(role_id);
CREATE INDEX idx_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_audit_timestamp ON audit_log(operation_timestamp);
CREATE INDEX idx_audit_table ON audit_log(table_name);
CREATE INDEX idx_audit_employee ON audit_log(changed_by_employee_id);

CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_service_user;
GRANT CONNECT ON DATABASE postgres TO analytics_user;
GRANT CONNECT ON DATABASE postgres TO admin_service_user;

GRANT USAGE ON SCHEMA public TO app_service_user;
GRANT USAGE ON SCHEMA public TO analytics_user;
GRANT USAGE ON SCHEMA public TO admin_service_user;

GRANT SELECT, INSERT, UPDATE ON company_divisions TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON role_definitions TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO app_service_user;

GRANT SELECT ON company_divisions TO analytics_user;
GRANT SELECT ON employee_records TO analytics_user;
GRANT SELECT ON role_definitions TO analytics_user;
GRANT SELECT ON department_assignments TO analytics_user;
GRANT SELECT ON user_permissions TO analytics_user;
GRANT SELECT ON audit_log TO analytics_user;

GRANT ALL PRIVILEGES ON company_divisions TO admin_service_user;
GRANT ALL PRIVILEGES ON employee_records TO admin_service_user;
GRANT ALL PRIVILEGES ON role_definitions TO admin_service_user;
GRANT ALL PRIVILEGES ON department_assignments TO admin_service_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_service_user;
GRANT ALL PRIVILEGES ON audit_log TO admin_service_user;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_service_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO analytics_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_service_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO admin_service_user;

INSERT INTO company_divisions (division_name, division_code, description, region_code, is_active)
VALUES ('Research and Development', 'RND', 'Innovation and product development division', 'NORTH', TRUE),
       ('Sales and Marketing', 'SLM', 'Customer acquisition and brand promotion division', 'CENTRAL', TRUE),
       ('Operations', 'OPS', 'Business operations and logistics division', 'SOUTH', TRUE);

INSERT INTO role_definitions (role_name, role_description, permission_level, is_system_role, can_manage_users, can_manage_roles, can_view_sensitive_data, can_export_data, can_delete_records)
VALUES ('Administrator', 'Full system access with all permissions', 100, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
       ('Manager', 'Department management and reporting capabilities', 75, FALSE, TRUE, FALSE, TRUE, TRUE, FALSE),
       ('Analyst', 'Data analysis and reporting access', 50, FALSE, FALSE, FALSE, FALSE, TRUE, FALSE),
       ('Employee', 'Basic access to personal and departmental data', 25, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE);

INSERT INTO employee_records (first_name, last_name, email_address, phone_number, hire_date, salary, division_id, employment_status, city_name, state_province, country_code, created_at)
VALUES ('John', 'Anderson', 'john.anderson@company.com', '+1-555-0101', '2020-03-15', 95000.00, 1, 'ACTIVE', 'New York', 'NY', 'US', CURRENT_TIMESTAMP),
       ('Sarah', 'Mitchell', 'sarah.mitchell@company.com', '+1-555-0102', '2021-07-22', 87000.00, 2, 'ACTIVE', 'Los Angeles', 'CA', 'US', CURRENT_TIMESTAMP),
       ('Michael', 'Thompson', 'michael.thompson@company.com', '+1-555-0103', '2019-11-10', 105000.00, 3, 'ACTIVE', 'Chicago', 'IL', 'US', CURRENT_TIMESTAMP);

INSERT INTO user_permissions (role_id, resource_name, action_type, allowed, priority_level)
VALUES (1, 'ALL_TABLES', 'SELECT', TRUE, 100),
       (1, 'ALL_TABLES', 'INSERT', TRUE, 100),
       (1, 'ALL_TABLES', 'UPDATE', TRUE, 100),
       (1, 'ALL_TABLES', 'DELETE', TRUE, 100),
       (2, 'employee_records', 'SELECT', TRUE, 80),
       (2, 'employee_records', 'UPDATE', TRUE, 80),
       (2, 'audit_log', 'SELECT', TRUE, 80),
       (3, 'employee_records', 'SELECT', TRUE, 50),
       (3, 'audit_log', 'SELECT', TRUE, 50),
       (4, 'employee_records', 'SELECT', TRUE, 25);