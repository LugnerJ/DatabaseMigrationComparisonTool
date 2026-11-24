DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_auditor;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS permissions;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    location VARCHAR(200),
    budget NUMERIC(14,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(100) NOT NULL UNIQUE,
    permission_description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
    role_id INTEGER NOT NULL,
    permission_id INTEGER NOT NULL,
    granted_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (role_id, permission_id)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    role_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(14,2) DEFAULT 0.00,
    department_id INTEGER,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(6,2) DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

ALTER TABLE role_permissions ADD CONSTRAINT fk_role_permissions_role FOREIGN KEY (role_id) REFERENCES roles(role_id);
ALTER TABLE role_permissions ADD CONSTRAINT fk_role_permissions_permission FOREIGN KEY (permission_id) REFERENCES permissions(permission_id);

ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_role FOREIGN KEY (role_id) REFERENCES roles(role_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE employee_projects ADD CONSTRAINT fk_employee_projects_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);
ALTER TABLE employee_projects ADD CONSTRAINT fk_employee_projects_project FOREIGN KEY (project_id) REFERENCES projects(project_id);

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_role_id ON employees (role_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log (changed_at);

INSERT INTO roles (role_name, role_description) VALUES ('Administrator', 'Full system access with all privileges');
INSERT INTO roles (role_name, role_description) VALUES ('Manager', 'Departmental management access');
INSERT INTO roles (role_name, role_description) VALUES ('Employee', 'Standard employee access level');
INSERT INTO roles (role_name, role_description) VALUES ('Auditor', 'Read only access for audit purposes');

INSERT INTO permissions (permission_name, permission_description) VALUES ('CREATE_RECORD', 'Ability to create new records in the system');
INSERT INTO permissions (permission_name, permission_description) VALUES ('READ_RECORD', 'Ability to read existing records in the system');
INSERT INTO permissions (permission_name, permission_description) VALUES ('UPDATE_RECORD', 'Ability to update existing records in the system');
INSERT INTO permissions (permission_name, permission_description) VALUES ('DELETE_RECORD', 'Ability to delete existing records in the system');

GRANT USAGE ON SCHEMA public TO app_admin, app_readwrite, app_readonly, app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, roles, permissions, role_permissions, employees, projects, employee_projects TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT SELECT ON departments, roles, permissions, role_permissions, employees, projects, employee_projects TO app_readonly;

GRANT SELECT ON audit_log TO app_auditor;
GRANT SELECT ON departments, employees, projects TO app_auditor;

REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_readwrite;
REVOKE ALL ON employees FROM app_readonly;
GRANT SELECT (employee_id, first_name, last_name, email, department_id, is_active) ON employees TO app_readonly;

REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;