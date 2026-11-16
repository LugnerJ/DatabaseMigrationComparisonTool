DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP SCHEMA IF EXISTS hr_management CASCADE;
CREATE SCHEMA hr_management;

DROP TABLE IF EXISTS hr_management.departments CASCADE;
CREATE TABLE hr_management.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    location VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

DROP TABLE IF EXISTS hr_management.employees CASCADE;
CREATE TABLE hr_management.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id INTEGER,
    manager_id BIGINT,
    job_title VARCHAR(150) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES hr_management.departments(department_id) ON DELETE CASCADE,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES hr_management.employees(employee_id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS hr_management.projects CASCADE;
CREATE TABLE hr_management.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0 CHECK (budget >= 0),
    department_id INTEGER,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED' CHECK (status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES hr_management.departments(department_id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS hr_management.employee_projects CASCADE;
CREATE TABLE hr_management.employee_projects (
    employee_id BIGINT NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees(employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES hr_management.projects(project_id) ON DELETE CASCADE
);

DROP TABLE IF EXISTS hr_management.audit_log CASCADE;
CREATE TABLE hr_management.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(100) NOT NULL,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

DROP TABLE IF EXISTS hr_management.salary_history CASCADE;
CREATE TABLE hr_management.salary_history (
    salary_history_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    previous_salary NUMERIC(12,2) NOT NULL,
    new_salary NUMERIC(12,2) NOT NULL,
    change_reason VARCHAR(255),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_salary_history_employee FOREIGN KEY (employee_id) REFERENCES hr_management.employees(employee_id) ON DELETE CASCADE
);

CREATE INDEX idx_employees_department_id ON hr_management.employees(department_id);
CREATE INDEX idx_employees_manager_id ON hr_management.employees(manager_id);
CREATE INDEX idx_employees_email ON hr_management.employees(email);
CREATE INDEX idx_employees_hire_date ON hr_management.employees(hire_date);
CREATE INDEX idx_projects_department_id ON hr_management.projects(department_id);
CREATE INDEX idx_projects_status ON hr_management.projects(status);
CREATE INDEX idx_employee_projects_project_id ON hr_management.employee_projects(project_id);
CREATE INDEX idx_employee_projects_employee_id ON hr_management.employee_projects(employee_id);
CREATE INDEX idx_audit_log_table_name ON hr_management.audit_log(table_name);
CREATE INDEX idx_audit_log_changed_at ON hr_management.audit_log(changed_at);
CREATE INDEX idx_salary_history_employee_id ON hr_management.salary_history(employee_id);

ALTER TABLE hr_management.employees ADD COLUMN termination_date DATE;
ALTER TABLE hr_management.departments ADD COLUMN budget_allocated NUMERIC(14,2) DEFAULT 0;
ALTER TABLE hr_management.projects ADD COLUMN priority_level INTEGER DEFAULT 1;

GRANT USAGE ON SCHEMA hr_management TO hr_admin, hr_readonly, hr_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr_management TO hr_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr_management TO hr_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA hr_management TO hr_readonly;

GRANT SELECT, INSERT, UPDATE ON hr_management.employees TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON hr_management.departments TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON hr_management.projects TO hr_writer;
GRANT SELECT, INSERT, UPDATE ON hr_management.employee_projects TO hr_writer;
GRANT SELECT, INSERT ON hr_management.audit_log TO hr_writer;
GRANT SELECT, INSERT ON hr_management.salary_history TO hr_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr_management TO hr_writer;

REVOKE ALL PRIVILEGES ON hr_management.audit_log FROM hr_readonly;
GRANT SELECT ON hr_management.audit_log TO hr_readonly;

REVOKE ALL PRIVILEGES ON hr_management.salary_history FROM hr_readonly;
GRANT SELECT ON hr_management.salary_history TO hr_readonly;