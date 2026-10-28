DROP TABLE IF EXISTS hr.audit_log;
DROP TABLE IF EXISTS hr.salaries_history;
DROP TABLE IF EXISTS hr.tasks;
DROP TABLE IF EXISTS hr.projects;
DROP TABLE IF EXISTS hr.employees;
DROP TABLE IF EXISTS hr.departments;

DROP SCHEMA IF EXISTS hr;

CREATE SCHEMA hr;

CREATE TABLE hr.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    location VARCHAR(200) NOT NULL DEFAULT 'Unknown Location',
    established_date DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE hr.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL DEFAULT 'Unassigned',
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00 CHECK (salary >= 0),
    department_id INTEGER REFERENCES hr.departments(department_id),
    manager_id INTEGER REFERENCES hr.employees(employee_id),
    employment_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE','ON_LEAVE','TERMINATED','RETIRED')),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE hr.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    department_id INTEGER REFERENCES hr.departments(department_id),
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    project_budget NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    project_status VARCHAR(20) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED')),
    CONSTRAINT chk_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE hr.tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES hr.projects(project_id),
    employee_id INTEGER REFERENCES hr.employees(employee_id),
    task_description TEXT NOT NULL,
    task_status VARCHAR(20) NOT NULL DEFAULT 'OPEN' CHECK (task_status IN ('OPEN','IN_PROGRESS','BLOCKED','DONE')),
    priority_level INTEGER NOT NULL DEFAULT 3 CHECK (priority_level BETWEEN 1 AND 5),
    due_date DATE,
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE hr.salaries_history (
    history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES hr.employees(employee_id),
    previous_salary NUMERIC(12,2) NOT NULL CHECK (previous_salary >= 0),
    new_salary NUMERIC(12,2) NOT NULL CHECK (new_salary >= 0),
    change_reason VARCHAR(255) NOT NULL DEFAULT 'Not specified',
    changed_on DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT chk_salary_change CHECK (new_salary <> previous_salary)
);

CREATE TABLE hr.audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_details TEXT,
    changed_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

DROP ROLE IF EXISTS hr_admin_user;
DROP ROLE IF EXISTS hr_readwrite_user;
DROP ROLE IF EXISTS hr_readonly_user;
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_readwrite_role;
DROP ROLE IF EXISTS hr_readonly_role;

CREATE ROLE hr_admin_role NOLOGIN;
CREATE ROLE hr_readwrite_role NOLOGIN;
CREATE ROLE hr_readonly_role NOLOGIN;

CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER hr_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;
CREATE USER hr_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1' LOGIN;

GRANT hr_admin_role TO hr_admin_user;
GRANT hr_readwrite_role TO hr_readwrite_user;
GRANT hr_readonly_role TO hr_readonly_user;

GRANT USAGE ON SCHEMA hr TO hr_admin_role, hr_readwrite_role, hr_readonly_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA hr TO hr_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA hr TO hr_admin_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA hr TO hr_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA hr TO hr_readwrite_role;

GRANT SELECT ON ALL TABLES IN SCHEMA hr TO hr_readonly_role;

REVOKE ALL PRIVILEGES ON hr.salaries_history FROM hr_readonly_role;
REVOKE ALL PRIVILEGES ON hr.audit_log FROM hr_readonly_role;