DROP DATABASE IF EXISTS corporate_platform;
CREATE DATABASE corporate_platform;

COMMIT;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_editor;
CREATE ROLE app_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

COMMIT;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(120) NOT NULL,
    location VARCHAR(160),
    budget_allocated NUMERIC(14,2) DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    updated_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(160) UNIQUE NOT NULL,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(14,2) DEFAULT 0,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_in_project VARCHAR(120),
    hours_allocated NUMERIC(6,2) DEFAULT 0,
    assigned_at TIMESTAMP NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(120) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(120) NOT NULL DEFAULT current_user,
    changed_at TIMESTAMP NOT NULL DEFAULT now(),
    old_data TEXT,
    new_data TEXT
);

COMMIT;

ALTER TABLE employees
    ADD COLUMN status VARCHAR(30) NOT NULL DEFAULT 'active';

ALTER TABLE employees
    ADD COLUMN termination_date DATE;

ALTER TABLE projects
    ADD COLUMN priority_level VARCHAR(20) NOT NULL DEFAULT 'medium';

ALTER TABLE departments
    ADD COLUMN cost_center_code VARCHAR(50);

ALTER TABLE audit_log
    ADD COLUMN client_application VARCHAR(100);

COMMIT;

DROP INDEX IF EXISTS idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON employees (department_id);

DROP INDEX IF EXISTS idx_employees_email;
CREATE INDEX idx_employees_email ON employees (email);

DROP INDEX IF EXISTS idx_projects_department_id;
CREATE INDEX idx_projects_department_id ON projects (department_id);

DROP INDEX IF EXISTS idx_employee_projects_project_id;
CREATE INDEX idx_employee_projects_project_id ON employee_projects (project_id);

DROP INDEX IF EXISTS idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

COMMIT;

INSERT INTO departments (department_name, location, budget_allocated, cost_center_code)
VALUES
    ('Engineering', 'Berlin', 500000.00, 'CC-ENG-001'),
    ('Human Resources', 'Munich', 150000.00, 'CC-HR-002'),
    ('Sales', 'Hamburg', 300000.00, 'CC-SAL-003'),
    ('Finance', 'Frankfurt', 250000.00, 'CC-FIN-004');

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id)
VALUES
    ('Anna', 'Schmidt', 'anna.schmidt@corp.example', '+49-170-1111111', '2020-01-15', 65000.00, 1),
    ('Lukas', 'Weber', 'lukas.weber@corp.example', '+49-170-2222222', '2019-03-01', 72000.00, 1),
    ('Sophie', 'Klein', 'sophie.klein@corp.example', '+49-170-3333333', '2021-06-10', 58000.00, 2),
    ('Max', 'Fischer', 'max.fischer@corp.example', '+49-170-4444444', '2018-09-23', 81000.00, 3),
    ('Laura', 'Wolf', 'laura.wolf@corp.example', '+49-170-5555555', '2022-02-05', 62000.00, 4);

INSERT INTO projects (project_name, description, start_date, end_date, budget, department_id, priority_level)
VALUES
    ('Platform Migration', 'Migrate legacy systems to cloud infrastructure', '2023-01-01', '2023-12-31', 200000.00, 1, 'high'),
    ('Recruitment Drive', 'Company wide hiring initiative', '2023-03-01', '2023-09-30', 50000.00, 2, 'medium'),
    ('Sales Expansion EU', 'Expand sales operations across Europe', '2023-04-01', '2024-03-31', 150000.00, 3, 'high');

INSERT INTO employee_projects (employee_id, project_id, role_in_project, hours_allocated)
VALUES
    (1, 1, 'Lead Developer', 400.00),
    (2, 1, 'Backend Developer', 350.00),
    (3, 2, 'HR Coordinator', 200.00),
    (4, 3, 'Sales Manager', 300.00),
    (5, 3, 'Financial Analyst', 150.00);

COMMIT;

GRANT CONNECT ON DATABASE corporate_platform TO app_readonly, app_editor, app_auditor;

GRANT USAGE ON SCHEMA public TO app_admin, app_editor, app_readonly, app_auditor;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT SELECT ON audit_log TO app_auditor;

GRANT SELECT, INSERT, UPDATE ON departments TO app_editor;
GRANT SELECT, INSERT, UPDATE ON employees TO app_editor;
GRANT SELECT, INSERT, UPDATE ON projects TO app_editor;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_editor;

GRANT INSERT ON audit_log TO app_editor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_editor;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

REVOKE DELETE ON employees FROM app_editor;
REVOKE DELETE ON departments FROM app_editor;
REVOKE DELETE ON projects FROM app_editor;

COMMIT;