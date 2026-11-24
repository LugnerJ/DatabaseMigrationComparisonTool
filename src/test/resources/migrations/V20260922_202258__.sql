DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_description TEXT,
    department_location VARCHAR(255),
    department_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_active_department BOOLEAN NOT NULL DEFAULT TRUE,
    department_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    employee_first_name VARCHAR(100) NOT NULL,
    employee_last_name VARCHAR(100) NOT NULL,
    employee_email VARCHAR(255) NOT NULL UNIQUE,
    employee_phone_number VARCHAR(30),
    employee_hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_job_title VARCHAR(150),
    employee_salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    employee_department_id BIGINT,
    employee_manager_id BIGINT,
    employee_is_active BOOLEAN NOT NULL DEFAULT TRUE,
    employee_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    employee_updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department FOREIGN KEY (employee_department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_employee_manager FOREIGN KEY (employee_manager_id) REFERENCES employees (employee_id)
);

CREATE TABLE projects (
    project_id BIGSERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    project_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    project_owner_department_id BIGINT,
    project_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    project_updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_project_owner_department FOREIGN KEY (project_owner_department_id) REFERENCES departments (department_id)
);

CREATE TABLE employee_projects (
    employee_project_id BIGSERIAL PRIMARY KEY,
    employee_project_employee_id BIGINT NOT NULL,
    employee_project_project_id BIGINT NOT NULL,
    employee_project_role VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    employee_project_allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    employee_project_assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    employee_project_unassigned_at TIMESTAMP WITHOUT TIME ZONE,
    CONSTRAINT fk_employee_project_employee FOREIGN KEY (employee_project_employee_id) REFERENCES employees (employee_id),
    CONSTRAINT fk_employee_project_project FOREIGN KEY (employee_project_project_id) REFERENCES projects (project_id),
    CONSTRAINT uq_employee_project_pair UNIQUE (employee_project_employee_id, employee_project_project_id)
);

CREATE TABLE audit_log (
    audit_log_id BIGSERIAL PRIMARY KEY,
    audit_log_table_name VARCHAR(150) NOT NULL,
    audit_log_operation_type VARCHAR(20) NOT NULL,
    audit_log_record_id BIGINT,
    audit_log_changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    audit_log_change_description TEXT,
    audit_log_created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE employee_projects OWNER TO app_admin;
ALTER TABLE audit_log OWNER TO app_admin;

GRANT USAGE ON SCHEMA public TO app_admin, app_readwrite, app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employee_projects TO app_readwrite;
GRANT SELECT, INSERT ON TABLE audit_log TO app_readwrite;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE employee_projects TO app_readonly;
GRANT SELECT ON TABLE audit_log TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

REVOKE INSERT, UPDATE, DELETE ON TABLE departments FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON TABLE employees FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON TABLE projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON TABLE employee_projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_log FROM app_readonly;