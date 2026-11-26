DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_roles;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    security_level INTEGER NOT NULL,
    base_salary_multiplier REAL DEFAULT 1.0
);
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    role_id INTEGER REFERENCES company_roles(role_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_name VARCHAR(255),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    user_identifier VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employees TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON company_roles TO reporting_user;
INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Human Resources', 'Building B', 150000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'Finance', 'Building C', 250000.00);
INSERT INTO departments (department_id, name, location, budget) VALUES (4, 'Marketing', 'Building A', 200000.00);
INSERT INTO company_roles (role_id, role_name, security_level, base_salary_multiplier) VALUES (1, 'Junior Dev', 1, 1.0);
INSERT INTO company_roles (role_id, role_name, security_level, base_salary_multiplier) VALUES (2, 'Senior Dev', 3, 1.5);
INSERT INTO company_roles (role_id, role_name, security_level, base_salary_multiplier) VALUES (3, 'Manager', 5, 2.0);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, role_id) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 1, 3);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, role_id) VALUES (2, 'Bob', 'Jones', 'bob@company.com', 1, 2);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, role_id) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 2, 1);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, hours_allocated) VALUES (1, 1, 'Migration V1', 120);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, hours_allocated) VALUES (2, 2, 'Refactoring', 80);
INSERT INTO project_assignments (assignment_id, employee_id, project_name, hours_allocated) VALUES (3, 2, 'API Optimization', 40);
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('CREATE', 'departments', 'admin');
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('CREATE', 'employees', 'admin');
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('CREATE', 'project_assignments', 'admin');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_international BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10,2);
ALTER TABLE project_assignments ADD COLUMN is_completed BOOLEAN;
ALTER TABLE company_roles ADD COLUMN benefits_package_id INTEGER;
ALTER TABLE company_roles ADD COLUMN requires_certification BOOLEAN;
ALTER TABLE company_roles ADD COLUMN annual_bonus_percentage REAL;
ALTER TABLE company_roles ADD COLUMN training_hours_required INTEGER;
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('ALTER', 'employees', 'migration_script');
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('ALTER', 'departments', 'migration_script');
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('ALTER', 'project_assignments', 'migration_script');
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('ALTER', 'company_roles', 'migration_script');
COMMENT ON TABLE employees IS 'Core employee data store';
COMMENT ON TABLE departments IS 'Company organizational unit registry';
COMMENT ON TABLE project_assignments IS 'Mapping of staff to specific active projects';
COMMENT ON TABLE company_roles IS 'Definition of roles and associated security privileges';
COMMENT ON COLUMN employees.email IS 'Primary corporate email address';
COMMENT ON COLUMN departments.budget IS 'Yearly allocated department funding';
COMMENT ON COLUMN project_assignments.hours_allocated IS 'Total hours estimated for current phase';
COMMENT ON COLUMN company_roles.security_level IS 'Rank determining system access rights';
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('COMMENT', 'all_tables', 'migration_script');
SELECT count(*) FROM employees;
SELECT sum(budget) FROM departments;
SELECT avg(hours_allocated) FROM project_assignments;
SELECT max(security_level) FROM company_roles;
INSERT INTO audit_logs (action_type, target_table, user_identifier) VALUES ('READ', 'statistics', 'migration_script')