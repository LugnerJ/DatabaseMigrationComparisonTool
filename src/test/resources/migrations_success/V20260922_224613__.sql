DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service;
CREATE ROLE app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_service;
CREATE ROLE audit_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    location VARCHAR(200),
    annual_budget NUMERIC(15,2) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_departments_budget_positive CHECK (annual_budget >= 0)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id INTEGER,
    manager_id INTEGER,
    job_title VARCHAR(120) NOT NULL DEFAULT 'Unassigned',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_employees_salary_positive CHECK (salary >= 0)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER,
    project_owner INTEGER,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15,2) NOT NULL DEFAULT 0,
    status VARCHAR(50) NOT NULL DEFAULT 'planned',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_projects_budget_positive CHECK (budget >= 0),
    CONSTRAINT chk_projects_status_values CHECK (status IN ('planned', 'active', 'completed', 'cancelled'))
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    assigned_to INTEGER,
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    priority INTEGER NOT NULL DEFAULT 1,
    is_completed BOOLEAN NOT NULL DEFAULT FALSE,
    due_date DATE,
    estimated_hours NUMERIC(6,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_tasks_priority_range CHECK (priority BETWEEN 1 AND 5),
    CONSTRAINT chk_tasks_hours_positive CHECK (estimated_hours >= 0)
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT,
    CONSTRAINT chk_audit_operation_values CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE'))
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE projects ADD CONSTRAINT fk_projects_owner FOREIGN KEY (project_owner) REFERENCES employees(employee_id);

ALTER TABLE tasks ADD CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE tasks ADD CONSTRAINT fk_tasks_employee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id);

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_manager_id;
CREATE INDEX idx_employees_manager_id ON employees (manager_id);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_tasks_project_id;
CREATE INDEX idx_tasks_project_id ON tasks (project_id);

DROP INDEX IF EXISTS idx_tasks_assigned_to;
CREATE INDEX idx_tasks_assigned_to ON tasks (assigned_to);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

GRANT ALL PRIVILEGES ON departments TO hr_admin;
GRANT ALL PRIVILEGES ON employees TO hr_admin;
GRANT ALL PRIVILEGES ON projects TO hr_admin;
GRANT ALL PRIVILEGES ON tasks TO hr_admin;
GRANT ALL PRIVILEGES ON audit_log TO hr_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;

GRANT SELECT ON departments TO hr_readonly;
GRANT SELECT ON employees TO hr_readonly;
GRANT SELECT ON projects TO hr_readonly;
GRANT SELECT ON tasks TO hr_readonly;
GRANT SELECT ON audit_log TO hr_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_service;
GRANT SELECT, INSERT, UPDATE ON employees TO app_service;
GRANT SELECT, INSERT, UPDATE ON projects TO app_service;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_service;
GRANT SELECT, INSERT ON audit_log TO app_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service;

GRANT SELECT, INSERT ON audit_log TO audit_service;

GRANT USAGE ON SCHEMA public TO hr_admin;
GRANT USAGE ON SCHEMA public TO hr_readonly;
GRANT USAGE ON SCHEMA public TO app_service;
GRANT USAGE ON SCHEMA public TO audit_service;