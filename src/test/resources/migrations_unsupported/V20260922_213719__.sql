DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS salary_history CASCADE;

DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS project_manager;
DROP ROLE IF EXISTS readonly_user;
DROP ROLE IF EXISTS app_service_account;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE project_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_service_account WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location_city VARCHAR(100),
    location_country VARCHAR(100),
    budget_allocated NUMERIC(14,2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER,
    base_salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    commission_percentage NUMERIC(5,2) DEFAULT 0.00,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_code VARCHAR(50) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    project_manager_id INTEGER REFERENCES employees(employee_id),
    start_date DATE NOT NULL,
    end_date DATE,
    project_status VARCHAR(50) DEFAULT 'PLANNED',
    total_budget NUMERIC(15,2) DEFAULT 0.00,
    actual_cost NUMERIC(15,2) DEFAULT 0.00,
    priority_level INTEGER DEFAULT 3,
    is_billable BOOLEAN DEFAULT TRUE,
    client_name VARCHAR(200),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_status VARCHAR(50) DEFAULT 'OPEN',
    estimated_hours NUMERIC(8,2) DEFAULT 0.00,
    actual_hours NUMERIC(8,2) DEFAULT 0.00,
    due_date DATE,
    completion_date DATE,
    priority VARCHAR(20) DEFAULT 'MEDIUM',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(150),
    allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
    assigned_date DATE DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    is_current_assignment BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salary_history (
    salary_history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    previous_salary NUMERIC(12,2),
    new_salary NUMERIC(12,2) NOT NULL,
    change_reason VARCHAR(255),
    changed_by VARCHAR(150),
    effective_date DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    changed_by VARCHAR(150),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    application_source VARCHAR(100) DEFAULT 'MANUAL'
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

GRANT CONNECT ON DATABASE postgres TO hr_admin, project_manager, readonly_user, app_service_account;

GRANT ALL PRIVILEGES ON TABLE departments TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE salary_history TO hr_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO project_manager;
GRANT SELECT ON TABLE employees TO project_manager;
GRANT SELECT ON TABLE departments TO project_manager;
GRANT SELECT, INSERT ON TABLE audit_log TO project_manager;

GRANT SELECT ON TABLE departments TO readonly_user;
GRANT SELECT ON TABLE employees TO readonly_user;
GRANT SELECT ON TABLE projects TO readonly_user;
GRANT SELECT ON TABLE project_tasks TO readonly_user;
GRANT SELECT ON TABLE employee_projects TO readonly_user;
GRANT SELECT ON TABLE salary_history TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_service_account;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO app_service_account;
GRANT SELECT, INSERT ON TABLE salary_history TO app_service_account;
GRANT SELECT, INSERT ON TABLE audit_log TO app_service_account;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_account;

REVOKE ALL PRIVILEGES ON TABLE salary_history FROM readonly_user;
GRANT SELECT (salary_history_id, employee_id, effective_date, change_reason) ON TABLE salary_history TO readonly_user;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_manager_id ON projects(project_manager_id);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects(project_id);
CREATE INDEX idx_salary_history_employee_id ON salary_history(employee_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_record_id ON audit_log(record_id);

ALTER TABLE departments ADD CONSTRAINT uq_department_code UNIQUE (department_code);
ALTER TABLE employees ADD CONSTRAINT uq_employee_email UNIQUE (email_address);
ALTER TABLE projects ADD CONSTRAINT uq_project_code UNIQUE (project_code);