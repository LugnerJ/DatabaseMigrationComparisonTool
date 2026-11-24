DROP DATABASE IF EXISTS analytics_db;
CREATE DATABASE analytics_db;
COMMIT;

DROP TABLE IF EXISTS hr_management.audit_log;
DROP TABLE IF EXISTS hr_management.salary_history;
DROP TABLE IF EXISTS hr_management.employee_projects;
DROP TABLE IF EXISTS hr_management.projects;
DROP TABLE IF EXISTS hr_management.employees;
DROP TABLE IF EXISTS hr_management.departments;
DROP SCHEMA IF EXISTS hr_management;
CREATE SCHEMA hr_management;
COMMIT;

CREATE TABLE hr_management.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(150) DEFAULT 'Unknown',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(14,2) DEFAULT 0.00 CHECK (budget >= 0)
);

CREATE TABLE hr_management.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(60) NOT NULL,
    last_name VARCHAR(60) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    department_id INTEGER,
    manager_id INTEGER,
    salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE hr_management.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (status IN ('PLANNED','ACTIVE','COMPLETED','CANCELLED')),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE hr_management.employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_on_project VARCHAR(80) DEFAULT 'Contributor',
    allocated_hours NUMERIC(6,2) DEFAULT 0 CHECK (allocated_hours >= 0),
    assigned_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE hr_management.salary_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    old_salary NUMERIC(12,2),
    new_salary NUMERIC(12,2) NOT NULL,
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    reason TEXT
);

CREATE TABLE hr_management.audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL CHECK (operation IN ('INSERT','UPDATE','DELETE')),
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
COMMIT;

ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES hr_management.departments(department_id);
ALTER TABLE hr_management.employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES hr_management.employees(employee_id);
ALTER TABLE hr_management.projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES hr_management.departments(department_id);
ALTER TABLE hr_management.employee_projects
    ADD CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees(employee_id);
ALTER TABLE hr_management.employee_projects
    ADD CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES hr_management.projects(project_id);
ALTER TABLE hr_management.salary_history
    ADD CONSTRAINT fk_sh_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees(employee_id);
COMMIT;

DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_read_user;
DROP ROLE IF EXISTS hr_write_user;

CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
COMMIT;

GRANT USAGE ON SCHEMA hr_management TO hr_admin_user, hr_read_user, hr_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO hr_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA hr_management TO hr_read_user;

GRANT SELECT, INSERT, UPDATE ON hr_management.employees TO hr_write_user;
GRANT SELECT, INSERT, UPDATE ON hr_management.projects TO hr_write_user;
GRANT SELECT, INSERT, UPDATE ON hr_management.employee_projects TO hr_write_user;
GRANT SELECT, INSERT, UPDATE ON hr_management.salary_history TO hr_write_user;

REVOKE DELETE ON hr_management.employees FROM hr_write_user;
REVOKE DELETE ON hr_management.projects FROM hr_write_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin_user, hr_write_user;
COMMIT;

INSERT INTO hr_management.departments (department_name, location, budget) VALUES
('Engineering', 'Berlin', 500000.00),
('Marketing', 'Paris', 250000.00),
('Human Resources', 'Madrid', 150000.00),
('Sales', 'Rome', 300000.00);

INSERT INTO hr_management.employees (first_name, last_name, email, department_id, salary) VALUES
('Alice','Johnson','alice.johnson@example.com',1,95000.00),
('Bob','Smith','bob.smith@example.com',1,87000.00),
('Carol','Williams','carol.williams@example.com',2,72000.00),
('David','Brown','david.brown@example.com',3,68000.00),
('Eve','Davis','eve.davis@example.com',4,71000.00);

UPDATE hr_management.employees SET manager_id = 1 WHERE employee_id IN (2,3);

INSERT INTO hr_management.projects (project_name, department_id, status) VALUES
('Next-Gen Platform Rollout', 1, 'ACTIVE'),
('Global Marketing Campaign', 2, 'PLANNED');

INSERT INTO hr_management.employee_projects (employee_id, project_id, role_on_project, allocated_hours) VALUES
(1,1,'Lead Engineer', 120.50),
(2,1,'Backend Developer', 95.00),
(3,2,'Campaign Manager', 80.00);

INSERT INTO hr_management.salary_history (employee_id, old_salary, new_salary, reason) VALUES
(1, 90000.00, 95000.00, 'Annual performance increase'),
(3, 68000.00, 72000.00, 'Promotion to senior role');

INSERT INTO hr_management.audit_log (table_name, operation, performed_by, details) VALUES
('employees','INSERT', CURRENT_USER, 'Initial employee data load'),
('departments','INSERT', CURRENT_USER, 'Initial department data load');

COMMIT;