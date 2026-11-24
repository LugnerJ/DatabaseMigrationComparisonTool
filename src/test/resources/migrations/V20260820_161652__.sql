DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

ALTER TABLE departments ADD CONSTRAINT fk_dept_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    project_status VARCHAR(50) DEFAULT 'PLANNING',
    priority_level VARCHAR(20) DEFAULT 'MEDIUM',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_on_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) NOT NULL,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    assignment_date DATE NOT NULL,
    expiry_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    resource_name VARCHAR(255) NOT NULL,
    permission_type VARCHAR(50) NOT NULL,
    grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    expiry_date TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    modified_by VARCHAR(100),
    modification_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_modification_timestamp ON audit_log(modification_timestamp);
CREATE INDEX idx_user_permissions_user_name ON user_permissions(user_name);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT ON audit_log TO app_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

INSERT INTO departments (department_name, department_code, budget_allocation, is_active) VALUES ('Engineering', 'ENG', 500000.00, TRUE);
INSERT INTO departments (department_name, department_code, budget_allocation, is_active) VALUES ('Human Resources', 'HR', 200000.00, TRUE);
INSERT INTO departments (department_name, department_code, budget_allocation, is_active) VALUES ('Finance', 'FIN', 300000.00, TRUE);
INSERT INTO departments (department_name, department_code, budget_allocation, is_active) VALUES ('Sales', 'SAL', 400000.00, TRUE);

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, employment_status, is_active) VALUES ('John', 'Smith', 'john.smith@company.com', '+1-555-0101', 1, '2020-01-15', 95000.00, 'ACTIVE', TRUE);
INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, employment_status, is_active) VALUES ('Sarah', 'Johnson', 'sarah.johnson@company.com', '+1-555-0102', 2, '2019-03-22', 75000.00, 'ACTIVE', TRUE);
INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, employment_status, is_active) VALUES ('Michael', 'Williams', 'michael.williams@company.com', '+1-555-0103', 3, '2021-06-10', 85000.00, 'ACTIVE', TRUE);
INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary, employment_status, is_active) VALUES ('Emily', 'Brown', 'emily.brown@company.com', '+1-555-0104', 4, '2020-11-05', 80000.00, 'ACTIVE', TRUE);

UPDATE departments SET manager_id = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 2 WHERE department_id = 2;
UPDATE departments SET manager_id = 3 WHERE department_id = 3;
UPDATE departments SET manager_id = 4 WHERE department_id = 4;

INSERT INTO projects (project_name, project_description, department_id, start_date, end_date, budget, project_status, priority_level, is_active) VALUES ('Mobile App Development', 'Development of cross-platform mobile application', 1, '2024-01-01', '2024-12-31', 150000.00, 'IN_PROGRESS', 'HIGH', TRUE);
INSERT INTO projects (project_name, project_description, department_id, start_date, end_date, budget, project_status, priority_level, is_active) VALUES ('Infrastructure Upgrade', 'Upgrade company infrastructure and security systems', 1, '2024-02-01', '2024-10-31', 200000.00, 'IN_PROGRESS', 'HIGH', TRUE);
INSERT INTO projects (project_name, project_description, department_id, start_date, budget, project_status, priority_level, is_active) VALUES ('Employee Training Program', 'Comprehensive training and development initiative', 2, '2024-03-01', 50000.00, 'PLANNING', 'MEDIUM', TRUE);

INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, assignment_start_date, assignment_end_date) VALUES (1, 1, 'Project Lead', 100.00, '2024-01-01', '2024-12-31');
INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, assignment_start_date, assignment_end_date) VALUES (2, 1, 'Senior Developer', 50.00, '2024-02-01', '2024-10-31');
INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, assignment_start_date) VALUES (3, 2, 'Program Manager', 75.00, '2024-03-01');

INSERT INTO role_assignments (employee_id, role_name, assignment_date, is_active) VALUES (1, 'Senior Engineer', '2023-06-01', TRUE);
INSERT INTO role_assignments (employee_id, role_name, assignment_date, is_active) VALUES (2, 'HR Manager', '2022-01-15', TRUE);
INSERT INTO role_assignments (employee_id, role_name, assignment_date, is_active) VALUES (3, 'Finance Lead', '2023-09-01', TRUE);

INSERT INTO user_permissions (user_name, resource_type, resource_name, permission_type, granted_by, is_active) VALUES ('app_admin', 'TABLE', 'departments', 'ALL', 'system', TRUE);
INSERT INTO user_permissions (user_name, resource_type, resource_name, permission_type, granted_by, is_active) VALUES ('app_user', 'TABLE', 'employees', 'SELECT', 'system', TRUE);
INSERT INTO user_permissions (user_name, resource_type, resource_name, permission_type, granted_by, is_active) VALUES ('app_readonly', 'TABLE', 'audit_log', 'SELECT', 'system', TRUE);

COMMIT;