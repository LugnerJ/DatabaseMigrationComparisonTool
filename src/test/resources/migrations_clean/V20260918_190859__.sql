DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_hierarchy;
DROP TABLE IF EXISTS department_budget;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_viewer;

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    head_of_department VARCHAR(100),
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    location VARCHAR(255),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT true,
    date_of_birth DATE,
    employee_status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_hierarchy (
    hierarchy_id SERIAL PRIMARY KEY,
    parent_role_id INTEGER REFERENCES roles(role_id),
    child_role_id INTEGER REFERENCES roles(role_id),
    hierarchy_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_parent_role FOREIGN KEY (parent_role_id) REFERENCES roles(role_id),
    CONSTRAINT fk_child_role FOREIGN KEY (child_role_id) REFERENCES roles(role_id),
    CONSTRAINT parent_child_unique UNIQUE (parent_role_id, child_role_id)
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_id INTEGER NOT NULL REFERENCES roles(role_id),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT true,
    assignment_reason VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    CONSTRAINT fk_role FOREIGN KEY (role_id) REFERENCES roles(role_id)
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES roles(role_id),
    permission_name VARCHAR(150) NOT NULL,
    permission_description TEXT,
    resource_type VARCHAR(100),
    action_allowed VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_role_perm FOREIGN KEY (role_id) REFERENCES roles(role_id),
    CONSTRAINT role_permission_unique UNIQUE (role_id, permission_name)
);

CREATE TABLE department_budget (
    budget_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    fiscal_year INTEGER NOT NULL,
    allocated_amount NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) DEFAULT 0.00,
    remaining_amount NUMERIC(15, 2),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_department FOREIGN KEY (department_id) REFERENCES departments(department_id),
    CONSTRAINT dept_year_unique UNIQUE (department_id, fiscal_year)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id INTEGER,
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    change_reason VARCHAR(500),
    ip_address VARCHAR(45),
    operation_status VARCHAR(50) DEFAULT 'success'
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON roles, departments, employees, role_hierarchy, employee_assignments, user_permissions, department_budget TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT UPDATE ON SEQUENCE roles_role_id_seq, departments_department_id_seq, employees_employee_id_seq, role_hierarchy_hierarchy_id_seq, employee_assignments_assignment_id_seq, user_permissions_permission_id_seq, department_budget_budget_id_seq TO app_user;

GRANT SELECT ON roles, departments, employees, role_hierarchy, employee_assignments, user_permissions, department_budget, audit_logs TO app_viewer;

GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;
GRANT INSERT ON TABLE audit_logs TO app_user;
GRANT SELECT ON TABLE audit_logs TO app_viewer;

INSERT INTO roles (role_name, description) VALUES ('System Administrator', 'Full system access and management capabilities');
INSERT INTO roles (role_name, description) VALUES ('Department Manager', 'Manage department operations and staff');
INSERT INTO roles (role_name, description) VALUES ('Employee', 'Standard employee access');
INSERT INTO roles (role_name, description) VALUES ('Viewer', 'Read-only access to system');

INSERT INTO departments (department_name, department_code, head_of_department, budget_allocation, location) VALUES ('Human Resources', 'HR', 'John Smith', 500000.00, 'Building A, Floor 2');
INSERT INTO departments (department_name, department_code, head_of_department, budget_allocation, location) VALUES ('Information Technology', 'IT', 'Sarah Johnson', 1200000.00, 'Building B, Floor 3');
INSERT INTO departments (department_name, department_code, head_of_department, budget_allocation, location) VALUES ('Finance', 'FIN', 'Michael Brown', 750000.00, 'Building A, Floor 4');
INSERT INTO departments (department_name, department_code, head_of_department, budget_allocation, location) VALUES ('Operations', 'OPS', 'Emma Davis', 900000.00, 'Building C, Floor 1');

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, date_of_birth, employee_status) VALUES ('John', 'Smith', 'john.smith@company.com', '555-0101', 1, '2020-01-15', 95000.00, '1985-03-20', 'active');
INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, date_of_birth, employee_status) VALUES ('Sarah', 'Johnson', 'sarah.johnson@company.com', '555-0102', 2, '2019-06-10', 125000.00, '1988-07-14', 'active');
INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, date_of_birth, employee_status) VALUES ('Michael', 'Brown', 'michael.brown@company.com', '555-0103', 3, '2021-02-01', 110000.00, '1990-11-05', 'active');
INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, date_of_birth, employee_status) VALUES ('Emma', 'Davis', 'emma.davis@company.com', '555-0104', 4, '2020-09-20', 105000.00, '1992-04-10', 'active');

INSERT INTO employee_assignments (employee_id, role_id, assignment_start_date, is_primary_assignment, assignment_reason) VALUES (1, 1, '2020-01-15', true, 'Initial system administrator assignment');
INSERT INTO employee_assignments (employee_id, role_id, assignment_start_date, is_primary_assignment, assignment_reason) VALUES (2, 2, '2019-06-10', true, 'Department manager role for IT');
INSERT INTO employee_assignments (employee_id, role_id, assignment_start_date, is_primary_assignment, assignment_reason) VALUES (3, 2, '2021-02-01', true, 'Department manager role for Finance');
INSERT INTO employee_assignments (employee_id, role_id, assignment_start_date, is_primary_assignment, assignment_reason) VALUES (4, 3, '2020-09-20', true, 'Employee role in Operations');

INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_allowed) VALUES (1, 'ADMIN_ACCESS', 'Full administrative access to all system resources', 'SYSTEM', 'ALL');
INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_allowed) VALUES (2, 'MANAGE_EMPLOYEES', 'Ability to manage employees within assigned department', 'EMPLOYEE', 'CREATE,READ,UPDATE');
INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_allowed) VALUES (3, 'VIEW_DEPARTMENT', 'Ability to view department information', 'DEPARTMENT', 'READ');
INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_allowed) VALUES (4, 'VIEW_REPORTS', 'Ability to view reports only', 'REPORT', 'READ');

INSERT INTO role_hierarchy (parent_role_id, child_role_id, hierarchy_level) VALUES (1, 2, 1);
INSERT INTO role_hierarchy (parent_role_id, child_role_id, hierarchy_level) VALUES (2, 3, 2);
INSERT INTO role_hierarchy (parent_role_id, child_role_id, hierarchy_level) VALUES (1, 3, 2);

INSERT INTO department_budget (department_id, fiscal_year, allocated_amount, spent_amount, remaining_amount) VALUES (1, 2024, 500000.00, 150000.00, 350000.00);
INSERT INTO department_budget (department_id, fiscal_year, allocated_amount, spent_amount, remaining_amount) VALUES (2, 2024, 1200000.00, 450000.00, 750000.00);
INSERT INTO department_budget (department_id, fiscal_year, allocated_amount, spent_amount, remaining_amount) VALUES (3, 2024, 750000.00, 200000.00, 550000.00);
INSERT INTO department_budget (department_id, fiscal_year, allocated_amount, spent_amount, remaining_amount) VALUES (4, 2024, 900000.00, 300000.00, 600000.00);

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin, app_user, app_viewer;