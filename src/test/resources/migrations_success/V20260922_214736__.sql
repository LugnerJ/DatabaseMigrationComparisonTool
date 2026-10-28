DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS project_manager_user;
DROP ROLE IF EXISTS readonly_user;

CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE project_manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    location VARCHAR(200),
    cost_center VARCHAR(50),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    termination_date DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id INTEGER,
    manager_id INTEGER,
    job_title VARCHAR(150),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    department_id INTEGER,
    priority_level INTEGER NOT NULL DEFAULT 1,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER,
    status VARCHAR(50) NOT NULL DEFAULT 'OPEN',
    priority INTEGER NOT NULL DEFAULT 1,
    estimated_hours NUMERIC(6,2) NOT NULL DEFAULT 0,
    due_date DATE,
    completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    role_in_project VARCHAR(100) NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    hours_allocated NUMERIC(6,2) NOT NULL DEFAULT 0,
    is_lead BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    record_identifier VARCHAR(100),
    changed_by VARCHAR(150) NOT NULL,
    change_description TEXT,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE tasks ADD CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE tasks ADD CONSTRAINT fk_tasks_employee FOREIGN KEY (assigned_to) REFERENCES employees(employee_id);

ALTER TABLE employee_projects ADD CONSTRAINT fk_ep_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE employee_projects ADD CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE employees ADD CONSTRAINT uq_employees_email UNIQUE (email);

ALTER TABLE departments ADD CONSTRAINT uq_departments_code UNIQUE (department_code);

GRANT USAGE ON SCHEMA public TO hr_admin_user;
GRANT USAGE ON SCHEMA public TO project_manager_user;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO project_manager_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON tasks TO readonly_user;
GRANT SELECT ON employee_projects TO readonly_user;
GRANT SELECT ON audit_log TO readonly_user;

GRANT SELECT, INSERT ON audit_log TO hr_admin_user;
GRANT SELECT, INSERT ON audit_log TO project_manager_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

REVOKE DELETE ON audit_log FROM hr_admin_user;
REVOKE DELETE ON audit_log FROM project_manager_user;
REVOKE INSERT, UPDATE, DELETE ON departments FROM readonly_user;
REVOKE INSERT, UPDATE, DELETE ON employees FROM readonly_user;
REVOKE INSERT, UPDATE, DELETE ON projects FROM readonly_user;
REVOKE INSERT, UPDATE, DELETE ON tasks FROM readonly_user;
REVOKE INSERT, UPDATE, DELETE ON employee_projects FROM readonly_user;