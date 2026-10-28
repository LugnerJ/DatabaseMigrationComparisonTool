DROP DATABASE IF EXISTS company_archive;

CREATE DATABASE company_archive;

DROP USER IF EXISTS hr_admin;

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP USER IF EXISTS hr_writer;

CREATE USER hr_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS hr_readonly;

CREATE USER hr_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_managers;

CREATE ROLE hr_managers;

GRANT hr_managers TO hr_admin;

DROP TABLE IF EXISTS audit_log;

DROP TABLE IF EXISTS salary_history;

DROP TABLE IF EXISTS performance_reviews;

DROP TABLE IF EXISTS employee_projects;

DROP TABLE IF EXISTS employees;

DROP TABLE IF EXISTS projects;

DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location VARCHAR(200),
    annual_budget NUMERIC(16,2) NOT NULL DEFAULT 0.00 CHECK (annual_budget >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    project_budget NUMERIC(16,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','ACTIVE','ON_HOLD','COMPLETED','CANCELLED')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL DEFAULT 'UNASSIGNED',
    base_salary NUMERIC(14,2) NOT NULL CHECK (base_salary >= 0),
    department_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    assigned_role VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated NUMERIC(8,2) NOT NULL DEFAULT 0.00 CHECK (hours_allocated >= 0),
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salary_history (
    salary_history_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    previous_salary NUMERIC(14,2) NOT NULL,
    new_salary NUMERIC(14,2) NOT NULL,
    change_reason VARCHAR(255),
    effective_date DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    reviewer_id INTEGER,
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    performance_score NUMERIC(5,2) CHECK (performance_score BETWEEN 0 AND 100),
    review_comments TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    record_identifier VARCHAR(100),
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_details TEXT,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments(department_id);

ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE employee_projects ADD CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id);

ALTER TABLE employee_projects ADD CONSTRAINT fk_emp_proj_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE employee_projects ADD CONSTRAINT fk_emp_proj_project FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE salary_history ADD CONSTRAINT fk_salary_history_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE performance_reviews ADD CONSTRAINT fk_perf_review_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE performance_reviews ADD CONSTRAINT fk_perf_review_reviewer FOREIGN KEY (reviewer_id) REFERENCES employees(employee_id);

GRANT USAGE ON SCHEMA public TO hr_admin, hr_writer, hr_readonly, hr_managers;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO hr_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO hr_writer;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO hr_readonly;

GRANT SELECT, INSERT, UPDATE ON departments, projects, employees, employee_projects, salary_history, performance_reviews TO hr_managers;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin, hr_writer;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_readonly;

GRANT SELECT, INSERT ON audit_log TO hr_writer, hr_admin;

REVOKE DELETE ON audit_log FROM hr_writer;

REVOKE ALL PRIVILEGES ON salary_history FROM hr_readonly;