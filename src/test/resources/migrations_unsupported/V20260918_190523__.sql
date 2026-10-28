DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS employee_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_editor;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) CHECK (salary > 0),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) UNIQUE NOT NULL,
    department_code VARCHAR(10) UNIQUE NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
    location VARCHAR(200),
    description TEXT,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    assignment_date DATE NOT NULL,
    end_date DATE,
    position_title VARCHAR(150),
    assignment_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, department_id, assignment_date)
);

CREATE TABLE department_budget (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(15, 2) CHECK (allocated_amount >= 0),
    spent_amount NUMERIC(15, 2) DEFAULT 0 CHECK (spent_amount >= 0),
    budget_status VARCHAR(50) DEFAULT 'approved',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(department_id, fiscal_year)
);

CREATE TABLE role_definitions (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) UNIQUE NOT NULL,
    role_code VARCHAR(20) UNIQUE NOT NULL,
    description TEXT,
    is_system_role BOOLEAN DEFAULT false,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(150) UNIQUE NOT NULL,
    permission_code VARCHAR(50) UNIQUE NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
    user_role_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    role_id INTEGER NOT NULL REFERENCES role_definitions(role_id) ON DELETE RESTRICT,
    assigned_date DATE NOT NULL,
    revoked_date DATE,
    assignment_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, role_id, assigned_date)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES employees(employee_id) ON DELETE SET NULL,
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    user_agent TEXT
);

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_departments_is_active ON departments(is_active);
CREATE INDEX idx_employee_assignments_employee_id ON employee_assignments(employee_id);
CREATE INDEX idx_employee_assignments_department_id ON employee_assignments(department_id);
CREATE INDEX idx_employee_assignments_status ON employee_assignments(assignment_status);
CREATE INDEX idx_department_budget_fiscal_year ON department_budget(fiscal_year);
CREATE INDEX idx_department_budget_status ON department_budget(budget_status);
CREATE INDEX idx_user_roles_employee_id ON user_roles(employee_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_table_action ON audit_logs(table_name, action_type);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_editor;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_editor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON employees TO app_editor;
GRANT SELECT, INSERT, UPDATE ON departments TO app_editor;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO app_editor;
GRANT SELECT, INSERT, UPDATE ON department_budget TO app_editor;
GRANT SELECT ON role_definitions TO app_editor;
GRANT SELECT ON permissions TO app_editor;
GRANT SELECT ON user_roles TO app_editor;
GRANT SELECT, INSERT ON audit_logs TO app_editor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_editor;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_editor;

ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employee_assignments OWNER TO app_admin;
ALTER TABLE department_budget OWNER TO app_admin;
ALTER TABLE role_definitions OWNER TO app_admin;
ALTER TABLE permissions OWNER TO app_admin;
ALTER TABLE user_roles OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

INSERT INTO role_definitions (role_name, role_code, description, is_system_role, is_active) VALUES
('System Administrator', 'SYS_ADMIN', 'Full system access and administration capabilities', true, true),
('Department Manager', 'DEPT_MANAGER', 'Department level management and reporting', false, true),
('Human Resources', 'HR_SPECIALIST', 'Human resources operations and employee management', false, true),
('Budget Officer', 'BUDGET_OFFICER', 'Budget allocation and financial tracking', false, true),
('Employee', 'EMPLOYEE', 'Standard employee with basic access', false, true);

INSERT INTO permissions (permission_name, permission_code, resource_type, action_type, description, is_active) VALUES
('View All Employees', 'EMP_VIEW_ALL', 'Employee', 'READ', 'View all employee records in the system', true),
('Create Employee', 'EMP_CREATE', 'Employee', 'CREATE', 'Create new employee records', true),
('Edit Employee', 'EMP_EDIT', 'Employee', 'UPDATE', 'Modify existing employee records', true),
('Delete Employee', 'EMP_DELETE', 'Employee', 'DELETE', 'Remove employee records from the system', true),
('View Department', 'DEPT_VIEW', 'Department', 'READ', 'View department information', true),
('Manage Department', 'DEPT_MANAGE', 'Department', 'UPDATE', 'Manage department settings and assignments', true),
('Allocate Budget', 'BUDGET_ALLOCATE', 'Budget', 'CREATE', 'Create and allocate departmental budgets', true),
('Track Spending', 'BUDGET_TRACK', 'Budget', 'READ', 'View budget spending and reports', true),
('Assign Roles', 'ROLE_ASSIGN', 'Role', 'UPDATE', 'Assign roles to employees', true),
('View Audit Logs', 'AUDIT_VIEW', 'Audit', 'READ', 'Access system audit logs and activity records', true);