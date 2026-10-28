DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS app_user;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS department_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER DEFAULT 0
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    parent_department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
    budget_allocation NUMERIC(12, 2) DEFAULT 0.00,
    manager_contact VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location VARCHAR(200),
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    hire_date DATE NOT NULL,
    termination_date DATE,
    current_salary NUMERIC(10, 2) DEFAULT 0.00,
    employment_status VARCHAR(50) DEFAULT 'active',
    ssn_hash VARCHAR(255),
    address_line_one VARCHAR(255),
    address_line_two VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    role_id INTEGER NOT NULL REFERENCES roles(role_id) ON DELETE RESTRICT,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT FALSE,
    assignment_percentage NUMERIC(5, 2) DEFAULT 100.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    resource_name VARCHAR(200) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revoke_date TIMESTAMP,
    granted_by_employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    permission_reason TEXT,
    is_granted BOOLEAN DEFAULT TRUE,
    expiration_date TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(10) NOT NULL,
    record_id INTEGER,
    employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    old_values TEXT,
    new_values TEXT,
    operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_session_id VARCHAR(255),
    change_reason TEXT,
    is_sensitive BOOLEAN DEFAULT FALSE
);

CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_employees_active ON employees(is_active);
CREATE INDEX idx_departments_active ON departments(is_active);
CREATE INDEX idx_departments_code ON departments(department_code);
CREATE INDEX idx_department_assignments_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_assignments_department ON department_assignments(department_id);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_is_granted ON user_permissions(is_granted);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_type ON audit_logs(operation_type);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(operation_timestamp);
CREATE INDEX idx_roles_active ON roles(is_active);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT USAGE ON SCHEMA public TO audit_user;
GRANT SELECT ON roles, departments, employees, department_assignments, user_permissions, audit_logs TO audit_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO audit_user;

GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT SELECT ON roles, departments, employees, department_assignments TO readonly_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

ALTER TABLE roles OWNER TO app_user;
ALTER TABLE departments OWNER TO app_user;
ALTER TABLE employees OWNER TO app_user;
ALTER TABLE department_assignments OWNER TO app_user;
ALTER TABLE user_permissions OWNER TO app_user;
ALTER TABLE audit_logs OWNER TO audit_user;

INSERT INTO roles (role_name, role_description, priority_level, is_active) VALUES ('Chief Executive Officer', 'Executive leadership position with full organizational authority', 1, TRUE);
INSERT INTO roles (role_name, role_description, priority_level, is_active) VALUES ('Department Manager', 'Mid-level management responsible for departmental operations', 2, TRUE);
INSERT INTO roles (role_name, role_description, priority_level, is_active) VALUES ('Senior Analyst', 'Senior technical position with specialized expertise', 3, TRUE);
INSERT INTO roles (role_name, role_description, priority_level, is_active) VALUES ('Junior Developer', 'Entry-level technical position for development tasks', 4, TRUE);

INSERT INTO departments (department_name, department_code, budget_allocation, manager_contact, location, is_active) VALUES ('Information Technology', 'IT', 500000.00, 'it-manager@enterprise.local', 'Building A, Floor 3', TRUE);
INSERT INTO departments (department_name, department_code, budget_allocation, manager_contact, location, is_active) VALUES ('Human Resources', 'HR', 250000.00, 'hr-manager@enterprise.local', 'Building B, Floor 2', TRUE);
INSERT INTO departments (department_name, department_code, budget_allocation, manager_contact, location, is_active) VALUES ('Finance and Accounting', 'FA', 350000.00, 'fa-manager@enterprise.local', 'Building C, Floor 1', TRUE);
INSERT INTO departments (department_name, department_code, budget_allocation, manager_contact, location, is_active) VALUES ('Marketing and Communications', 'MKT', 300000.00, 'mkt-manager@enterprise.local', 'Building A, Floor 2', TRUE);

INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, current_salary, employment_status, is_active) VALUES ('John', 'Patterson', 'john.patterson@enterprise.local', '+1-555-0101', '2015-01-15', 150000.00, 'active', TRUE);
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, current_salary, employment_status, is_active) VALUES ('Sarah', 'Anderson', 'sarah.anderson@enterprise.local', '+1-555-0102', '2018-03-20', 95000.00, 'active', TRUE);
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, current_salary, employment_status, is_active) VALUES ('Michael', 'Thompson', 'michael.thompson@enterprise.local', '+1-555-0103', '2020-06-10', 75000.00, 'active', TRUE);
INSERT INTO employees (first_name, last_name, email_address, phone_number, hire_date, current_salary, employment_status, is_active) VALUES ('Jennifer', 'Martinez', 'jennifer.martinez@enterprise.local', '+1-555-0104', '2021-09-05', 85000.00, 'active', TRUE);

INSERT INTO department_assignments (employee_id, department_id, role_id, assignment_start_date, is_primary_assignment, assignment_percentage) VALUES (1, 1, 1, '2015-01-15', TRUE, 100.00);
INSERT INTO department_assignments (employee_id, department_id, role_id, assignment_start_date, is_primary_assignment, assignment_percentage) VALUES (2, 2, 2, '2018-03-20', TRUE, 100.00);
INSERT INTO department_assignments (employee_id, department_id, role_id, assignment_start_date, is_primary_assignment, assignment_percentage) VALUES (3, 1, 3, '2020-06-10', TRUE, 100.00);
INSERT INTO department_assignments (employee_id, department_id, role_id, assignment_start_date, is_primary_assignment, assignment_percentage) VALUES (4, 1, 4, '2021-09-05', TRUE, 100.00);

INSERT INTO user_permissions (employee_id, resource_name, action_type, granted_by_employee_id, permission_reason, is_granted) VALUES (1, 'database_admin', 'full_access', 1, 'Executive authority', TRUE);
INSERT INTO user_permissions (employee_id, resource_name, action_type, granted_by_employee_id, permission_reason, is_granted) VALUES (2, 'hr_system', 'read_write', 1, 'HR department responsibilities', TRUE);
INSERT INTO user_permissions (employee_id, resource_name, action_type, granted_by_employee_id, permission_reason, is_granted) VALUES (3, 'development_environment', 'read_write', 1, 'Development team access', TRUE);
INSERT INTO user_permissions (employee_id, resource_name, action_type, granted_by_employee_id, permission_reason, is_granted) VALUES (4, 'development_environment', 'read_only', 1, 'Junior developer access', TRUE);

INSERT INTO audit_logs (table_name, operation_type, record_id, employee_id, new_values, operation_timestamp, change_reason) VALUES ('employees', 'INSERT', 1, 1, '{"employee_id": 1, "first_name": "John", "last_name": "Patterson"}', CURRENT_TIMESTAMP, 'Initial employee record creation');
INSERT INTO audit_logs (table_name, operation_type, record_id, employee_id, new_values, operation_timestamp, change_reason) VALUES ('roles', 'INSERT', 1, 1, '{"role_id": 1, "role_name": "Chief Executive Officer"}', CURRENT_TIMESTAMP, 'Initial role definition');