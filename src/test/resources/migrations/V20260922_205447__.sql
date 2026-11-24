DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS hr_readonly;
DROP ROLE IF EXISTS hr_readwrite;
DROP ROLE IF EXISTS hr_app_service;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_app_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location VARCHAR(255),
    annual_budget NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150),
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    project_status VARCHAR(30) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','ON_HOLD','COMPLETED','CANCELLED')),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER,
    task_status VARCHAR(30) NOT NULL DEFAULT 'OPEN' CHECK (task_status IN ('OPEN','IN_PROGRESS','REVIEW','DONE','BLOCKED')),
    task_priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM' CHECK (task_priority IN ('LOW','MEDIUM','HIGH','CRITICAL')),
    due_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_in_task VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_logged NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data_snapshot TEXT,
    new_data_snapshot TEXT
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);
ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE tasks ADD CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects(project_id);
ALTER TABLE tasks ADD CONSTRAINT fk_tasks_employee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id);
ALTER TABLE task_assignments ADD CONSTRAINT fk_task_assignments_task FOREIGN KEY (task_id) REFERENCES tasks(task_id);
ALTER TABLE task_assignments ADD CONSTRAINT fk_task_assignments_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_task_assignments_task_id ON task_assignments(task_id);
CREATE INDEX idx_task_assignments_employee_id ON task_assignments(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM hr_readonly;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM hr_readwrite;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM hr_app_service;

GRANT USAGE ON SCHEMA public TO hr_admin, hr_readonly, hr_readwrite, hr_app_service;

GRANT SELECT ON departments, employees, projects, tasks, task_assignments, audit_logs TO hr_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, tasks, task_assignments TO hr_readwrite;
GRANT SELECT ON audit_logs TO hr_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, tasks, task_assignments, audit_logs TO hr_app_service;

GRANT ALL PRIVILEGES ON departments, employees, projects, tasks, task_assignments, audit_logs TO hr_admin;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_readwrite, hr_app_service, hr_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_readwrite, hr_app_service, hr_admin;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_readwrite, hr_app_service, hr_admin;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO hr_readwrite, hr_app_service, hr_admin;
GRANT USAGE, SELECT ON SEQUENCE task_assignments_assignment_id_seq TO hr_readwrite, hr_app_service, hr_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO hr_app_service, hr_admin;