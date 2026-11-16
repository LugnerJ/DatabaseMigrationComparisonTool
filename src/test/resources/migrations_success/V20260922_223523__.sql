DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id serial PRIMARY KEY,
    department_name varchar(150) NOT NULL UNIQUE,
    location varchar(200),
    cost_center varchar(50),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp NOT NULL DEFAULT now(),
    updated_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id serial PRIMARY KEY,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(255) NOT NULL UNIQUE,
    phone_number varchar(30),
    hire_date date NOT NULL DEFAULT current_date,
    department_id integer,
    manager_id integer,
    salary numeric(12,2) CHECK (salary >= 0),
    status varchar(20) NOT NULL DEFAULT 'ACTIVE',
    created_at timestamp NOT NULL DEFAULT now(),
    updated_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE projects (
    project_id serial PRIMARY KEY,
    project_name varchar(200) NOT NULL,
    description text,
    start_date date NOT NULL DEFAULT current_date,
    end_date date,
    budget numeric(14,2) CHECK (budget >= 0),
    department_id integer,
    status varchar(20) NOT NULL DEFAULT 'PLANNED',
    created_at timestamp NOT NULL DEFAULT now(),
    updated_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE employee_projects (
    employee_id integer NOT NULL,
    project_id integer NOT NULL,
    role_name varchar(100),
    assigned_date date NOT NULL DEFAULT current_date,
    hours_allocated numeric(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE salaries (
    salary_id bigserial PRIMARY KEY,
    employee_id integer NOT NULL,
    amount numeric(12,2) NOT NULL,
    currency varchar(3) NOT NULL DEFAULT 'USD',
    effective_date date NOT NULL DEFAULT current_date,
    end_date date,
    created_at timestamp NOT NULL DEFAULT now()
);

CREATE TABLE audit_log (
    log_id bigserial PRIMARY KEY,
    table_name varchar(100) NOT NULL,
    operation varchar(20) NOT NULL,
    changed_by varchar(100),
    changed_at timestamp NOT NULL DEFAULT now(),
    old_data text,
    new_data text
);

ALTER TABLE employees
    DROP CONSTRAINT IF EXISTS fk_employees_department;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id);

ALTER TABLE employees
    DROP CONSTRAINT IF EXISTS fk_employees_manager;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id)
    REFERENCES employees (employee_id);

ALTER TABLE projects
    DROP CONSTRAINT IF EXISTS fk_projects_department;

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id)
    REFERENCES departments (department_id);

ALTER TABLE employee_projects
    DROP CONSTRAINT IF EXISTS fk_employee_projects_employee;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    DROP CONSTRAINT IF EXISTS fk_employee_projects_project;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id)
    REFERENCES projects (project_id);

ALTER TABLE salaries
    DROP CONSTRAINT IF EXISTS fk_salaries_employee;

ALTER TABLE salaries
    ADD CONSTRAINT fk_salaries_employee
    FOREIGN KEY (employee_id)
    REFERENCES employees (employee_id);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON salaries TO app_writer;
GRANT SELECT, INSERT ON audit_log TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON salaries TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON salaries FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;